<?php
/**
 * Step 8: Add Stock Page
 * Allows shopkeepers to add incoming stock quantities to existing clothing products.
 * Uses a MySQL database transaction so updating `products.quantity` and recording
 * the addition in `stock_transactions` always succeed or fail together.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';

$page_title  = 'Add Stock — Clothing Stock Manager';
$active_page = 'add_stock';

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

$errors        = [];
$general_error = $db_error;
$products      = [];
$recent_adds   = [];

// 1. Handle Add Stock form submission (POST)
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $submitted_token = (string) ($_POST['csrf_token'] ?? '');
    if (!hash_equals($_SESSION['csrf_token'], $submitted_token)) {
        $general_error = 'Your session expired. Please refresh the page and try again.';
    } else {
        $form['product_id']  = trim((string) ($_POST['product_id'] ?? ''));
        $form['quantity']    = trim((string) ($_POST['quantity'] ?? ''));
        $form['description'] = trim((string) ($_POST['description'] ?? ''));

        // Server-side validation
        $product_id_int = filter_var($form['product_id'], FILTER_VALIDATE_INT);
        if ($form['product_id'] === '' || $product_id_int === false || $product_id_int <= 0) {
            $errors['product_id'] = 'Please select a valid clothing product.';
        }

        $quantity_int = filter_var($form['quantity'], FILTER_VALIDATE_INT);
        if ($form['quantity'] === '' || $quantity_int === false || $quantity_int <= 0) {
            $errors['quantity'] = 'Please enter a whole number of 1 or more units to add.';
        } elseif ($quantity_int > 1000000) {
            $errors['quantity'] = 'Quantity to add cannot exceed 1,000,000 units at once.';
        }

        if (mb_strlen($form['description']) > 255) {
            $errors['description'] = 'Note cannot exceed 255 characters.';
        }

        // Execute atomic stock update + transaction log inside a MySQL transaction
        if (empty($errors) && $general_error === '') {
            if (!($conn instanceof mysqli)) {
                $general_error = 'Store service is temporarily unavailable. Please try again in a moment.';
            } else {
                $note = $form['description'] !== '' ? $form['description'] : 'Stock added';
                $tx_type = 'IN';

                try {
                    $conn->begin_transaction();

                    // Step A: Lock the product row and verify it still exists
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
                        // Step B: Increase the product's available quantity
                        $update_stmt = $conn->prepare('UPDATE products SET quantity = quantity + ? WHERE id = ?');
                        $update_stmt->bind_param('ii', $quantity_int, $product_id_int);
                        $update_stmt->execute();
                        $update_stmt->close();

                        // Step C: Record the stock addition with automatic date and time
                        $tx_stmt = $conn->prepare(
                            'INSERT INTO stock_transactions (product_id, transaction_type, quantity, description) VALUES (?, ?, ?, ?)'
                        );
                        $tx_stmt->bind_param('isis', $product_id_int, $tx_type, $quantity_int, $note);
                        $tx_stmt->execute();
                        $tx_stmt->close();

                        // Both queries succeeded — commit the transaction permanently
                        $conn->commit();

                        $new_total = (int) $target_product['quantity'] + (int) $quantity_int;
                        $_SESSION['flash_success'] = sprintf(
                            'Added +%d unit%s to "%s" (%s, %s). New available stock: %d.',
                            $quantity_int,
                            $quantity_int === 1 ? '' : 's',
                            $target_product['product_name'],
                            $target_product['size'],
                            $target_product['color'],
                            $new_total
                        );

                        header('Location: add_stock.php?product_id=' . $product_id_int);
                        exit;
                    }
                } catch (mysqli_sql_exception $e) {
                    // Undo any partial change if an error occurred
                    try {
                        $conn->rollback();
                    } catch (Throwable $ignored) {
                    }
                    $general_error = 'Could not complete stock addition: ' . $e->getMessage();
                }
            }
        }
    }
}

// 2. Load products for the dropdown and the 10 most recent stock additions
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
            WHERE st.transaction_type = 'IN'
            ORDER BY st.created_at DESC, st.id DESC
            LIMIT 10
        ");
        $tx_list_stmt->execute();
        $recent_adds = $tx_list_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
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
                <h1 class="h3 fw-bold mb-1">Add Stock</h1>
                <p class="text-muted mb-0">Receive new clothing inventory and automatically update available stock.</p>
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
            <!-- Add Stock Form -->
            <div class="col-12 col-xl-5">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-white py-3">
                        <h2 class="h6 fw-bold mb-0">Record Stock Addition</h2>
                    </div>
                    <div class="card-body p-4">
                        <?php if (count($products) === 0): ?>
                            <div class="text-center py-4">
                                <i class="bi bi-inbox fs-1 text-secondary d-block mb-2" aria-hidden="true"></i>
                                <h3 class="h6 fw-semibold mb-1">No products available yet</h3>
                                <p class="text-muted small mb-3">
                                    Add at least one clothing product before recording incoming stock.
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

                            <form method="POST" action="add_stock.php" novalidate>
                                <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($_SESSION['csrf_token'], ENT_QUOTES, 'UTF-8') ?>">

                                <!-- Product Selector -->
                                <div class="mb-3">
                                    <label for="product_id" class="form-label fw-semibold">
                                        Select Product <span class="text-danger" aria-hidden="true">*</span>
                                    </label>
                                    <div id="product_id_hint" class="form-text mt-0 mb-1">
                                        Shows current available quantity for each item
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
                                                $label = sprintf(
                                                    '%s — %s, %s (In stock: %d)',
                                                    $p['product_name'],
                                                    $p['size'],
                                                    $p['color'],
                                                    (int) $p['quantity']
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

                                <!-- Quantity to Add -->
                                <div class="mb-3">
                                    <label for="quantity" class="form-label fw-semibold">
                                        Quantity to Add <span class="text-danger" aria-hidden="true">*</span>
                                    </label>
                                    <div id="quantity_hint" class="form-text mt-0 mb-1">
                                        Enter a positive whole number (minimum 1)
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
                                        placeholder="e.g., 10"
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

                                <!-- Description / Reference Note -->
                                <div class="mb-4">
                                    <label for="description" class="form-label fw-semibold">
                                        Note / Reference (Optional)
                                    </label>
                                    <div id="description_hint" class="form-text mt-0 mb-1">
                                        Example: Supplier delivery, Restock batch #12
                                    </div>
                                    <input
                                        type="text"
                                        id="description"
                                        name="description"
                                        maxlength="255"
                                        placeholder="Stock added"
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

                                <button type="submit" class="btn btn-success w-100">
                                    <i class="bi bi-box-arrow-in-down me-1" aria-hidden="true"></i>
                                    Add Stock to Inventory
                                </button>
                            </form>
                        <?php endif; ?>
                    </div>
                </div>
            </div>

            <!-- Recent Stock Additions Table -->
            <div class="col-12 col-xl-7">
                <div class="card shadow-sm border-0 h-100">
                    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center gap-2">
                        <h2 class="h6 fw-bold mb-0">Recent Stock Additions</h2>
                        <div class="d-flex align-items-center gap-2">
                            <span class="badge text-bg-light border">Latest 10</span>
                            <a href="stock_history.php?type=IN" class="small text-decoration-none">Full History</a>
                        </div>
                    </div>
                    <div class="card-body p-0">
                        <?php if (count($recent_adds) === 0): ?>
                            <div class="text-center py-5 px-3">
                                <i class="bi bi-clock-history fs-1 text-secondary d-block mb-2" aria-hidden="true"></i>
                                <h3 class="h6 fw-semibold mb-1">No stock additions recorded yet</h3>
                                <p class="text-muted small mb-0">
                                    Every time you add stock on the left, the quantity, note, and exact date/time will appear here.
                                </p>
                            </div>
                        <?php else: ?>
                            <div
                                class="table-responsive"
                                tabindex="0"
                                role="region"
                                aria-labelledby="recent-stock-caption"
                            >
                                <table class="table table-hover align-middle mb-0">
                                    <caption id="recent-stock-caption" class="visually-hidden">
                                        Most recent incoming stock additions with quantity, notes, and timestamps
                                    </caption>
                                    <thead class="table-light">
                                        <tr>
                                            <th scope="col">Product</th>
                                            <th scope="col" class="text-end">Added</th>
                                            <th scope="col" class="text-end">Current Stock</th>
                                            <th scope="col">Note</th>
                                            <th scope="col">Date &amp; Time</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <?php foreach ($recent_adds as $tx): ?>
                                            <tr>
                                                <th scope="row" class="fw-semibold">
                                                    <div><?= htmlspecialchars($tx['product_name'], ENT_QUOTES, 'UTF-8') ?></div>
                                                    <div class="small text-muted fw-normal">
                                                        <?= htmlspecialchars($tx['size'] . ' · ' . $tx['color'], ENT_QUOTES, 'UTF-8') ?>
                                                    </div>
                                                </th>
                                                <td class="text-end">
                                                    <span class="badge text-bg-success stat-value">
                                                        +<?= number_format((int) $tx['quantity']) ?>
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
