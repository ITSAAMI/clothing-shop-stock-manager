<?php
/**
 * Step 15: Sales Recording & Profit/Revenue Analytics Page
 * Records customer sales inside an atomic MySQL transaction:
 *   1. Locks product & verifies available stock (never allows negative stock)
 *   2. Deducts sold quantity from `products`
 *   3. Saves sale snapshot (prices, revenue, profit) in `sales`
 *   4. Logs a matching 'OUT' movement in `stock_transactions`
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';

$page_title  = 'Sales & Profit Analytics — Syed & Sons';
$active_page = 'sales';

if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}

$success_message = '';
$last_sale_id    = 0;
if (!empty($_SESSION['flash_success'])) {
    $success_message = (string) $_SESSION['flash_success'];
    unset($_SESSION['flash_success']);
}
if (!empty($_SESSION['flash_sale_id'])) {
    $last_sale_id = (int) $_SESSION['flash_sale_id'];
    unset($_SESSION['flash_sale_id']);
}

// Date range filter (GET ?range=all|today|7d|30d)
$range = strtolower(trim((string) ($_GET['range'] ?? 'all')));
if (!in_array($range, ['all', 'today', '7d', '30d'], true)) {
    $range = 'all';
}

$preselected_id = filter_var($_GET['product_id'] ?? '', FILTER_VALIDATE_INT);

$form = [
    'product_id'         => ($preselected_id !== false && $preselected_id > 0) ? (string) $preselected_id : '',
    'quantity_sold'      => '1',
    'unit_selling_price' => '',
    'customer_name'      => '',
    'notes'              => '',
];

$errors        = [];
$general_error = $db_error;

// 1. Handle Record Sale POST Submission
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $submitted_token = (string) ($_POST['csrf_token'] ?? '');
    if (!hash_equals($_SESSION['csrf_token'], $submitted_token)) {
        $general_error = 'Your session expired. Please refresh the page and try again.';
    } else {
        $form['product_id']         = trim((string) ($_POST['product_id'] ?? ''));
        $form['quantity_sold']      = trim((string) ($_POST['quantity_sold'] ?? ''));
        $form['unit_selling_price'] = trim((string) ($_POST['unit_selling_price'] ?? ''));
        $form['customer_name']      = trim((string) ($_POST['customer_name'] ?? ''));
        $form['notes']              = trim((string) ($_POST['notes'] ?? ''));

        $product_id_int = filter_var($form['product_id'], FILTER_VALIDATE_INT);
        if ($form['product_id'] === '' || $product_id_int === false || $product_id_int <= 0) {
            $errors['product_id'] = 'Please select a clothing product to sell.';
        }

        $qty_int = filter_var($form['quantity_sold'], FILTER_VALIDATE_INT);
        if ($form['quantity_sold'] === '' || $qty_int === false || $qty_int <= 0) {
            $errors['quantity_sold'] = 'Quantity sold must be a whole number of 1 or more.';
        } elseif ($qty_int > 1000000) {
            $errors['quantity_sold'] = 'Quantity sold cannot exceed 1,000,000 units.';
        }

        if ($form['unit_selling_price'] !== '' && (!is_numeric($form['unit_selling_price']) || (float) $form['unit_selling_price'] < 0 || (float) $form['unit_selling_price'] > 99999999.99)) {
            $errors['unit_selling_price'] = 'Selling price must be a valid amount of 0.00 or higher.';
        }

        if (mb_strlen($form['customer_name']) > 100) {
            $errors['customer_name'] = 'Customer name cannot exceed 100 characters.';
        }

        if (mb_strlen($form['notes']) > 255) {
            $errors['notes'] = 'Notes cannot exceed 255 characters.';
        }

        if (empty($errors) && $general_error === '') {
            if (!($conn instanceof mysqli)) {
                $general_error = 'Store service is temporarily unavailable. Please try again in a moment.';
            } else {
                $customer = $form['customer_name'] !== '' ? $form['customer_name'] : 'Walk-in Customer';
                $notes    = $form['notes'];

                try {
                    $conn->begin_transaction();

                    // Step A: Lock product row and check real available stock
                    $lock_stmt = $conn->prepare(
                        'SELECT id, product_name, size, color, purchase_price, selling_price, discount_percent, quantity FROM products WHERE id = ? FOR UPDATE'
                    );
                    $lock_stmt->bind_param('i', $product_id_int);
                    $lock_stmt->execute();
                    $target = $lock_stmt->get_result()->fetch_assoc();
                    $lock_stmt->close();

                    if (!$target) {
                        $conn->rollback();
                        $errors['product_id'] = 'The selected product could not be found.';
                    } else {
                        $available_qty = (int) $target['quantity'];
                        if ($available_qty <= 0) {
                            $conn->rollback();
                            $errors['quantity_sold'] = sprintf('"%s" is currently out of stock (0 available).', $target['product_name']);
                        } elseif ($qty_int > $available_qty) {
                            $conn->rollback();
                            $errors['quantity_sold'] = sprintf(
                                'Cannot sell %d unit%s. Only %d unit%s available in stock.',
                                $qty_int,
                                $qty_int === 1 ? '' : 's',
                                $available_qty,
                                $available_qty === 1 ? '' : 's'
                            );
                        } else {
                            // Step B: Deduct stock safely (SQL negative-stock guard)
                            $upd = $conn->prepare('UPDATE products SET quantity = quantity - ? WHERE id = ? AND quantity >= ?');
                            $upd->bind_param('iii', $qty_int, $product_id_int, $qty_int);
                            $upd->execute();
                            $affected = $upd->affected_rows;
                            $upd->close();

                            if ($affected !== 1) {
                                $conn->rollback();
                                $errors['quantity_sold'] = 'Insufficient stock available. Please refresh and try again.';
                            } else {
                                // Step C: Compute snapshot pricing (honoring product discount % if no custom price entered), revenue & profit
                                $unit_cost   = round((float) $target['purchase_price'], 2);
                                $default_net = getDiscountedPrice((float) $target['selling_price'], (int) ($target['discount_percent'] ?? 0));
                                $unit_price  = $form['unit_selling_price'] !== ''
                                    ? round((float) $form['unit_selling_price'], 2)
                                    : $default_net;
                                $total_amount = round($unit_price * $qty_int, 2);
                                $total_profit = round(($unit_price - $unit_cost) * $qty_int, 2);

                                // Step D: Record the sale
                                $sale_stmt = $conn->prepare("
                                    INSERT INTO sales
                                        (product_id, customer_name, quantity_sold, unit_purchase_price, unit_selling_price, total_amount, total_profit, notes)
                                    VALUES
                                        (?, ?, ?, ?, ?, ?, ?, ?)
                                ");
                                $sale_stmt->bind_param(
                                    'isidddds',
                                    $product_id_int,
                                    $customer,
                                    $qty_int,
                                    $unit_cost,
                                    $unit_price,
                                    $total_amount,
                                    $total_profit,
                                    $notes
                                );
                                $sale_stmt->execute();
                                $sale_id = (int) $sale_stmt->insert_id;
                                $sale_stmt->close();

                                // Step E: Keep stock_transactions ('OUT') synchronized automatically
                                $tx_type = 'OUT';
                                $tx_desc = sprintf('Sale #%d — %s', $sale_id, $customer);
                                if ($notes !== '') {
                                    $tx_desc = mb_substr($tx_desc . ' (' . $notes . ')', 0, 255);
                                }
                                $tx_stmt = $conn->prepare(
                                    'INSERT INTO stock_transactions (product_id, transaction_type, quantity, description) VALUES (?, ?, ?, ?)'
                                );
                                $tx_stmt->bind_param('isis', $product_id_int, $tx_type, $qty_int, $tx_desc);
                                $tx_stmt->execute();
                                $tx_stmt->close();

                                $conn->commit();

                                $remaining = $available_qty - (int) $qty_int;
                                $_SESSION['flash_sale_id'] = $sale_id;
                                $_SESSION['flash_success'] = sprintf(
                                    'Sale #%d recorded for "%s" (×%d) — Total: %s | Profit: %s | Remaining stock: %d.',
                                    $sale_id,
                                    $target['product_name'],
                                    $qty_int,
                                    formatPKR($total_amount),
                                    formatPKR($total_profit, true),
                                    $remaining
                                );

                                header('Location: sales.php?range=' . urlencode($range));
                                exit;
                            }
                        }
                    }
                } catch (mysqli_sql_exception $e) {
                    try {
                        $conn->rollback();
                    } catch (Throwable $ignored) {
                    }
                    $general_error = 'Could not record sale: ' . $e->getMessage();
                }
            }
        }
    }
}

// 2. Load products, filtered sales analytics, recent sales, and top sellers
$products       = [];
$sales_list     = [];
$top_sellers    = [];
$analytics      = [
    'sale_count'    => 0,
    'units_sold'    => 0,
    'total_revenue' => 0.00,
    'total_profit'  => 0.00,
    'today_revenue' => 0.00,
];

$date_where = '';
if ($range === 'today') {
    $date_where = 'WHERE DATE(s.sold_at) = CURDATE()';
} elseif ($range === '7d') {
    $date_where = 'WHERE s.sold_at >= DATE_SUB(NOW(), INTERVAL 7 DAY)';
} elseif ($range === '30d') {
    $date_where = 'WHERE s.sold_at >= DATE_SUB(NOW(), INTERVAL 30 DAY)';
}

if ($conn instanceof mysqli) {
    try {
        $prod_stmt = $conn->prepare(
            'SELECT id, product_name, size, color, selling_price, discount_percent, quantity FROM products ORDER BY product_name ASC, size ASC'
        );
        $prod_stmt->execute();
        $products = $prod_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $prod_stmt->close();

        // Filtered revenue/profit/units totals
        $sum_stmt = $conn->prepare("
            SELECT
                COUNT(*) AS sale_count,
                COALESCE(SUM(s.quantity_sold), 0) AS units_sold,
                COALESCE(SUM(s.total_amount), 0) AS total_revenue,
                COALESCE(SUM(s.total_profit), 0) AS total_profit
            FROM sales s
            {$date_where}
        ");
        $sum_stmt->execute();
        $sum_row = $sum_stmt->get_result()->fetch_assoc();
        $sum_stmt->close();
        if ($sum_row) {
            $analytics['sale_count']    = (int) $sum_row['sale_count'];
            $analytics['units_sold']    = (int) $sum_row['units_sold'];
            $analytics['total_revenue'] = (float) $sum_row['total_revenue'];
            $analytics['total_profit']  = (float) $sum_row['total_profit'];
        }

        // Always show Today's Revenue as a quick pulse
        $today_stmt = $conn->prepare('SELECT COALESCE(SUM(total_amount), 0) AS today_rev FROM sales WHERE DATE(sold_at) = CURDATE()');
        $today_stmt->execute();
        $analytics['today_revenue'] = (float) $today_stmt->get_result()->fetch_assoc()['today_rev'];
        $today_stmt->close();

        // Sales history list
        $list_stmt = $conn->prepare("
            SELECT
                s.id,
                s.customer_name,
                s.quantity_sold,
                s.unit_selling_price,
                s.total_amount,
                s.total_profit,
                s.notes,
                s.sold_at,
                p.product_name,
                p.size,
                p.color
            FROM sales s
            INNER JOIN products p ON p.id = s.product_id
            {$date_where}
            ORDER BY s.sold_at DESC, s.id DESC
            LIMIT 30
        ");
        $list_stmt->execute();
        $sales_list = $list_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $list_stmt->close();

        // Top 5 selling products in selected period
        $top_stmt = $conn->prepare("
            SELECT
                p.product_name,
                p.size,
                p.color,
                SUM(s.quantity_sold) AS qty_sold,
                SUM(s.total_amount) AS revenue,
                SUM(s.total_profit) AS profit
            FROM sales s
            INNER JOIN products p ON p.id = s.product_id
            {$date_where}
            GROUP BY p.id, p.product_name, p.size, p.color
            ORDER BY qty_sold DESC, revenue DESC
            LIMIT 5
        ");
        $top_stmt->execute();
        $top_sellers = $top_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $top_stmt->close();
    } catch (mysqli_sql_exception $e) {
        if ($general_error === '') {
            $general_error = 'Could not load sales data: ' . $e->getMessage();
        }
    }
}

$margin_pct = $analytics['total_revenue'] > 0
    ? round(($analytics['total_profit'] / $analytics['total_revenue']) * 100, 1)
    : 0.0;

$range_labels = [
    'all'   => 'All Time',
    'today' => 'Today',
    '7d'    => 'Last 7 Days',
    '30d'   => 'Last 30 Days',
];

include __DIR__ . '/includes/header.php';
include __DIR__ . '/includes/sidebar.php';
?>

<main id="main-content" class="app-main flex-grow-1 p-3 p-md-4">
    <div class="container-fluid px-0">
        <!-- Page Heading + Period Switcher -->
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2 mb-4">
            <div>
                <h1 class="h3 fw-bold mb-1">Sales &amp; Profit Analytics</h1>
                <p class="text-muted mb-0">
                    Record customer sales with automatic stock deduction and track real revenue &amp; profit.
                </p>
            </div>
            <div class="btn-group btn-group-sm" role="group" aria-label="Filter analytics period">
                <?php foreach ($range_labels as $r_key => $r_label): ?>
                    <a
                        href="sales.php?range=<?= htmlspecialchars($r_key, ENT_QUOTES, 'UTF-8') ?>"
                        class="btn <?= $range === $r_key ? 'btn-primary' : 'btn-outline-secondary' ?>"
                        <?= $range === $r_key ? 'aria-current="page"' : '' ?>
                    >
                        <?= htmlspecialchars($r_label, ENT_QUOTES, 'UTF-8') ?>
                    </a>
                <?php endforeach; ?>
            </div>
        </div>

        <?php if ($success_message !== ''): ?>
            <div class="alert alert-success alert-dismissible fade show d-flex flex-wrap align-items-center justify-content-between gap-2" role="status">
                <div>
                    <i class="bi bi-check-circle-fill me-2" aria-hidden="true"></i>
                    <?= htmlspecialchars($success_message, ENT_QUOTES, 'UTF-8') ?>
                </div>
                <?php if ($last_sale_id > 0): ?>
                    <a href="sale_receipt.php?id=<?= $last_sale_id ?>" class="btn btn-sm btn-success">
                        <i class="bi bi-printer me-1" aria-hidden="true"></i>Print Receipt #<?= $last_sale_id ?>
                    </a>
                <?php endif; ?>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close message"></button>
            </div>
        <?php endif; ?>

        <?php if ($general_error !== ''): ?>
            <div class="alert alert-danger" role="alert">
                <i class="bi bi-exclamation-octagon-fill me-2" aria-hidden="true"></i>
                <?= htmlspecialchars($general_error, ENT_QUOTES, 'UTF-8') ?>
            </div>
        <?php endif; ?>

        <!-- Revenue & Profit KPI Cards -->
        <section class="row g-3 mb-4" aria-label="Sales analytics summary">
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="stat-icon bg-primary-subtle text-primary">
                            <i class="bi bi-cash-stack" aria-hidden="true"></i>
                        </div>
                        <div>
                            <p class="text-muted small fw-semibold mb-1">Revenue (<?= htmlspecialchars($range_labels[$range], ENT_QUOTES, 'UTF-8') ?>)</p>
                            <p class="h4 fw-bold stat-value mb-0"><?= htmlspecialchars(formatPKR($analytics['total_revenue']), ENT_QUOTES, 'UTF-8') ?></p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="stat-icon bg-success-subtle text-success">
                            <i class="bi bi-graph-up-arrow" aria-hidden="true"></i>
                        </div>
                        <div>
                            <p class="text-muted small fw-semibold mb-1">Net Profit (<?= number_format($margin_pct, 1) ?>%)</p>
                            <p class="h4 fw-bold stat-value mb-0 <?= $analytics['total_profit'] < 0 ? 'text-danger' : 'text-success' ?>">
                                <?= htmlspecialchars(formatPKR($analytics['total_profit']), ENT_QUOTES, 'UTF-8') ?>
                            </p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="stat-icon bg-info-subtle text-info-emphasis">
                            <i class="bi bi-bag-check" aria-hidden="true"></i>
                        </div>
                        <div>
                            <p class="text-muted small fw-semibold mb-1">Units Sold</p>
                            <p class="h4 fw-bold stat-value mb-0">
                                <?= number_format($analytics['units_sold']) ?>
                                <span class="fs-6 fw-normal text-muted">(<?= number_format($analytics['sale_count']) ?> sales)</span>
                            </p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="stat-icon bg-warning-subtle text-warning-emphasis">
                            <i class="bi bi-calendar-check" aria-hidden="true"></i>
                        </div>
                        <div>
                            <p class="text-muted small fw-semibold mb-1">Today&rsquo;s Revenue</p>
                            <p class="h4 fw-bold stat-value mb-0"><?= htmlspecialchars(formatPKR($analytics['today_revenue']), ENT_QUOTES, 'UTF-8') ?></p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <div class="row g-4">
            <!-- Record New Sale Form -->
            <div class="col-12 col-xl-5">
                <div class="card">
                    <div class="card-header bg-white py-3">
                        <h2 class="h6 fw-bold mb-0">Record Customer Sale</h2>
                    </div>
                    <div class="card-body p-4">
                        <?php if (count($products) === 0): ?>
                            <div class="text-center py-4">
                                <i class="bi bi-inbox fs-1 text-secondary d-block mb-2" aria-hidden="true"></i>
                                <h3 class="h6 fw-semibold mb-1">No products available</h3>
                                <p class="text-muted small mb-3">Add clothing products first before recording customer sales.</p>
                                <a href="add_product.php" class="btn btn-primary btn-sm">Add Product</a>
                            </div>
                        <?php else: ?>
                            <?php if (!empty($errors)): ?>
                                <div class="alert alert-danger" role="alert">
                                    <strong>Please fix the highlighted fields below.</strong>
                                </div>
                            <?php endif; ?>

                            <form method="POST" action="sales.php?range=<?= urlencode($range) ?>" novalidate>
                                <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($_SESSION['csrf_token'], ENT_QUOTES, 'UTF-8') ?>">

                                <!-- Select Product -->
                                <div class="mb-3">
                                    <label for="sale_product_id" class="form-label fw-semibold">
                                        Select Product <span class="text-danger" aria-hidden="true">*</span>
                                    </label>
                                    <select
                                        id="sale_product_id"
                                        name="product_id"
                                        required
                                        class="form-select<?= isset($errors['product_id']) ? ' is-invalid' : '' ?>"
                                        aria-invalid="<?= isset($errors['product_id']) ? 'true' : 'false' ?>"
                                        <?= isset($errors['product_id']) ? 'aria-describedby="sale_product_error"' : '' ?>
                                    >
                                        <option value="">Choose a product&hellip;</option>
                                        <?php foreach ($products as $p): ?>
                                            <?php
                                                $p_disc = (int) ($p['discount_percent'] ?? 0);
                                                $p_net  = getDiscountedPrice((float) $p['selling_price'], $p_disc);
                                                $p_label = sprintf(
                                                    '%s — %s, %s (%s%s · %d in stock)',
                                                    $p['product_name'],
                                                    $p['size'],
                                                    $p['color'],
                                                    formatPKR($p_net),
                                                    $p_disc > 0 ? " · {$p_disc}% OFF" : '',
                                                    (int) $p['quantity']
                                                );
                                            ?>
                                            <option
                                                value="<?= (int) $p['id'] ?>"
                                                data-price="<?= number_format($p_net, 0, '.', '') ?>"
                                                data-stock="<?= (int) $p['quantity'] ?>"
                                                <?= (string) $p['id'] === $form['product_id'] ? 'selected' : '' ?>
                                            >
                                                <?= htmlspecialchars($p_label, ENT_QUOTES, 'UTF-8') ?>
                                            </option>
                                        <?php endforeach; ?>
                                    </select>
                                    <?php if (isset($errors['product_id'])): ?>
                                        <div id="sale_product_error" class="invalid-feedback">
                                            <?= htmlspecialchars($errors['product_id'], ENT_QUOTES, 'UTF-8') ?>
                                        </div>
                                    <?php endif; ?>
                                </div>

                                <div class="row g-3 mb-3">
                                    <!-- Quantity Sold -->
                                    <div class="col-6">
                                        <label for="sale_quantity" class="form-label fw-semibold">
                                            Quantity <span class="text-danger" aria-hidden="true">*</span>
                                        </label>
                                        <input
                                            type="number"
                                            id="sale_quantity"
                                            name="quantity_sold"
                                            min="1"
                                            step="1"
                                            inputmode="numeric"
                                            required
                                            class="form-control<?= isset($errors['quantity_sold']) ? ' is-invalid' : '' ?>"
                                            value="<?= htmlspecialchars($form['quantity_sold'], ENT_QUOTES, 'UTF-8') ?>"
                                            aria-invalid="<?= isset($errors['quantity_sold']) ? 'true' : 'false' ?>"
                                            <?= isset($errors['quantity_sold']) ? 'aria-describedby="sale_qty_error"' : '' ?>
                                        >
                                        <?php if (isset($errors['quantity_sold'])): ?>
                                            <div id="sale_qty_error" class="invalid-feedback">
                                                <?= htmlspecialchars($errors['quantity_sold'], ENT_QUOTES, 'UTF-8') ?>
                                            </div>
                                        <?php endif; ?>
                                    </div>

                                    <!-- Unit Selling Price -->
                                    <div class="col-6">
                                        <label for="sale_unit_price" class="form-label fw-semibold">
                                            Unit Price (Rs.)
                                        </label>
                                        <input
                                            type="number"
                                            id="sale_unit_price"
                                            name="unit_selling_price"
                                            min="0"
                                            step="0.01"
                                            inputmode="decimal"
                                            placeholder="Auto from item"
                                            class="form-control<?= isset($errors['unit_selling_price']) ? ' is-invalid' : '' ?>"
                                            value="<?= htmlspecialchars($form['unit_selling_price'], ENT_QUOTES, 'UTF-8') ?>"
                                            aria-invalid="<?= isset($errors['unit_selling_price']) ? 'true' : 'false' ?>"
                                            <?= isset($errors['unit_selling_price']) ? 'aria-describedby="sale_price_error"' : '' ?>
                                        >
                                        <?php if (isset($errors['unit_selling_price'])): ?>
                                            <div id="sale_price_error" class="invalid-feedback">
                                                <?= htmlspecialchars($errors['unit_selling_price'], ENT_QUOTES, 'UTF-8') ?>
                                            </div>
                                        <?php endif; ?>
                                    </div>
                                </div>

                                <!-- Customer Name -->
                                <div class="mb-3">
                                    <label for="customer_name" class="form-label fw-semibold">
                                        Customer Name <span class="text-muted fw-normal">(Optional)</span>
                                    </label>
                                    <input
                                        type="text"
                                        id="customer_name"
                                        name="customer_name"
                                        maxlength="100"
                                        placeholder="Walk-in Customer"
                                        class="form-control<?= isset($errors['customer_name']) ? ' is-invalid' : '' ?>"
                                        value="<?= htmlspecialchars($form['customer_name'], ENT_QUOTES, 'UTF-8') ?>"
                                        aria-invalid="<?= isset($errors['customer_name']) ? 'true' : 'false' ?>"
                                        <?= isset($errors['customer_name']) ? 'aria-describedby="customer_name_error"' : '' ?>
                                    >
                                    <?php if (isset($errors['customer_name'])): ?>
                                        <div id="customer_name_error" class="invalid-feedback">
                                            <?= htmlspecialchars($errors['customer_name'], ENT_QUOTES, 'UTF-8') ?>
                                        </div>
                                    <?php endif; ?>
                                </div>

                                <!-- Notes -->
                                <div class="mb-3">
                                    <label for="sale_notes" class="form-label fw-semibold">
                                        Payment / Notes <span class="text-muted fw-normal">(Optional)</span>
                                    </label>
                                    <input
                                        type="text"
                                        id="sale_notes"
                                        name="notes"
                                        maxlength="255"
                                        placeholder="e.g., Cash, JazzCash, EasyPaisa, Bank Transfer"
                                        class="form-control<?= isset($errors['notes']) ? ' is-invalid' : '' ?>"
                                        value="<?= htmlspecialchars($form['notes'], ENT_QUOTES, 'UTF-8') ?>"
                                        aria-invalid="<?= isset($errors['notes']) ? 'true' : 'false' ?>"
                                        <?= isset($errors['notes']) ? 'aria-describedby="sale_notes_error"' : '' ?>
                                    >
                                    <?php if (isset($errors['notes'])): ?>
                                        <div id="sale_notes_error" class="invalid-feedback">
                                            <?= htmlspecialchars($errors['notes'], ENT_QUOTES, 'UTF-8') ?>
                                        </div>
                                    <?php endif; ?>
                                </div>

                                <!-- Live Sale Estimate Box -->
                                <div class="ice-panel p-3 mb-4 d-flex justify-content-between align-items-center">
                                    <span class="small fw-semibold text-secondary">Estimated Sale Total</span>
                                    <strong class="fs-5 text-primary stat-value" id="sale-total-preview">Rs. 0</strong>
                                </div>

                                <button type="submit" class="btn btn-primary w-100">
                                    <i class="bi bi-receipt-cutoff me-1" aria-hidden="true"></i>
                                    Complete Sale &amp; Deduct Stock
                                </button>
                            </form>
                        <?php endif; ?>
                    </div>
                </div>
            </div>

            <!-- Right Column: Sales History + Top Sellers -->
            <div class="col-12 col-xl-7 d-flex flex-column gap-4">
                <!-- Recent Sales Table -->
                <div class="card">
                    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                        <h2 class="h6 fw-bold mb-0">Sales History (<?= htmlspecialchars($range_labels[$range], ENT_QUOTES, 'UTF-8') ?>)</h2>
                        <span class="badge text-bg-light border stat-value">
                            <?= number_format(count($sales_list)) ?> shown
                        </span>
                    </div>
                    <div class="card-body p-0">
                        <?php if (count($sales_list) === 0): ?>
                            <div class="text-center py-5 px-3">
                                <i class="bi bi-receipt fs-1 text-secondary d-block mb-2" aria-hidden="true"></i>
                                <h3 class="h6 fw-semibold mb-1">No sales recorded in this period</h3>
                                <p class="text-muted small mb-0">
                                    Record a customer sale on the left to automatically deduct stock and generate profit metrics.
                                </p>
                            </div>
                        <?php else: ?>
                            <div class="table-responsive" tabindex="0" role="region" aria-labelledby="sales-table-caption">
                                <table class="table table-hover align-middle mb-0">
                                    <caption id="sales-table-caption" class="visually-hidden">
                                        Recorded clothing shop sales with totals, profit, and receipt links
                                    </caption>
                                    <thead class="table-light">
                                        <tr>
                                            <th scope="col">#</th>
                                            <th scope="col">Product &amp; Customer</th>
                                            <th scope="col" class="text-end">Qty</th>
                                            <th scope="col" class="text-end">Total</th>
                                            <th scope="col" class="text-end">Profit</th>
                                            <th scope="col">Date</th>
                                            <th scope="col" class="text-end">Receipt</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <?php foreach ($sales_list as $sale): ?>
                                            <?php $p_val = (float) $sale['total_profit']; ?>
                                            <tr>
                                                <td class="text-muted stat-value">#<?= (int) $sale['id'] ?></td>
                                                <th scope="row" class="fw-semibold">
                                                    <div><?= htmlspecialchars($sale['product_name'], ENT_QUOTES, 'UTF-8') ?></div>
                                                    <div class="small text-muted fw-normal">
                                                        <?= htmlspecialchars($sale['size'] . ' · ' . $sale['color'] . ' · ' . $sale['customer_name'], ENT_QUOTES, 'UTF-8') ?>
                                                    </div>
                                                </th>
                                                <td class="text-end stat-value"><?= number_format((int) $sale['quantity_sold']) ?></td>
                                                <td class="text-end fw-semibold stat-value"><?= htmlspecialchars(formatPKR((float) $sale['total_amount']), ENT_QUOTES, 'UTF-8') ?></td>
                                                <td class="text-end fw-semibold stat-value <?= $p_val < 0 ? 'text-danger' : 'text-success' ?>">
                                                    <?= htmlspecialchars(formatPKR($p_val, true), ENT_QUOTES, 'UTF-8') ?>
                                                </td>
                                                <td class="small text-muted text-nowrap">
                                                    <?= htmlspecialchars(date('d M, h:i A', strtotime((string) $sale['sold_at'])), ENT_QUOTES, 'UTF-8') ?>
                                                </td>
                                                <td class="text-end">
                                                    <a
                                                        href="sale_receipt.php?id=<?= (int) $sale['id'] ?>"
                                                        class="btn btn-sm btn-outline-secondary"
                                                        aria-label="View receipt for sale #<?= (int) $sale['id'] ?>"
                                                    >
                                                        <i class="bi bi-printer" aria-hidden="true"></i>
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

                <!-- Top Selling Products Breakdown -->
                <?php if (count($top_sellers) > 0): ?>
                    <div class="card">
                        <div class="card-header bg-white py-3">
                            <h2 class="h6 fw-bold mb-0">Top Selling Clothing Items</h2>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table align-middle mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th scope="col">Product</th>
                                            <th scope="col" class="text-end">Units Sold</th>
                                            <th scope="col" class="text-end">Revenue</th>
                                            <th scope="col" class="text-end">Profit</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <?php foreach ($top_sellers as $ts): ?>
                                            <?php $ts_profit = (float) $ts['profit']; ?>
                                            <tr>
                                                <th scope="row" class="fw-semibold">
                                                    <?= htmlspecialchars($ts['product_name'], ENT_QUOTES, 'UTF-8') ?>
                                                    <span class="small text-muted fw-normal">
                                                        (<?= htmlspecialchars($ts['size'] . ', ' . $ts['color'], ENT_QUOTES, 'UTF-8') ?>)
                                                    </span>
                                                </th>
                                                <td class="text-end fw-semibold stat-value"><?= number_format((int) $ts['qty_sold']) ?></td>
                                                <td class="text-end stat-value"><?= htmlspecialchars(formatPKR((float) $ts['revenue']), ENT_QUOTES, 'UTF-8') ?></td>
                                                <td class="text-end fw-semibold stat-value <?= $ts_profit < 0 ? 'text-danger' : 'text-success' ?>">
                                                    <?= htmlspecialchars(formatPKR($ts_profit, true), ENT_QUOTES, 'UTF-8') ?>
                                                </td>
                                            </tr>
                                        <?php endforeach; ?>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                <?php endif; ?>
            </div>
        </div>
    </div>
</main>

<?php include __DIR__ . '/includes/footer.php'; ?>
