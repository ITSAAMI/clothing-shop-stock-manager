<?php
/**
 * Step 17: Printable & CSV Inventory & Sales Reports Page
 * Displays category-level inventory valuation, period sales/profit summaries,
 * and low-stock restock checklists with one-click CSV exports and clean print support.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';

$page_title  = 'Reports & Exports — Syed & Sons';
$active_page = 'reports';

$low_stock_threshold = getLowStockThreshold($conn);
$categories_list     = getProductCategories($conn);

// Read & validate filters
$range = strtolower(trim((string) ($_GET['range'] ?? 'all')));
if (!in_array($range, ['all', 'today', '7d', '30d'], true)) {
    $range = 'all';
}

$filter_category = trim((string) ($_GET['category'] ?? ''));
if ($filter_category !== '' && !in_array($filter_category, $categories_list, true)) {
    $filter_category = '';
}

$range_labels = [
    'all'   => 'All Time',
    'today' => 'Today',
    '7d'    => 'Last 7 Days',
    '30d'   => 'Last 30 Days',
];

$date_where = match ($range) {
    'today' => 'WHERE DATE(s.sold_at) = CURDATE()',
    '7d'    => 'WHERE s.sold_at >= DATE_SUB(NOW(), INTERVAL 7 DAY)',
    '30d'   => 'WHERE s.sold_at >= DATE_SUB(NOW(), INTERVAL 30 DAY)',
    default => '',
};

$inv_totals = [
    'item_count'       => 0,
    'total_units'      => 0,
    'cost_value'       => 0.00,
    'retail_value'     => 0.00,
    'potential_profit' => 0.00,
];

$sales_totals = [
    'sale_count'    => 0,
    'units_sold'    => 0,
    'total_revenue' => 0.00,
    'total_profit'  => 0.00,
];

$category_breakdown = [];
$sales_rows         = [];
$restock_items      = [];
$query_error        = $db_error;

if ($conn instanceof mysqli) {
    try {
        // 1. Category-wise Inventory Valuation Summary
        if ($filter_category !== '') {
            $cat_stmt = $conn->prepare("
                SELECT
                    category,
                    COUNT(*) AS item_count,
                    COALESCE(SUM(quantity), 0) AS total_units,
                    COALESCE(SUM(purchase_price * quantity), 0) AS cost_value,
                    COALESCE(SUM(selling_price * quantity), 0) AS retail_value
                FROM products
                WHERE category = ?
                GROUP BY category
                ORDER BY retail_value DESC, category ASC
            ");
            $cat_stmt->bind_param('s', $filter_category);
        } else {
            $cat_stmt = $conn->prepare("
                SELECT
                    category,
                    COUNT(*) AS item_count,
                    COALESCE(SUM(quantity), 0) AS total_units,
                    COALESCE(SUM(purchase_price * quantity), 0) AS cost_value,
                    COALESCE(SUM(selling_price * quantity), 0) AS retail_value
                FROM products
                GROUP BY category
                ORDER BY retail_value DESC, category ASC
            ");
        }
        $cat_stmt->execute();
        $category_breakdown = $cat_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $cat_stmt->close();

        foreach ($category_breakdown as $cb) {
            $inv_totals['item_count']   += (int) $cb['item_count'];
            $inv_totals['total_units']  += (int) $cb['total_units'];
            $inv_totals['cost_value']   += (float) $cb['cost_value'];
            $inv_totals['retail_value'] += (float) $cb['retail_value'];
        }
        $inv_totals['potential_profit'] = $inv_totals['retail_value'] - $inv_totals['cost_value'];

        // 2. Sales & Profit Summary for the selected period
        $s_sum = $conn->prepare("
            SELECT
                COUNT(*) AS sale_count,
                COALESCE(SUM(s.quantity_sold), 0) AS units_sold,
                COALESCE(SUM(s.total_amount), 0) AS total_revenue,
                COALESCE(SUM(s.total_profit), 0) AS total_profit
            FROM sales s
            {$date_where}
        ");
        $s_sum->execute();
        $s_row = $s_sum->get_result()->fetch_assoc();
        $s_sum->close();
        if ($s_row) {
            $sales_totals['sale_count']    = (int) $s_row['sale_count'];
            $sales_totals['units_sold']    = (int) $s_row['units_sold'];
            $sales_totals['total_revenue'] = (float) $s_row['total_revenue'];
            $sales_totals['total_profit']  = (float) $s_row['total_profit'];
        }

        // 3. Detailed Sales Ledger (for print report)
        $s_list = $conn->prepare("
            SELECT
                s.id,
                s.customer_name,
                s.quantity_sold,
                s.unit_selling_price,
                s.total_amount,
                s.total_profit,
                s.sold_at,
                p.product_name,
                p.size,
                p.color
            FROM sales s
            INNER JOIN products p ON p.id = s.product_id
            {$date_where}
            ORDER BY s.sold_at DESC, s.id DESC
            LIMIT 50
        ");
        $s_list->execute();
        $sales_rows = $s_list->get_result()->fetch_all(MYSQLI_ASSOC);
        $s_list->close();

        // 4. Low-Stock Restock Checklist
        $low_stmt = $conn->prepare("
            SELECT id, product_name, category, size, color, quantity, purchase_price, selling_price
            FROM products
            WHERE quantity <= ?
            ORDER BY quantity ASC, product_name ASC
        ");
        $low_stmt->bind_param('i', $low_stock_threshold);
        $low_stmt->execute();
        $restock_items = $low_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $low_stmt->close();
    } catch (mysqli_sql_exception $e) {
        $query_error = 'Could not load report data right now. Please refresh and try again.';
    }
}

$sales_margin_pct = $sales_totals['total_revenue'] > 0
    ? round(($sales_totals['total_profit'] / $sales_totals['total_revenue']) * 100, 1)
    : 0.0;

$inv_export_url   = 'export_csv.php?type=inventory' . ($filter_category !== '' ? '&category=' . urlencode($filter_category) : '');
$sales_export_url = 'export_csv.php?type=sales&range=' . urlencode($range);
$low_export_url   = 'export_csv.php?type=low_stock';

include __DIR__ . '/includes/header.php';
include __DIR__ . '/includes/sidebar.php';
?>

<main id="main-content" class="app-main flex-grow-1 p-3 p-md-4">
    <div class="container-fluid px-0">
        <!-- Print-Only Clean Report Masthead -->
        <div class="report-print-header d-none d-print-flex justify-content-between align-items-end border-bottom pb-3 mb-4">
            <div>
                <h1 class="h4 fw-bold mb-1">Syed &amp; Sons — Inventory &amp; Sales Report</h1>
                <p class="small text-muted mb-0">
                    Sales Period: <?= htmlspecialchars($range_labels[$range], ENT_QUOTES, 'UTF-8') ?>
                    &middot;
                    Category: <?= $filter_category !== '' ? htmlspecialchars($filter_category, ENT_QUOTES, 'UTF-8') : 'All Categories' ?>
                </p>
            </div>
            <div class="text-end small text-muted">
                Generated <?= htmlspecialchars(date('d M Y, h:i A'), ENT_QUOTES, 'UTF-8') ?>
            </div>
        </div>

        <!-- Screen Page Heading + Print Trigger -->
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2 mb-4 d-print-none">
            <div>
                <h1 class="h3 fw-bold mb-1">Reports &amp; Exports</h1>
                <p class="text-muted mb-0">
                    Review store valuation, sales performance, and download spreadsheet-ready CSV reports.
                </p>
            </div>
            <button type="button" id="printReportBtn" class="btn btn-primary">
                <i class="bi bi-printer me-1" aria-hidden="true"></i>Print Report
            </button>
        </div>

        <?php if ($query_error !== ''): ?>
            <div class="alert alert-danger" role="alert">
                <i class="bi bi-exclamation-octagon-fill me-2" aria-hidden="true"></i>
                <?= htmlspecialchars($query_error, ENT_QUOTES, 'UTF-8') ?>
            </div>
        <?php endif; ?>

        <!-- Filter Bar (Hidden on Print) -->
        <div class="card mb-4 d-print-none">
            <div class="card-body py-3">
                <form method="GET" action="reports.php" class="row g-2 align-items-end">
                    <div class="col-12 col-sm-5 col-md-4">
                        <label for="report-range" class="form-label small fw-semibold mb-1">Sales Report Period</label>
                        <select id="report-range" name="range" class="form-select">
                            <?php foreach ($range_labels as $r_key => $r_label): ?>
                                <option value="<?= htmlspecialchars($r_key, ENT_QUOTES, 'UTF-8') ?>" <?= $range === $r_key ? 'selected' : '' ?>>
                                    <?= htmlspecialchars($r_label, ENT_QUOTES, 'UTF-8') ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div class="col-12 col-sm-5 col-md-4">
                        <label for="report-category" class="form-label small fw-semibold mb-1">Inventory Category</label>
                        <select id="report-category" name="category" class="form-select">
                            <option value="">All Categories</option>
                            <?php foreach ($categories_list as $cat): ?>
                                <option value="<?= htmlspecialchars($cat, ENT_QUOTES, 'UTF-8') ?>" <?= $filter_category === $cat ? 'selected' : '' ?>>
                                    <?= htmlspecialchars($cat, ENT_QUOTES, 'UTF-8') ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div class="col-12 col-sm-2 col-md-auto d-flex gap-2">
                        <button type="submit" class="btn btn-primary px-4">
                            <i class="bi bi-funnel me-1" aria-hidden="true"></i>Apply
                        </button>
                        <?php if ($range !== 'all' || $filter_category !== ''): ?>
                            <a href="reports.php" class="btn btn-outline-secondary">Reset</a>
                        <?php endif; ?>
                    </div>
                </form>
            </div>
        </div>

        <!-- Executive Summary KPI Cards -->
        <section class="row g-3 mb-4" aria-label="Report summary metrics">
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="stat-icon bg-primary-subtle text-primary">
                            <i class="bi bi-boxes" aria-hidden="true"></i>
                        </div>
                        <div>
                            <p class="text-muted small fw-semibold mb-1">Stock Retail Value</p>
                            <p class="h4 fw-bold stat-value mb-0"><?= htmlspecialchars(formatPKR($inv_totals['retail_value']), ENT_QUOTES, 'UTF-8') ?></p>
                            <p class="small text-muted mb-0 stat-value">Cost: <?= htmlspecialchars(formatPKR($inv_totals['cost_value']), ENT_QUOTES, 'UTF-8') ?></p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="stat-icon bg-info-subtle text-info-emphasis">
                            <i class="bi bi-wallet2" aria-hidden="true"></i>
                        </div>
                        <div>
                            <p class="text-muted small fw-semibold mb-1">Potential Stock Profit</p>
                            <p class="h4 fw-bold stat-value mb-0 <?= $inv_totals['potential_profit'] < 0 ? 'text-danger' : 'text-primary' ?>">
                                <?= htmlspecialchars(formatPKR($inv_totals['potential_profit']), ENT_QUOTES, 'UTF-8') ?>
                            </p>
                            <p class="small text-muted mb-0 stat-value"><?= number_format($inv_totals['total_units']) ?> total units</p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="stat-icon bg-warning-subtle text-warning-emphasis">
                            <i class="bi bi-cash-coin" aria-hidden="true"></i>
                        </div>
                        <div>
                            <p class="text-muted small fw-semibold mb-1">Sales Revenue (<?= htmlspecialchars($range_labels[$range], ENT_QUOTES, 'UTF-8') ?>)</p>
                            <p class="h4 fw-bold stat-value mb-0"><?= htmlspecialchars(formatPKR($sales_totals['total_revenue']), ENT_QUOTES, 'UTF-8') ?></p>
                            <p class="small text-muted mb-0 stat-value"><?= number_format($sales_totals['units_sold']) ?> units sold</p>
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
                            <p class="text-muted small fw-semibold mb-1">Net Sales Profit (<?= number_format($sales_margin_pct, 1) ?>%)</p>
                            <p class="h4 fw-bold stat-value mb-0 <?= $sales_totals['total_profit'] < 0 ? 'text-danger' : 'text-success' ?>">
                                <?= htmlspecialchars(formatPKR($sales_totals['total_profit']), ENT_QUOTES, 'UTF-8') ?>
                            </p>
                            <p class="small text-muted mb-0 stat-value"><?= number_format($sales_totals['sale_count']) ?> sales</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- One-Click CSV Download Cards (Hidden on Print) -->
        <section class="row g-3 mb-4 d-print-none" aria-label="Download CSV spreadsheets">
            <div class="col-12 col-md-4">
                <div class="card h-100">
                    <div class="card-body d-flex flex-column justify-content-between gap-3">
                        <div>
                            <span class="badge text-bg-primary mb-2">Spreadsheet Export</span>
                            <h2 class="h6 fw-bold mb-1">Inventory Valuation CSV</h2>
                            <p class="small text-muted mb-0">
                                Full catalog list with cost price, selling price, stock status, and valuation totals.
                            </p>
                        </div>
                        <a href="<?= htmlspecialchars($inv_export_url, ENT_QUOTES, 'UTF-8') ?>" class="btn btn-outline-primary btn-sm">
                            <i class="bi bi-file-earmark-spreadsheet me-1" aria-hidden="true"></i>
                            Download Inventory CSV
                        </a>
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-4">
                <div class="card h-100">
                    <div class="card-body d-flex flex-column justify-content-between gap-3">
                        <div>
                            <span class="badge text-bg-success mb-2">Spreadsheet Export</span>
                            <h2 class="h6 fw-bold mb-1">Sales &amp; Profit CSV (<?= htmlspecialchars($range_labels[$range], ENT_QUOTES, 'UTF-8') ?>)</h2>
                            <p class="small text-muted mb-0">
                                Every recorded customer sale with unit cost, selling price, total revenue, and net profit.
                            </p>
                        </div>
                        <a href="<?= htmlspecialchars($sales_export_url, ENT_QUOTES, 'UTF-8') ?>" class="btn btn-outline-success btn-sm">
                            <i class="bi bi-file-earmark-spreadsheet me-1" aria-hidden="true"></i>
                            Download Sales CSV
                        </a>
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-4">
                <div class="card h-100">
                    <div class="card-body d-flex flex-column justify-content-between gap-3">
                        <div>
                            <span class="badge text-bg-warning mb-2">Supplier Restock List</span>
                            <h2 class="h6 fw-bold mb-1">Low Stock CSV (&le; <?= number_format($low_stock_threshold) ?> units)</h2>
                            <p class="small text-muted mb-0">
                                Ready-to-share restock order list covering <?= number_format(count($restock_items)) ?> item<?= count($restock_items) === 1 ? '' : 's' ?> needing attention.
                            </p>
                        </div>
                        <a href="<?= htmlspecialchars($low_export_url, ENT_QUOTES, 'UTF-8') ?>" class="btn btn-outline-warning text-dark btn-sm">
                            <i class="bi bi-file-earmark-spreadsheet me-1" aria-hidden="true"></i>
                            Download Restock CSV
                        </a>
                    </div>
                </div>
            </div>
        </section>

        <!-- Category Inventory Valuation Table -->
        <div class="card mb-4">
            <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                <h2 class="h6 fw-bold mb-0">Inventory Valuation by Category</h2>
                <span class="badge text-bg-light border stat-value">
                    <?= number_format(count($category_breakdown)) ?> categor<?= count($category_breakdown) === 1 ? 'y' : 'ies' ?>
                </span>
            </div>
            <div class="card-body p-0">
                <?php if (count($category_breakdown) === 0): ?>
                    <div class="text-center py-4 text-muted small">No inventory items found for the selected filter.</div>
                <?php else: ?>
                    <div class="table-responsive" tabindex="0" role="region" aria-labelledby="cat-val-caption">
                        <table class="table table-hover align-middle mb-0">
                            <caption id="cat-val-caption" class="visually-hidden">
                                Inventory cost and retail valuation grouped by clothing category
                            </caption>
                            <thead class="table-light">
                                <tr>
                                    <th scope="col">Category</th>
                                    <th scope="col" class="text-end">Styles</th>
                                    <th scope="col" class="text-end">Units in Stock</th>
                                    <th scope="col" class="text-end">Cost Value</th>
                                    <th scope="col" class="text-end">Retail Value</th>
                                    <th scope="col" class="text-end">Potential Profit</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach ($category_breakdown as $cb): ?>
                                    <?php $pot = (float) $cb['retail_value'] - (float) $cb['cost_value']; ?>
                                    <tr>
                                        <th scope="row" class="fw-semibold"><?= htmlspecialchars($cb['category'], ENT_QUOTES, 'UTF-8') ?></th>
                                        <td class="text-end stat-value"><?= number_format((int) $cb['item_count']) ?></td>
                                        <td class="text-end stat-value"><?= number_format((int) $cb['total_units']) ?></td>
                                        <td class="text-end stat-value"><?= htmlspecialchars(formatPKR((float) $cb['cost_value']), ENT_QUOTES, 'UTF-8') ?></td>
                                        <td class="text-end fw-semibold stat-value"><?= htmlspecialchars(formatPKR((float) $cb['retail_value']), ENT_QUOTES, 'UTF-8') ?></td>
                                        <td class="text-end fw-semibold stat-value <?= $pot < 0 ? 'text-danger' : 'text-success' ?>">
                                            <?= htmlspecialchars(formatPKR($pot, true), ENT_QUOTES, 'UTF-8') ?>
                                        </td>
                                    </tr>
                                <?php endforeach; ?>
                            </tbody>
                            <tfoot class="table-light">
                                <tr>
                                    <th scope="row">Total</th>
                                    <td class="text-end fw-bold stat-value"><?= number_format($inv_totals['item_count']) ?></td>
                                    <td class="text-end fw-bold stat-value"><?= number_format($inv_totals['total_units']) ?></td>
                                    <td class="text-end fw-bold stat-value"><?= htmlspecialchars(formatPKR($inv_totals['cost_value']), ENT_QUOTES, 'UTF-8') ?></td>
                                    <td class="text-end fw-bold stat-value"><?= htmlspecialchars(formatPKR($inv_totals['retail_value']), ENT_QUOTES, 'UTF-8') ?></td>
                                    <td class="text-end fw-bold stat-value <?= $inv_totals['potential_profit'] < 0 ? 'text-danger' : 'text-success' ?>">
                                        <?= htmlspecialchars(formatPKR($inv_totals['potential_profit'], true), ENT_QUOTES, 'UTF-8') ?>
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                <?php endif; ?>
            </div>
        </div>

        <div class="row g-4">
            <!-- Sales Report Table -->
            <div class="col-12 col-xl-7">
                <div class="card h-100">
                    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                        <h2 class="h6 fw-bold mb-0">Sales Summary (<?= htmlspecialchars($range_labels[$range], ENT_QUOTES, 'UTF-8') ?>)</h2>
                        <span class="badge text-bg-light border stat-value">
                            <?= number_format(count($sales_rows)) ?> shown
                        </span>
                    </div>
                    <div class="card-body p-0">
                        <?php if (count($sales_rows) === 0): ?>
                            <div class="text-center py-4 text-muted small">No sales recorded in this period.</div>
                        <?php else: ?>
                            <div class="table-responsive" tabindex="0" role="region" aria-labelledby="sales-rep-caption">
                                <table class="table table-hover align-middle mb-0">
                                    <caption id="sales-rep-caption" class="visually-hidden">
                                        Detailed sales report for the selected date range
                                    </caption>
                                    <thead class="table-light">
                                        <tr>
                                            <th scope="col">#</th>
                                            <th scope="col">Product &amp; Customer</th>
                                            <th scope="col" class="text-end">Qty</th>
                                            <th scope="col" class="text-end">Revenue</th>
                                            <th scope="col" class="text-end">Profit</th>
                                            <th scope="col">Date</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <?php foreach ($sales_rows as $sr): ?>
                                            <?php $sp = (float) $sr['total_profit']; ?>
                                            <tr>
                                                <td class="text-muted stat-value">#<?= (int) $sr['id'] ?></td>
                                                <th scope="row" class="fw-semibold">
                                                    <div><?= htmlspecialchars($sr['product_name'], ENT_QUOTES, 'UTF-8') ?></div>
                                                    <div class="small text-muted fw-normal">
                                                        <?= htmlspecialchars($sr['size'] . ' · ' . $sr['color'] . ' · ' . $sr['customer_name'], ENT_QUOTES, 'UTF-8') ?>
                                                    </div>
                                                </th>
                                                <td class="text-end stat-value"><?= number_format((int) $sr['quantity_sold']) ?></td>
                                                <td class="text-end fw-semibold stat-value"><?= htmlspecialchars(formatPKR((float) $sr['total_amount']), ENT_QUOTES, 'UTF-8') ?></td>
                                                <td class="text-end fw-semibold stat-value <?= $sp < 0 ? 'text-danger' : 'text-success' ?>">
                                                    <?= htmlspecialchars(formatPKR($sp, true), ENT_QUOTES, 'UTF-8') ?>
                                                </td>
                                                <td class="small text-muted text-nowrap">
                                                    <?= htmlspecialchars(date('d M Y', strtotime((string) $sr['sold_at'])), ENT_QUOTES, 'UTF-8') ?>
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

            <!-- Restock Checklist Table -->
            <div class="col-12 col-xl-5">
                <div class="card h-100">
                    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                        <h2 class="h6 fw-bold mb-0">Restock Checklist (&le; <?= number_format($low_stock_threshold) ?>)</h2>
                        <span class="badge text-bg-warning stat-value">
                            <?= number_format(count($restock_items)) ?> item<?= count($restock_items) === 1 ? '' : 's' ?>
                        </span>
                    </div>
                    <div class="card-body p-0">
                        <?php if (count($restock_items) === 0): ?>
                            <div class="text-center py-4 text-muted small">All clothing items are above the minimum stock level.</div>
                        <?php else: ?>
                            <div class="table-responsive" tabindex="0" role="region" aria-labelledby="restock-rep-caption">
                                <table class="table table-hover align-middle mb-0">
                                    <caption id="restock-rep-caption" class="visually-hidden">
                                        Low-stock clothing items requiring supplier restock
                                    </caption>
                                    <thead class="table-light">
                                        <tr>
                                            <th scope="col">Item</th>
                                            <th scope="col" class="text-end">Qty</th>
                                            <th scope="col" class="text-end">Cost</th>
                                            <th scope="col" class="text-end d-print-none">Action</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <?php foreach ($restock_items as $ri): ?>
                                            <?php $rqty = (int) $ri['quantity']; ?>
                                            <tr class="<?= $rqty <= 0 ? 'table-danger' : 'table-warning' ?>">
                                                <th scope="row" class="fw-semibold">
                                                    <div><?= htmlspecialchars($ri['product_name'], ENT_QUOTES, 'UTF-8') ?></div>
                                                    <div class="small text-muted fw-normal">
                                                        <?= htmlspecialchars($ri['category'] . ' · ' . $ri['size'] . ' · ' . $ri['color'], ENT_QUOTES, 'UTF-8') ?>
                                                    </div>
                                                </th>
                                                <td class="text-end fw-bold stat-value"><?= number_format($rqty) ?></td>
                                                <td class="text-end stat-value"><?= htmlspecialchars(formatPKR((float) $ri['purchase_price']), ENT_QUOTES, 'UTF-8') ?></td>
                                                <td class="text-end d-print-none">
                                                    <a href="add_stock.php?product_id=<?= (int) $ri['id'] ?>" class="btn btn-sm btn-success">
                                                        + Stock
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
        </div>
    </div>
</main>

<?php include __DIR__ . '/includes/footer.php'; ?>
