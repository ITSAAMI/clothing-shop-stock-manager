<?php
/**
 * Step 3: Dashboard Page
 * Displays live inventory summary metrics and recent clothing items
 * using reusable header, sidebar, and footer templates.
 */

require_once __DIR__ . '/config/db.php';

$page_title  = 'Dashboard — Clothing Stock Manager';
$active_page = 'dashboard';

// Default summary values (updated from real MySQL queries below)
$stats = [
    'total_products'    => 0,
    'total_quantity'    => 0,
    'low_stock_count'   => 0,
    'out_of_stock_count'=> 0,
    'total_stock_value' => 0.00,
];
$recent_products = [];
$query_error = $db_error;

if ($conn instanceof mysqli) {
    try {
        // 1. Fetch live dashboard KPI counts using a prepared statement
        $summary_sql = "
            SELECT
                COUNT(*) AS total_products,
                COALESCE(SUM(quantity), 0) AS total_quantity,
                COALESCE(SUM(CASE WHEN quantity > 0 AND quantity <= 5 THEN 1 ELSE 0 END), 0) AS low_stock_count,
                COALESCE(SUM(CASE WHEN quantity = 0 THEN 1 ELSE 0 END), 0) AS out_of_stock_count,
                COALESCE(SUM(selling_price * quantity), 0) AS total_stock_value
            FROM products
        ";
        $summary_stmt = $conn->prepare($summary_sql);
        $summary_stmt->execute();
        $summary_row = $summary_stmt->get_result()->fetch_assoc();
        $summary_stmt->close();

        if ($summary_row) {
            $stats['total_products']     = (int) $summary_row['total_products'];
            $stats['total_quantity']     = (int) $summary_row['total_quantity'];
            $stats['low_stock_count']    = (int) $summary_row['low_stock_count'];
            $stats['out_of_stock_count'] = (int) $summary_row['out_of_stock_count'];
            $stats['total_stock_value']  = (float) $summary_row['total_stock_value'];
        }

        // 2. Fetch the 5 most recently added products
        $recent_sql = "
            SELECT id, product_name, category, size, color, selling_price, quantity, created_at
            FROM products
            ORDER BY created_at DESC, id DESC
            LIMIT 5
        ";
        $recent_stmt = $conn->prepare($recent_sql);
        $recent_stmt->execute();
        $recent_products = $recent_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $recent_stmt->close();
    } catch (mysqli_sql_exception $e) {
        $query_error = $e->getMessage();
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
                <h1 class="h3 fw-bold mb-1">Dashboard</h1>
                <p class="text-muted mb-0">Live overview of your clothing shop stock inventory.</p>
            </div>
        </div>

        <?php if ($query_error !== ''): ?>
            <div class="alert alert-danger" role="alert">
                <strong>Database Error:</strong>
                <?= htmlspecialchars($query_error, ENT_QUOTES, 'UTF-8') ?>
            </div>
        <?php endif; ?>

        <!-- Summary KPI Cards -->
        <section class="row g-3 mb-4" aria-label="Inventory summary cards">
            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="stat-icon bg-primary-subtle text-primary">
                            <i class="bi bi-tags-fill" aria-hidden="true"></i>
                        </div>
                        <div>
                            <p class="text-muted small fw-semibold mb-1">Total Products</p>
                            <p class="h4 fw-bold stat-value mb-0"><?= number_format($stats['total_products']) ?></p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="stat-icon bg-success-subtle text-success">
                            <i class="bi bi-boxes" aria-hidden="true"></i>
                        </div>
                        <div>
                            <p class="text-muted small fw-semibold mb-1">Available Units</p>
                            <p class="h4 fw-bold stat-value mb-0"><?= number_format($stats['total_quantity']) ?></p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="stat-icon bg-warning-subtle text-warning-emphasis">
                            <i class="bi bi-exclamation-triangle-fill" aria-hidden="true"></i>
                        </div>
                        <div>
                            <p class="text-muted small fw-semibold mb-1">Low Stock (&le; 5)</p>
                            <p class="h4 fw-bold stat-value mb-0"><?= number_format($stats['low_stock_count']) ?></p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-12 col-sm-6 col-xl-3">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="stat-icon bg-info-subtle text-info-emphasis">
                            <i class="bi bi-currency-dollar" aria-hidden="true"></i>
                        </div>
                        <div>
                            <p class="text-muted small fw-semibold mb-1">Total Stock Value</p>
                            <p class="h4 fw-bold stat-value mb-0">$<?= number_format($stats['total_stock_value'], 2) ?></p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Main Dashboard Content Grid -->
        <section class="row g-4" aria-label="Inventory details">
            <!-- Recently Added Products Table -->
            <div class="col-12 col-xl-8">
                <div class="card shadow-sm border-0 h-100">
                    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                        <h2 class="h6 fw-bold mb-0">Recently Added Clothing Items</h2>
                        <span class="badge text-bg-light border">Latest 5</span>
                    </div>
                    <div class="card-body p-0">
                        <?php if (count($recent_products) === 0): ?>
                            <div class="text-center py-5 px-3">
                                <i class="bi bi-inbox fs-1 text-secondary d-block mb-2" aria-hidden="true"></i>
                                <h3 class="h6 fw-semibold mb-1">No clothing products added yet</h3>
                                <p class="text-muted small mb-0">
                                    Your <code>products</code> table is connected and ready. Once we build the
                                    Add Product page in the next step, your latest items will appear here automatically.
                                </p>
                            </div>
                        <?php else: ?>
                            <div class="table-responsive">
                                <table class="table table-hover align-middle mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th scope="col">Product</th>
                                            <th scope="col">Category</th>
                                            <th scope="col">Size / Color</th>
                                            <th scope="col" class="text-end">Price</th>
                                            <th scope="col" class="text-end">Stock</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <?php foreach ($recent_products as $product): ?>
                                            <tr>
                                                <td class="fw-semibold"><?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?></td>
                                                <td><?= htmlspecialchars($product['category'], ENT_QUOTES, 'UTF-8') ?></td>
                                                <td>
                                                    <span class="badge text-bg-light border">
                                                        <?= htmlspecialchars($product['size'], ENT_QUOTES, 'UTF-8') ?>
                                                    </span>
                                                    <span class="ms-1"><?= htmlspecialchars($product['color'], ENT_QUOTES, 'UTF-8') ?></span>
                                                </td>
                                                <td class="text-end stat-value">$<?= number_format((float) $product['selling_price'], 2) ?></td>
                                                <td class="text-end stat-value"><?= number_format((int) $product['quantity']) ?></td>
                                            </tr>
                                        <?php endforeach; ?>
                                    </tbody>
                                </table>
                            </div>
                        <?php endif; ?>
                    </div>
                </div>
            </div>

            <!-- Stock Health Overview Card -->
            <div class="col-12 col-xl-4">
                <div class="card shadow-sm border-0 h-100">
                    <div class="card-header bg-white py-3">
                        <h2 class="h6 fw-bold mb-0">Stock Health Overview</h2>
                    </div>
                    <div class="card-body">
                        <ul class="list-group list-group-flush">
                            <li class="list-group-item px-0 d-flex justify-content-between align-items-center">
                                <span>Healthy Stock (&gt; 5 units)</span>
                                <span class="badge rounded-pill text-bg-success stat-value">
                                    <?= number_format(max(0, $stats['total_products'] - $stats['low_stock_count'] - $stats['out_of_stock_count'])) ?>
                                </span>
                            </li>
                            <li class="list-group-item px-0 d-flex justify-content-between align-items-center">
                                <span>Low Stock (1&ndash;5 units)</span>
                                <span class="badge rounded-pill text-bg-warning stat-value">
                                    <?= number_format($stats['low_stock_count']) ?>
                                </span>
                            </li>
                            <li class="list-group-item px-0 d-flex justify-content-between align-items-center">
                                <span>Out of Stock (0 units)</span>
                                <span class="badge rounded-pill text-bg-danger stat-value">
                                    <?= number_format($stats['out_of_stock_count']) ?>
                                </span>
                            </li>
                        </ul>

                        <div class="mt-4 pt-3 border-top small text-muted">
                            <p class="mb-0">
                                <i class="bi bi-info-circle me-1" aria-hidden="true"></i>
                                All dashboard counters read live data directly from the MySQL <code>products</code> table.
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </div>
</main>

<?php include __DIR__ . '/includes/footer.php'; ?>
