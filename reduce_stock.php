<?php
/**
 * Step 9: Reduce Stock Page
 * Allows shopkeepers to deduct quantities from existing clothing products
 * (e.g., customer sales, damaged goods, or stock adjustments).
 * Validates available stock inside a MySQL transaction so stock can never become negative,
 * and records every reduction in `stock_transactions` with type 'OUT'.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';

$page_title  = 'Reduce Stock — Clothing Stock Manager';
$active_page = 'reduce_stock';

// Create a CSRF security token for this session if one does not exist yet
if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}

// Read and clear any one-time success message saved before redirecting (PRG pattern)
$success_message = '';
if (!empty($_SESSION['flash_success'])) {
    $success_message = (string) $_SESSION['flash_success'];
    unset($_SESSION['flash_success']);
}

// Optional product pre-selection from URL (?product_id=...)
$preselected_id = filter_var($_GET['product_id'] ?? '', FILTER_VALIDATE_INT);

$form = [
    'product_id'  => ($preselected_id !== false && $preselected_id > 0) ? (string) $preselected_id : '',
    'quantity'    => '',
    'description' => '',
];

$errors           = [];
$general_error    = $db_error;
$products         = [];
$recent_reduces   = [];

// 1. Handle Reduce Stock form submission (POST)
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $submitted_token = (string) ($_POST['csrf_token'] ?? '');
    if (!hash_equals($_SESSION['csrf_token'], $submitted_token)) {
        $general_error = 'Your session expired. Please refresh the page and try again.';
    } else {
        $form['product_id']  = trim((string) ($_POST['product_id'] ?? ''));
        $form['quantity']    = trim((string) ($_POST['quantity'] ?? ''));
        $form['description'] = trim((string) ($_POST['description'] ?? ''));

        // Server-side input validation
        $product_id_int = filter_var($form['product_id'], FILTER_VALIDATE_INT);
        if ($form['product_id'] === '' || $product_id_int === false || $product_id_int <= 0) {
            $errors['product_id'] = 'Please select a valid clothing product.';
        }

        $quantity_int = filter_var($form['quantity'], FILTER_VALIDATE_INT);
        if ($form['quantity'] === '' || $quantity_int === false || $quantity_int <= 0) {
            $errors['quantity'] = 'Please enter a whole number of 1 or more units to reduce.';
        } elseif ($quantity_int > 1000000) {
            $errors['quantity'] = 'Quantity to reduce cannot exceed 1,000,000 units at once.';
        }

        if (mb_strlen($form['description']) > 255) {
            $errors['description'] = 'Reason / note cannot exceed 255 characters.';
        }

        // Validate live available stock and deduct atomically inside a MySQL transaction
        if (empty($errors) && $general_error === '') {
            if (!($conn instanceof mysqli)) {
                $general_error = 'Store service is temporarily unavailable. Please try again in a moment.';
            } else {
                $reason  = $form['description'] !== '' ? $form['description'] : 'Stock reduced';
                $tx_type = 'OUT';

                try {
                    $conn->begin_transaction();

                    // Step A: Lock the product row (FOR UPDATE) to read the exact live stock count
                    $lock_stmt = $conn->prepare(
                        'SELECT id, product_name, size, color, quantity FROM products WHERE id = ? FOR UPDATE'
                    );
                    $lock_stmt->bind_param('i', $product_id_int);
                    $lock_stmt->execute();
                    $target_product = $lock_stmt->get_result()->fetch_assoc();
                    $lock_stmt->close();

                    if (!$target_product) {
                        $conn->rollback();
                        $errors['product_id'] = 'The selected product could not be found.';
                    } else {
                        $available_qty = (int) $target_product['quantity'];

                        // Step B: Prevent negative stock by checking available quantity before deduction
                        if ($available_qty <= 0) {
                            $conn->rollback();
                            $errors['quantity'] = sprintf(
                                '"%s" is currently out of stock (0 units available).',
                                $target_product['product_name']
                            );
                        } elseif ($quantity_int > $available_qty) {
                            $conn->rollback();
                            $errors['quantity'] = sprintf(
                                'Cannot reduce by %d unit%s. Only %d unit%s available in stock.',
                                $quantity_int,
                                $quantity_int === 1 ? '' : 's',
                                $available_qty,
                                $available_qty === 1 ? '' : 's'
                            );
                        } else {
                            // Step C: Deduct stock with an extra SQL guard (quantity >= ?) against negative stock
                            $update_stmt = $conn->prepare(
                                'UPDATE products SET quantity = quantity - ? WHERE id = ? AND quantity >= ?'
                            );
                            $update_stmt->bind_param('iii', $quantity_int, $product_id_int, $quantity_int);
                            $update_stmt->execute();
                            $updated_rows = $update_stmt->affected_rows;
                            $update_stmt->close();

                            if ($updated_rows !== 1) {
                                $conn->rollback();
                                $errors['quantity'] = 'Insufficient stock available for this reduction. Please check current stock and try again.';
                            } else {
                                // Step D: Record the stock reduction history entry with type 'OUT'
                                $tx_stmt = $conn->prepare(
                                    'INSERT INTO stock_transactions (product_id, transaction_type, quantity, description) VALUES (?, ?, ?, ?)'
                                );
                                $tx_stmt->bind_param('isis', $product_id_int, $tx_type, $quantity_int, $reason);
                                $tx_stmt->execute();
                                $tx_stmt->close();

                                // Both update and history log succeeded — commit permanently
                                $conn->commit();

                                $remaining = $available_qty - (int) $quantity_int;
                                $low_stock_threshold = getLowStockThreshold($conn);
                                $status_note = '';
                                if ($remaining === 0) {
                                    $status_note = ' (Now Out of Stock)';
                                } elseif ($remaining <= $low_stock_threshold) {
                                    $status_note = ' (Low Stock)';
                                }

                                $_SESSION['flash_success'] = sprintf(
                                    'Reduced -%d unit%s from "%s" (%s, %s). Remaining stock: %d%s.',
                                    $quantity_int,
                                    $quantity_int === 1 ? '' : 's',
                                    $target_product['product_name'],
                                    $target_product['size'],
                                    $target_product['color'],
                                    $remaining,
                                    $status_note
                                );

                                header('Location: reduce_stock.php?product_id=' . $product_id_int);
                                exit;
                            }
                        }
                    }
                } catch (mysqli_sql_exception $e) {
                    try {
                        $conn->rollback();
                    } catch (Throwable $ignored) {
                    }
                    $general_error = 'Could not complete stock reduction: ' . $e->getMessage();
                }
            }
        }
    }
}

// 2. Load products for the dropdown and the 10 most recent stock reductions
if ($conn instanceof mysqli) {
    try {
        $prod_stmt = $conn->prepare(
            'SELECT id, product_name, category, size, color, quantity FROM products ORDER BY product_name ASC, size ASC'
        );
        $prod_stmt->execute();
        $products = $prod_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $prod_stmt->close();

        $tx_list_stmt = $conn->prepare("
            SELECT
                st.id,
                st.quantity,
                st.description,
                st.created_at,
                p.product_name,
                p.size,
                p.color,
                p.quantity AS current_stock
            FROM stock_transactions st
            INNER JOIN products p ON p.id = st.product_id
            WHERE st.transaction_type = 'OUT'
            ORDER BY st.created_at DESC, st.id DESC
            LIMIT 10
        ");
        $tx_list_stmt->execute();
        $recent_reduces = $tx_list_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $tx_list_stmt->close();
    } catch (mysqli_sql_exception $e) {
        if ($general_error === '') {
            $general_error = 'Could not load stock data: ' . $e->getMessage();
        }
    }
}

include __DIR__ . '/includes/header.php';
include __DIR__ . '/includes/sidebar.php';
?>

<main id="main-content" class="app-main flex-grow-1 p-3 p-md-4">
    <div class="container-fluid px-0">
        <!-- Page Heading -->
        <div class="d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-2 mb-4">
            <div>
                <h1 class="h3 fw-bold mb-1">Reduce Stock</h1>
                <p class="text-muted mb-0">Deduct sold, damaged, or outgoing clothing units while preventing negative stock.</p>
            </div>
            <a href="products.php" class="btn btn-outline-secondary">
                <i class="bi bi-box-seam me-1" aria-hidden="true"></i>
                View Products List
            </a>
        </div>

        <?php if ($success_message !== ''): ?>
            <div class="alert alert-success alert-dismissible fade show" role="status">
                <i class="bi bi-check-circle-fill me-2" aria-hidden="true"></i>
                <?= htmlspecialchars($success_message, ENT_QUOTES, 'UTF-8') ?>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close message"></button>
            </div>
        <?php endif; ?>

        <?php if ($general_error !== ''): ?>
            <div class="alert alert-danger" role="alert">
                <i class="bi bi-exclamation-octagon-fill me-2" aria-hidden="true"></i>
                <?= htmlspecialchars($general_error, ENT_QUOTES, 'UTF-8') ?>
            </div>
        <?php endif; ?>

        <div class="row g-4">
            <!-- Reduce Stock Form -->
            <div class="col-12 col-xl-5">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-white py-3">
                        <h2 class="h6 fw-bold mb-0">Record Stock Reduction</h2>
                    </div>
                    <div class="card-body p-4">
                        <?php if (count($products) === 0): ?>
                            <div class="text-center py-4">
                                <i class="bi bi-inbox fs-1 text-secondary d-block mb-2" aria-hidden="true"></i>
                                <h3 class="h6 fw-semibold mb-1">No products available yet</h3>
                                <p class="text-muted small mb-3">
                                    Add a clothing product first before recording outgoing stock.
                                </p>
                                <a href="add_product.php" class="btn btn-primary btn-sm">
                                    <i class="bi bi-plus-circle me-1" aria-hidden="true"></i>
                                    Add Your First Product
                                </a>
                            </div>
                        <?php else: ?>
                            <?php if (!empty($errors)): ?>
                                <div class="alert alert-danger" role="alert">
                                    <strong>Please fix the highlighted fields below.</strong>
                                </div>
                            <?php endif; ?>

                            <form method="POST" action="reduce_stock.php" novalidate>
                                <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($_SESSION['csrf_token'], ENT_QUOTES, 'UTF-8') ?>">

                                <!-- Product Selector -->
                                <div class="mb-3">
                                    <label for="product_id" class="form-label fw-semibold">
                                        Select Product <span class="text-danger" aria-hidden="true">*</span>
                                    </label>
                                    <div id="product_id_hint" class="form-text mt-0 mb-1">
                                        Check the available quantity before deducting stock
                                    </div>
                                    <select
                                        id="product_id"
                                        name="product_id"
                                        required
                                        class="form-select<?= isset($errors['product_id']) ? ' is-invalid' : '' ?>"
                                        aria-invalid="<?= isset($errors['product_id']) ? 'true' : 'false' ?>"
                                        aria-describedby="product_id_hint<?= isset($errors['product_id']) ? ' product_id_error' : '' ?>"
                                    >
                                        <option value="">Choose a product&hellip;</option>
                                        <?php foreach ($products as $p): ?>
                                            <?php
                                                $avail = (int) $p['quantity'];
                                                $label = sprintf(
                                                    '%s — %s, %s (Available: %d)',
                                                    $p['product_name'],
                                                    $p['size'],
                                                    $p['color'],
                                                    $avail
                                                );
                                            ?>
                                            <option
                                                value="<?= (int) $p['id'] ?>"
                                                <?= (string) $p['id'] === $form['product_id'] ? 'selected' : '' ?>
                                            >
                                                <?= htmlspecialchars($label, ENT_QUOTES, 'UTF-8') ?>
                                            </option>
                                        <?php endforeach; ?>
                                    </select>
                                    <?php if (isset($errors['product_id'])): ?>
                                        <div id="product_id_error" class="invalid-feedback">
                                            <?= htmlspecialchars($errors['product_id'], ENT_QUOTES, 'UTF-8') ?>
                                        </div>
                                    <?php endif; ?>
                                </div>

                                <!-- Quantity to Reduce -->
                                <div class="mb-3">
                                    <label for="quantity" class="form-label fw-semibold">
                                        Quantity to Reduce <span class="text-danger" aria-hidden="true">*</span>
                                    </label>
                                    <div id="quantity_hint" class="form-text mt-0 mb-1">
                                        Must be a whole number (1 or more) and cannot exceed available stock
                                    </div>
                                    <input
                                        type="number"
                                        id="quantity"
                                        name="quantity"
                                        min="1"
                                        max="1000000"
                                        step="1"
                                        inputmode="numeric"
                                        required
                                        placeholder="e.g., 2"
                                        class="form-control<?= isset($errors['quantity']) ? ' is-invalid' : '' ?>"
                                        value="<?= htmlspecialchars($form['quantity'], ENT_QUOTES, 'UTF-8') ?>"
                                        aria-invalid="<?= isset($errors['quantity']) ? 'true' : 'false' ?>"
                                        aria-describedby="quantity_hint<?= isset($errors['quantity']) ? ' quantity_error' : '' ?>"
                                    >
                                    <?php if (isset($errors['quantity'])): ?>
                                        <div id="quantity_error" class="invalid-feedback">
                                            <?= htmlspecialchars($errors['quantity'], ENT_QUOTES, 'UTF-8') ?>
                                        </div>
                                    <?php endif; ?>
                                </div>

                                <!-- Reason / Description -->
                                <div class="mb-4">
                                    <label for="description" class="form-label fw-semibold">
                                        Reason / Note (Optional)
                                    </label>
                                    <div id="description_hint" class="form-text mt-0 mb-1">
                                        Example: Customer sale, Damaged item, Supplier return
                                    </div>
                                    <input
                                        type="text"
                                        id="description"
                                        name="description"
                                        maxlength="255"
                                        placeholder="Stock reduced"
                                        class="form-control<?= isset($errors['description']) ? ' is-invalid' : '' ?>"
                                        value="<?= htmlspecialchars($form['description'], ENT_QUOTES, 'UTF-8') ?>"
                                        aria-invalid="<?= isset($errors['description']) ? 'true' : 'false' ?>"
                                        aria-describedby="description_hint<?= isset($errors['description']) ? ' description_error' : '' ?>"
                                    >
                                    <?php if (isset($errors['description'])): ?>
                                        <div id="description_error" class="invalid-feedback">
                                            <?= htmlspecialchars($errors['description'], ENT_QUOTES, 'UTF-8') ?>
                                        </div>
                                    <?php endif; ?>
                                </div>

                                <button type="submit" class="btn btn-warning fw-semibold w-100">
                                    <i class="bi bi-box-arrow-up me-1" aria-hidden="true"></i>
                                    Reduce Stock from Inventory
                                </button>
                            </form>
                        <?php endif; ?>
                    </div>
                </div>
            </div>

            <!-- Recent Stock Reductions Table -->
            <div class="col-12 col-xl-7">
                <div class="card shadow-sm border-0 h-100">
                    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center gap-2">
                        <h2 class="h6 fw-bold mb-0">Recent Stock Reductions</h2>
                        <div class="d-flex align-items-center gap-2">
                            <span class="badge text-bg-light border">Latest 10</span>
                            <a href="stock_history.php?type=OUT" class="small text-decoration-none">Full History</a>
                        </div>
                    </div>
                    <div class="card-body p-0">
                        <?php if (count($recent_reduces) === 0): ?>
                            <div class="text-center py-5 px-3">
                                <i class="bi bi-clock-history fs-1 text-secondary d-block mb-2" aria-hidden="true"></i>
                                <h3 class="h6 fw-semibold mb-1">No stock reductions recorded yet</h3>
                                <p class="text-muted small mb-0">
                                    Every time you reduce stock on the left, the deducted quantity, reason, and timestamp will appear here.
                                </p>
                            </div>
                        <?php else: ?>
                            <div
                                class="table-responsive"
                                tabindex="0"
                                role="region"
                                aria-labelledby="recent-reduce-caption"
                            >
                                <table class="table table-hover align-middle mb-0">
                                    <caption id="recent-reduce-caption" class="visually-hidden">
                                        Most recent outgoing stock reductions with quantity, reasons, and timestamps
                                    </caption>
                                    <thead class="table-light">
                                        <tr>
                                            <th scope="col">Product</th>
                                            <th scope="col" class="text-end">Reduced</th>
                                            <th scope="col" class="text-end">Current Stock</th>
                                            <th scope="col">Reason</th>
                                            <th scope="col">Date &amp; Time</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <?php foreach ($recent_reduces as $tx): ?>
                                            <tr>
                                                <th scope="row" class="fw-semibold">
                                                    <div><?= htmlspecialchars($tx['product_name'], ENT_QUOTES, 'UTF-8') ?></div>
                                                    <div class="small text-muted fw-normal">
                                                        <?= htmlspecialchars($tx['size'] . ' · ' . $tx['color'], ENT_QUOTES, 'UTF-8') ?>
                                                    </div>
                                                </th>
                                                <td class="text-end">
                                                    <span class="badge text-bg-danger stat-value">
                                                        &minus;<?= number_format((int) $tx['quantity']) ?>
                                                    </span>
                                                </td>
                                                <td class="text-end fw-semibold stat-value">
                                                    <?= number_format((int) $tx['current_stock']) ?>
                                                </td>
                                                <td class="small text-muted">
                                                    <?= htmlspecialchars($tx['description'], ENT_QUOTES, 'UTF-8') ?>
                                                </td>
                                                <td class="small text-muted text-nowrap">
                                                    <?= htmlspecialchars(date('d M Y, h:i A', strtotime((string) $tx['created_at'])), ENT_QUOTES, 'UTF-8') ?>
                                                </td>
                                            </tr>
                                        <?php endforeach; ?>
                                    </tbody>
                                </table>
                            </div>
                        <?php endif; ?>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>

<?php include __DIR__ . '/includes/footer.php'; ?>
