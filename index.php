<?php
/**
 * Dashboard Page (Phase 3 Retail Design Language)
 * Live overview of clothing inventory, spotlight stock actions,
 * clickable category browse tiles, KPI metrics, and recent items.
 */

require_once __DIR__ . '/config/db.php';

$page_title  = 'Dashboard — StyleStock Clothing Manager';
$active_page = 'dashboard';

// Read configurable low-stock threshold from MySQL settings (default: 5)
$low_stock_threshold = getLowStockThreshold($conn);

// Default summary values (updated from real MySQL queries below)
$stats = [
    'total_products'     => 0,
    'total_quantity'     => 0,
    'low_stock_count'    => 0,
    'out_of_stock_count' => 0,
    'total_stock_value'  => 0.00,
    'total_categories'   => 0,
    'tx_in_count'        => 0,
    'tx_out_count'       => 0,
];
$recent_products    = [];
$low_stock_warnings = [];
$category_tiles     = [];
$query_error        = $db_error;

/**
 * Picks an appropriate Bootstrap Icon for each clothing category tile.
 */
function getCategoryIcon(string $category_name): string
{
    $lower = strtolower($category_name);
    if (str_contains($lower, 'shirt') || str_contains($lower, 'tee') || str_contains($lower, 'top')) {
        return 'bi-person-standing';
    }
    if (str_contains($lower, 'jacket') || str_contains($lower, 'hoodie') || str_contains($lower, 'coat')) {
        return 'bi-layers';
    }
    if (str_contains($lower, 'dress')) {
        return 'bi-stars';
    }
    if (str_contains($lower, 'jean') || str_contains($lower, 'trouser') || str_contains($lower, 'pant')) {
        return 'bi-scissors';
    }
    if (str_contains($lower, 'active') || str_contains($lower, 'sport')) {
        return 'bi-lightning-charge';
    }
    if (str_contains($lower, 'accessor') || str_contains($lower, 'bag') || str_contains($lower, 'cap')) {
        return 'bi-bag-heart';
    }
    return 'bi-tag';
}

if ($conn instanceof mysqli) {
    try {
        // 1. Fetch live dashboard KPI counts using a prepared statement & configurable threshold
        $summary_sql = "
            SELECT
                COUNT(*) AS total_products,
                COALESCE(SUM(quantity), 0) AS total_quantity,
                COALESCE(SUM(CASE WHEN quantity > 0 AND quantity <= ? THEN 1 ELSE 0 END), 0) AS low_stock_count,
                COALESCE(SUM(CASE WHEN quantity = 0 THEN 1 ELSE 0 END), 0) AS out_of_stock_count,
                COALESCE(SUM(selling_price * quantity), 0) AS total_stock_value
            FROM products
        ";
        $summary_stmt = $conn->prepare($summary_sql);
        $summary_stmt->bind_param('i', $low_stock_threshold);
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

        // 2. Fetch transaction movement counts for the spotlight cards
        $tx_stmt = $conn->prepare("
            SELECT
                COALESCE(SUM(CASE WHEN transaction_type = 'IN' THEN 1 ELSE 0 END), 0) AS tx_in_count,
                COALESCE(SUM(CASE WHEN transaction_type = 'OUT' THEN 1 ELSE 0 END), 0) AS tx_out_count
            FROM stock_transactions
        ");
        $tx_stmt->execute();
        $tx_row = $tx_stmt->get_result()->fetch_assoc();
        $tx_stmt->close();
        if ($tx_row) {
            $stats['tx_in_count']  = (int) $tx_row['tx_in_count'];
            $stats['tx_out_count'] = (int) $tx_row['tx_out_count'];
        }

        // 3. Fetch top 6 categories with product counts for clickable category tiles
        $cat_stmt = $conn->prepare("
            SELECT c.name, COUNT(p.id) AS product_count
            FROM product_categories c
            LEFT JOIN products p ON p.category = c.name
            GROUP BY c.id, c.name
            ORDER BY product_count DESC, c.name ASC
            LIMIT 6
        ");
        $cat_stmt->execute();
        $category_tiles = $cat_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $cat_stmt->close();

        $cat_cnt_stmt = $conn->prepare('SELECT COUNT(*) AS total_categories FROM product_categories');
        $cat_cnt_stmt->execute();
        $stats['total_categories'] = (int) $cat_cnt_stmt->get_result()->fetch_assoc()['total_categories'];
        $cat_cnt_stmt->close();

        // 4. Fetch the 5 most recently added products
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

        // 5. Fetch top 5 products needing restock for the dashboard warning banner
        $warn_sql = "
            SELECT id, product_name, size, color, quantity
            FROM products
            WHERE quantity <= ?
            ORDER BY quantity ASC, product_name ASC
            LIMIT 5
        ";
        $warn_stmt = $conn->prepare($warn_sql);
        $warn_stmt->bind_param('i', $low_stock_threshold);
        $warn_stmt->execute();
        $low_stock_warnings = $warn_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $warn_stmt->close();
    } catch (mysqli_sql_exception $e) {
        $query_error = $e->getMessage();
    }
}

$total_alerts  = $stats['low_stock_count'] + $stats['out_of_stock_count'];
$healthy_count = max(0, $stats['total_products'] - $stats['low_stock_count'] - $stats['out_of_stock_count']);

include __DIR__ . '/includes/header.php';
include __DIR__ . '/includes/sidebar.php';
?>

<main id="main-content" class="app-main flex-grow-1 p-3 p-md-4">
    <div class="container-fluid px-0">
        <?php if ($query_error !== ''): ?>
            <div class="alert alert-danger mb-4" role="alert">
                <strong>Database Error:</strong>
                <?= htmlspecialchars($query_error, ENT_QUOTES, 'UTF-8') ?>
            </div>
        <?php endif; ?>

        <!-- Signature Retail Hero Inventory Banner -->
        <section class="hero-banner p-4 p-lg-5 mb-4" aria-label="Store inventory hero">
            <div class="row align-items-center g-4">
                <div class="col-12 col-lg-7">
                    <span class="hero-eyebrow mb-3">
                        <i class="bi bi-stars" aria-hidden="true"></i>
                        Live Clothing Inventory
                    </span>
                    <h1 class="hero-title mb-2">Clothing Stock Overview</h1>
                    <p class="hero-subtitle mb-4">
                        Tracking <strong><?= number_format($stats['total_products']) ?></strong> clothing item<?= $stats['total_products'] === 1 ? '' : 's' ?>
                        and <strong><?= number_format($stats['total_quantity']) ?></strong> available units
                        valued at <strong>$<?= number_format($stats['total_stock_value'], 2) ?></strong>
                        across <strong><?= number_format($stats['total_categories']) ?></strong> categories.
                    </p>
                    <div class="d-flex flex-wrap gap-2">
                        <a href="add_product.php" class="btn btn-hero-crimson d-inline-flex align-items-center gap-2">
                            <i class="bi bi-plus-circle" aria-hidden="true"></i>
                            <span>Add New Product</span>
                        </a>
                        <a href="products.php" class="btn btn-hero-outline d-inline-flex align-items-center gap-2">
                            <span>View All Products</span>
                            <i class="bi bi-arrow-right" aria-hidden="true"></i>
                        </a>
                    </div>
                </div>

                <div class="col-12 col-lg-5">
                    <div class="hero-health-panel">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <span class="fw-bold small text-uppercase" style="letter-spacing: 0.06em;">Stock Health Pulse</span>
                            <span class="badge bg-light text-dark stat-value">
                                Threshold &le; <?= number_format($low_stock_threshold) ?>
                            </span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center py-2 border-bottom border-white border-opacity-25">
                            <span class="small"><i class="bi bi-check-circle-fill text-success me-2" aria-hidden="true"></i>Healthy Stock</span>
                            <strong class="stat-value"><?= number_format($healthy_count) ?></strong>
                        </div>
                        <div class="d-flex justify-content-between align-items-center py-2 border-bottom border-white border-opacity-25">
                            <span class="small"><i class="bi bi-exclamation-triangle-fill text-warning me-2" aria-hidden="true"></i>Low Stock</span>
                            <strong class="stat-value"><?= number_format($stats['low_stock_count']) ?></strong>
                        </div>
                        <div class="d-flex justify-content-between align-items-center pt-2">
                            <span class="small"><i class="bi bi-x-circle-fill me-2" style="color: #fecaca;" aria-hidden="true"></i>Out of Stock</span>
                            <strong class="stat-value"><?= number_format($stats['out_of_stock_count']) ?></strong>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <?php if ($total_alerts > 0): ?>
            <!-- Live Low-Stock Warning Banner -->
            <div class="alert alert-warning border-warning-subtle shadow-sm mb-4" role="alert">
                <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2">
                    <div>
                        <div class="fw-bold mb-1">
                            <i class="bi bi-exclamation-triangle-fill me-1" aria-hidden="true"></i>
                            Stock Attention Needed (Minimum Level: &le; <?= number_format($low_stock_threshold) ?>)
                        </div>
                        <div class="small">
                            <strong><?= number_format($stats['out_of_stock_count']) ?></strong> out of stock and
                            <strong><?= number_format($stats['low_stock_count']) ?></strong> running low:
                            <?php
                                $preview_labels = [];
                                foreach ($low_stock_warnings as $w) {
                                    $preview_labels[] = sprintf('%s (%d left)', $w['product_name'], (int) $w['quantity']);
                                }
                                echo htmlspecialchars(implode(', ', $preview_labels), ENT_QUOTES, 'UTF-8');
                                if ($total_alerts > count($low_stock_warnings)) {
                                    echo ' and more';
                                }
                            ?>.
                        </div>
                    </div>
                    <a href="low_stock.php" class="btn btn-warning btn-sm fw-semibold text-nowrap">
                        View Low Stock Alerts
                    </a>
                </div>
            </div>
        <?php endif; ?>

        <!-- 3 Spotlight Quick-Action Cards (Retail Design Language) -->
        <section class="row g-3 mb-4" aria-label="Quick stock actions">
            <div class="col-12 col-md-4">
                <a href="add_stock.php" class="spotlight-card spotlight-card--dark">
                    <div>
                        <span class="spotlight-tag">Stock In</span>
                        <h2 class="h6 fw-bold mb-1">Add Incoming Stock</h2>
                        <p class="small mb-0 opacity-75 stat-value">
                            <?= number_format($stats['tx_in_count']) ?> addition<?= $stats['tx_in_count'] === 1 ? '' : 's' ?> recorded
                        </p>
                    </div>
                    <span class="spotlight-icon-circle" aria-hidden="true">
                        <i class="bi bi-box-arrow-in-down"></i>
                    </span>
                </a>
            </div>

            <div class="col-12 col-md-4">
                <a href="low_stock.php" class="spotlight-card spotlight-card--amber">
                    <div>
                        <span class="spotlight-tag">Restock Watch</span>
                        <h2 class="h6 fw-bold mb-1">Low Stock Alerts</h2>
                        <p class="small mb-0 stat-value">
                            <?= number_format($total_alerts) ?> item<?= $total_alerts === 1 ? '' : 's' ?> at &le; <?= number_format($low_stock_threshold) ?> units
                        </p>
                    </div>
                    <span class="spotlight-icon-circle" aria-hidden="true">
                        <i class="bi bi-exclamation-triangle-fill"></i>
                    </span>
                </a>
            </div>

            <div class="col-12 col-md-4">
                <a href="reduce_stock.php" class="spotlight-card spotlight-card--peach">
                    <div>
                        <span class="spotlight-tag">Stock Out</span>
                        <h2 class="h6 fw-bold mb-1">Reduce Stock</h2>
                        <p class="small mb-0 stat-value">
                            <?= number_format($stats['tx_out_count']) ?> reduction<?= $stats['tx_out_count'] === 1 ? '' : 's' ?> recorded
                        </p>
                    </div>
                    <span class="spotlight-icon-circle" aria-hidden="true">
                        <i class="bi bi-box-arrow-up"></i>
                    </span>
                </a>
            </div>
        </section>

        <!-- Clickable Category Tiles Row -->
        <?php if (count($category_tiles) > 0): ?>
            <section class="mb-4" aria-label="Browse by category">
                <div class="section-header-row">
                    <h2 class="section-title">Shop Categories</h2>
                    <a href="categories.php" class="section-view-all">
                        Manage all <i class="bi bi-chevron-right" aria-hidden="true"></i>
                    </a>
                </div>
                <div class="row g-3">
                    <?php foreach ($category_tiles as $tile): ?>
                        <div class="col-6 col-sm-4 col-md-2">
                            <a
                                href="products.php?category=<?= urlencode((string) $tile['name']) ?>"
                                class="category-tile"
                            >
                                <span class="category-tile-icon" aria-hidden="true">
                                    <i class="bi <?= getCategoryIcon((string) $tile['name']) ?>"></i>
                                </span>
                                <span class="category-tile-name">
                                    <?= htmlspecialchars($tile['name'], ENT_QUOTES, 'UTF-8') ?>
                                </span>
                                <span class="category-tile-count stat-value">
                                    <?= number_format((int) $tile['product_count']) ?> item<?= (int) $tile['product_count'] === 1 ? '' : 's' ?>
                                </span>
                            </a>
                        </div>
                    <?php endforeach; ?>
                </div>
            </section>
        <?php endif; ?>

        <!-- Core 4 KPI Summary Cards -->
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
                            <p class="text-muted small fw-semibold mb-1">Low Stock (&le; <?= number_format($low_stock_threshold) ?>)</p>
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

        <!-- Bottom Dual Section: Recent Items Table + Frosted Ice-Blue Workflow Guide -->
        <section class="row g-4" aria-label="Inventory details">
            <!-- Recently Added Products Table -->
            <div class="col-12 col-xl-8">
                <div class="card h-100">
                    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                        <h2 class="h6 fw-bold mb-0">Recently Added Clothing Items</h2>
                        <a href="products.php" class="section-view-all">
                            View all <i class="bi bi-chevron-right" aria-hidden="true"></i>
                        </a>
                    </div>
                    <div class="card-body p-0">
                        <?php if (count($recent_products) === 0): ?>
                            <div class="text-center py-5 px-3">
                                <i class="bi bi-inbox fs-1 text-secondary d-block mb-2" aria-hidden="true"></i>
                                <h3 class="h6 fw-semibold mb-1">No clothing products added yet</h3>
                                <p class="text-muted small mb-3">
                                    Start building your shop inventory by adding your first clothing item.
                                </p>
                                <a href="add_product.php" class="btn btn-primary btn-sm">
                                    <i class="bi bi-plus-circle me-1" aria-hidden="true"></i>Add Product
                                </a>
                            </div>
                        <?php else: ?>
                            <div class="table-responsive" tabindex="0" role="region" aria-labelledby="recent-items-caption">
                                <table class="table table-hover align-middle mb-0">
                                    <caption id="recent-items-caption" class="visually-hidden">
                                        Five most recently added clothing items
                                    </caption>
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
                                            <?php
                                                $p_qty = (int) $product['quantity'];
                                                $p_row_class = '';
                                                if ($p_qty <= 0) {
                                                    $p_row_class = 'table-danger';
                                                } elseif ($p_qty <= $low_stock_threshold) {
                                                    $p_row_class = 'table-warning';
                                                }
                                            ?>
                                            <tr<?= $p_row_class !== '' ? ' class="' . $p_row_class . '"' : '' ?>>
                                                <th scope="row" class="fw-semibold">
                                                    <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>
                                                </th>
                                                <td><?= htmlspecialchars($product['category'], ENT_QUOTES, 'UTF-8') ?></td>
                                                <td>
                                                    <span class="badge text-bg-light border">
                                                        <?= htmlspecialchars($product['size'], ENT_QUOTES, 'UTF-8') ?>
                                                    </span>
                                                    <span class="ms-1"><?= htmlspecialchars($product['color'], ENT_QUOTES, 'UTF-8') ?></span>
                                                </td>
                                                <td class="text-end stat-value">$<?= number_format((float) $product['selling_price'], 2) ?></td>
                                                <td class="text-end stat-value fw-semibold"><?= number_format($p_qty) ?></td>
                                            </tr>
                                        <?php endforeach; ?>
                                    </tbody>
                                </table>
                            </div>
                        <?php endif; ?>
                    </div>
                </div>
            </div>

            <!-- Frosted Ice-Blue Stock Workflow & Quick Links Panel -->
            <div class="col-12 col-xl-4">
                <div class="ice-panel p-4 h-100 d-flex flex-column justify-content-between gap-4">
                    <div>
                        <h2 class="h6 fw-bold mb-3">How Your Stock Workflow Runs</h2>

                        <ol class="list-unstyled d-grid gap-3 mb-0">
                            <li class="d-flex align-items-start gap-3">
                                <span class="step-badge-circle" aria-hidden="true">1</span>
                                <div class="small">
                                    <strong class="d-block text-dark">Organize Catalog &amp; Categories</strong>
                                    <span class="text-secondary">Add garments with size, color, cost, and retail pricing.</span>
                                </div>
                            </li>
                            <li class="d-flex align-items-start gap-3">
                                <span class="step-badge-circle" aria-hidden="true">2</span>
                                <div class="small">
                                    <strong class="d-block text-dark">Track Stock In &amp; Out Safely</strong>
                                    <span class="text-secondary">Every restock and sale updates quantities atomically without negative stock.</span>
                                </div>
                            </li>
                            <li class="d-flex align-items-start gap-3">
                                <span class="step-badge-circle" aria-hidden="true">3</span>
                                <div class="small">
                                    <strong class="d-block text-dark">Act on Low-Stock Alerts</strong>
                                    <span class="text-secondary">Adjust your threshold (&le; <?= number_format($low_stock_threshold) ?>) and audit movements in Inventory History.</span>
                                </div>
                            </li>
                        </ol>
                    </div>

                    <div class="d-grid gap-2">
                        <a href="stock_history.php" class="btn btn-primary btn-sm">
                            <i class="bi bi-clock-history me-1" aria-hidden="true"></i>
                            Open Inventory History
                        </a>
                        <a href="low_stock.php" class="btn btn-outline-primary btn-sm bg-white">
                            <i class="bi bi-sliders me-1" aria-hidden="true"></i>
                            Configure Alert Threshold
                        </a>
                    </div>
                </div>
            </div>
        </section>
    </div>
</main>

<?php include __DIR__ . '/includes/footer.php'; ?>
