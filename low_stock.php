<?php
/**
 * Step 10: Low Stock Alerts Page
 * Lists products at or below the shop's configurable minimum stock level
 * and allows updating that threshold securely in MySQL.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';

$page_title  = 'Low Stock Alerts — Clothing Stock Manager';
$active_page = 'low_stock';

// Create CSRF token if needed
if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}

// Read one-time flash message after saving threshold
$success_message = '';
if (!empty($_SESSION['flash_success'])) {
    $success_message = (string) $_SESSION['flash_success'];
    unset($_SESSION['flash_success']);
}

$low_stock_threshold = getLowStockThreshold($conn);
$threshold_input     = (string) $low_stock_threshold;
$threshold_error     = '';
$general_error       = $db_error;

// 1. Handle updating the configurable minimum stock level
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $submitted_token = (string) ($_POST['csrf_token'] ?? '');
    if (!hash_equals($_SESSION['csrf_token'], $submitted_token)) {
        $general_error = 'Your session expired. Please refresh the page and try again.';
    } else {
        $threshold_input = trim((string) ($_POST['low_stock_threshold'] ?? ''));
        $parsed_threshold = filter_var($threshold_input, FILTER_VALIDATE_INT);

        if ($threshold_input === '' || $parsed_threshold === false || $parsed_threshold < 1 || $parsed_threshold > 10000) {
            $threshold_error = 'Please enter a whole number between 1 and 10,000.';
        } elseif (!($conn instanceof mysqli)) {
            $general_error = 'Store service is temporarily unavailable. Please try again in a moment.';
        } else {
            try {
                $setting_key   = 'low_stock_threshold';
                $setting_value = (string) $parsed_threshold;

                $save_stmt = $conn->prepare("
                    INSERT INTO settings (setting_key, setting_value)
                    VALUES (?, ?)
                    ON DUPLICATE KEY UPDATE setting_value = VALUES(setting_value)
                ");
                $save_stmt->bind_param('ss', $setting_key, $setting_value);
                $save_stmt->execute();
                $save_stmt->close();

                $_SESSION['flash_success'] = sprintf(
                    'Minimum stock alert level updated to %d unit%s.',
                    $parsed_threshold,
                    $parsed_threshold === 1 ? '' : 's'
                );
                header('Location: low_stock.php');
                exit;
            } catch (mysqli_sql_exception $e) {
                $general_error = 'Could not save minimum stock level: ' . $e->getMessage();
            }
        }
    }
}

// 2. Fetch all products at or below the configured minimum stock level
$alert_products = [];
$out_count      = 0;
$low_count      = 0;

if ($conn instanceof mysqli) {
    try {
        $stmt = $conn->prepare("
            SELECT id, product_name, category, size, color, selling_price, quantity
            FROM products
            WHERE quantity <= ?
            ORDER BY quantity ASC, product_name ASC
        ");
        $stmt->bind_param('i', $low_stock_threshold);
        $stmt->execute();
        $alert_products = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $stmt->close();

        foreach ($alert_products as $item) {
            if ((int) $item['quantity'] <= 0) {
                $out_count++;
            } else {
                $low_count++;
            }
        }
    } catch (mysqli_sql_exception $e) {
        if ($general_error === '') {
            $general_error = 'Could not load low-stock products: ' . $e->getMessage();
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
                <h1 class="h3 fw-bold mb-1">Low Stock Alerts</h1>
                <p class="text-muted mb-0">
                    Monitor clothing items at or below your minimum stock level (currently
                    <strong>&le; <?= number_format($low_stock_threshold) ?> unit<?= $low_stock_threshold === 1 ? '' : 's' ?></strong>).
                </p>
            </div>
            <a href="products.php" class="btn btn-outline-secondary">
                <i class="bi bi-box-seam me-1" aria-hidden="true"></i>
                View All Products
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

        <!-- Configurable Threshold Card -->
        <div class="card shadow-sm border-0 mb-4">
            <div class="card-body">
                <form method="POST" action="low_stock.php" class="row g-3 align-items-end" novalidate>
                    <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($_SESSION['csrf_token'], ENT_QUOTES, 'UTF-8') ?>">

                    <div class="col-12 col-md-6 col-lg-4">
                        <label for="low_stock_threshold" class="form-label fw-semibold mb-1">
                            Minimum Stock Alert Level <span class="text-danger" aria-hidden="true">*</span>
                        </label>
                        <div id="threshold_hint" class="form-text mt-0 mb-1">
                            Products at or below this quantity trigger Low Stock warnings everywhere.
                        </div>
                        <input
                            type="number"
                            id="low_stock_threshold"
                            name="low_stock_threshold"
                            min="1"
                            max="10000"
                            step="1"
                            inputmode="numeric"
                            required
                            class="form-control<?= $threshold_error !== '' ? ' is-invalid' : '' ?>"
                            value="<?= htmlspecialchars($threshold_input, ENT_QUOTES, 'UTF-8') ?>"
                            aria-invalid="<?= $threshold_error !== '' ? 'true' : 'false' ?>"
                            aria-describedby="threshold_hint<?= $threshold_error !== '' ? ' threshold_error' : '' ?>"
                        >
                        <?php if ($threshold_error !== ''): ?>
                            <div id="threshold_error" class="invalid-feedback">
                                <?= htmlspecialchars($threshold_error, ENT_QUOTES, 'UTF-8') ?>
                            </div>
                        <?php endif; ?>
                    </div>

                    <div class="col-12 col-md-auto">
                        <button type="submit" class="btn btn-primary px-4">
                            <i class="bi bi-sliders me-1" aria-hidden="true"></i>
                            Update Threshold
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Low Stock Products Table -->
        <div class="card shadow-sm border-0">
            <div class="card-header bg-white py-3 d-flex flex-wrap justify-content-between align-items-center gap-2">
                <h2 class="h6 fw-bold mb-0">Products Needing Restock</h2>
                <div class="d-flex gap-2">
                    <span class="badge text-bg-danger stat-value">
                        <?= number_format($out_count) ?> Out of Stock
                    </span>
                    <span class="badge text-bg-warning stat-value">
                        <?= number_format($low_count) ?> Low Stock
                    </span>
                </div>
            </div>

            <div class="card-body p-0">
                <?php if (count($alert_products) === 0): ?>
                    <div class="text-center py-5 px-3">
                        <i class="bi bi-check-circle fs-1 text-success d-block mb-2" aria-hidden="true"></i>
                        <h3 class="h6 fw-semibold mb-1">All products are above the minimum stock level</h3>
                        <p class="text-muted small mb-0">
                            No items are currently at or below <?= number_format($low_stock_threshold) ?> unit<?= $low_stock_threshold === 1 ? '' : 's' ?>.
                        </p>
                    </div>
                <?php else: ?>
                    <div
                        class="table-responsive"
                        tabindex="0"
                        role="region"
                        aria-labelledby="low-stock-table-caption"
                    >
                        <table class="table table-hover align-middle mb-0">
                            <caption id="low-stock-table-caption" class="visually-hidden">
                                Products at or below the configured minimum stock level
                            </caption>
                            <thead class="table-light">
                                <tr>
                                    <th scope="col">Product Name</th>
                                    <th scope="col">Category</th>
                                    <th scope="col">Size / Color</th>
                                    <th scope="col" class="text-end">Selling Price</th>
                                    <th scope="col" class="text-end">Current Qty</th>
                                    <th scope="col">Status</th>
                                    <th scope="col" class="text-end">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach ($alert_products as $item): ?>
                                    <?php
                                        $qty = (int) $item['quantity'];
                                        $is_out = ($qty <= 0);
                                        $row_class = $is_out ? 'table-danger' : 'table-warning';
                                    ?>
                                    <tr class="<?= $row_class ?>">
                                        <th scope="row" class="fw-semibold">
                                            <?= htmlspecialchars($item['product_name'], ENT_QUOTES, 'UTF-8') ?>
                                        </th>
                                        <td><?= htmlspecialchars($item['category'], ENT_QUOTES, 'UTF-8') ?></td>
                                        <td>
                                            <span class="badge text-bg-light border">
                                                <?= htmlspecialchars($item['size'], ENT_QUOTES, 'UTF-8') ?>
                                            </span>
                                            <span class="ms-1"><?= htmlspecialchars($item['color'], ENT_QUOTES, 'UTF-8') ?></span>
                                        </td>
                                        <td class="text-end stat-value"><?= htmlspecialchars(formatPKR((float) $item['selling_price']), ENT_QUOTES, 'UTF-8') ?></td>
                                        <td class="text-end fw-bold stat-value"><?= number_format($qty) ?></td>
                                        <td>
                                            <?php if ($is_out): ?>
                                                <span class="badge text-bg-danger d-inline-flex align-items-center gap-1">
                                                    <i class="bi bi-x-circle-fill" aria-hidden="true"></i>
                                                    <span>Out of Stock</span>
                                                </span>
                                            <?php else: ?>
                                                <span class="badge text-bg-warning d-inline-flex align-items-center gap-1">
                                                    <i class="bi bi-exclamation-triangle-fill" aria-hidden="true"></i>
                                                    <span>Low Stock</span>
                                                </span>
                                            <?php endif; ?>
                                        </td>
                                        <td class="text-end text-nowrap">
                                            <a
                                                href="add_stock.php?product_id=<?= (int) $item['id'] ?>"
                                                class="btn btn-sm btn-success"
                                                aria-label="Restock <?= htmlspecialchars($item['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                            >
                                                <i class="bi bi-plus-lg me-1" aria-hidden="true"></i>Restock
                                            </a>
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
</main>

<?php include __DIR__ . '/includes/footer.php'; ?>
