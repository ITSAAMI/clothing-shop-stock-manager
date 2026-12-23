<?php
/**
 * Dashboard Page (Phase 3 Retail Design Language)
 * Live overview of clothing inventory, spotlight stock actions,
 * clickable category browse tiles, KPI metrics, and recent items.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';
require_once __DIR__ . '/includes/upload_helper.php';

$page_title  = 'Dashboard — Syed & Sons Clothing Manager';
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

        // 3. Fetch top 6 categories with product counts and a real studio preview photo
        $cat_stmt = $conn->prepare("
            SELECT
                c.name,
                COUNT(p.id) AS product_count,
                MAX(CASE WHEN p.image_path IS NOT NULL AND p.image_path <> '' THEN p.image_path ELSE NULL END) AS sample_image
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

        // 4. Fetch the 4 most recently added products (with thumbnails & discounts) for visual showcase
        $recent_sql = "
            SELECT id, product_name, category, size, color, purchase_price, selling_price, discount_percent, quantity, image_path, created_at
            FROM products
            ORDER BY created_at DESC, id DESC
            LIMIT 4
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
                <strong>Store Notice:</strong>
                <?= htmlspecialchars($query_error, ENT_QUOTES, 'UTF-8') ?>
            </div>
        <?php endif; ?>

        <!-- Signature Retail Hero Inventory Banner -->
        <section class="hero-banner p-4 p-lg-5 mb-4" aria-label="Store inventory hero">
            <div class="row align-items-center g-4">
                <div class="col-12 col-lg-7">
                    <span class="hero-eyebrow mb-3">
                        <span class="store-status-dot" aria-hidden="true"></span>
                        Live Clothing Inventory
                    </span>
                    <h1 class="hero-title mb-2">Clothing Stock Overview</h1>
                    <p class="hero-subtitle mb-4">
                        Tracking <strong><?= number_format($stats['total_products']) ?></strong> clothing item<?= $stats['total_products'] === 1 ? '' : 's' ?>
                        and <strong><?= number_format($stats['total_quantity']) ?></strong> available units
                        valued at <strong><?= htmlspecialchars(formatPKR($stats['total_stock_value']), ENT_QUOTES, 'UTF-8') ?></strong>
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
                        <?php $tile_img = productImageExists($tile['sample_image'] ?? null); ?>
                        <div class="col-6 col-sm-4 col-md-2">
                            <a
                                href="products.php?category=<?= urlencode((string) $tile['name']) ?>"
                                class="category-tile"
                            >
                                <?php if ($tile_img): ?>
                                    <span class="category-tile-photo">
                                        <img
                                            src="<?= htmlspecialchars((string) $tile['sample_image'], ENT_QUOTES, 'UTF-8') ?>"
                                            alt="<?= htmlspecialchars($tile['name'], ENT_QUOTES, 'UTF-8') ?>"
                                            loading="lazy"
                                        >
                                    </span>
                                <?php else: ?>
                                    <span class="category-tile-icon" aria-hidden="true">
                                        <i class="bi bi-tag"></i>
                                    </span>
                                <?php endif; ?>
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
                            <p class="text-muted small fw-semibold mb-1">Total Stock Value (PKR)</p>
                            <p class="h4 fw-bold stat-value mb-0"><?= htmlspecialchars(formatPKR($stats['total_stock_value']), ENT_QUOTES, 'UTF-8') ?></p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Bottom Dual Section: Latest Visual Product Cards + Frosted Ice-Blue Workflow Guide -->
        <section class="row g-4" aria-label="Inventory details">
            <!-- Latest Clothing Stock Visual Cards (Matching Retail Design Language) -->
            <div class="col-12 col-xl-8">
                <div class="card h-100">
                    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                        <h2 class="h6 fw-bold mb-0">Latest Clothing Products</h2>
                        <a href="products.php?view=cards" class="section-view-all">
                            View all <i class="bi bi-chevron-right" aria-hidden="true"></i>
                        </a>
                    </div>
                    <div class="card-body">
                        <?php if (count($recent_products) === 0): ?>
                            <div class="text-center py-5 px-3">
                                <i class="bi bi-inbox fs-1 text-secondary d-block mb-2" aria-hidden="true"></i>
                                <h3 class="h6 fw-semibold mb-1">No clothing products added yet</h3>
                                <p class="text-muted small mb-3">
                                    Start building your shop inventory by adding your first clothing item with a photo.
                                </p>
                                <a href="add_product.php" class="btn btn-primary btn-sm">
                                    <i class="bi bi-plus-circle me-1" aria-hidden="true"></i>Add Product
                                </a>
                            </div>
                        <?php else: ?>
                            <div class="row g-3">
                                <?php foreach ($recent_products as $product): ?>
                                    <?php
                                        $p_qty   = (int) $product['quantity'];
                                        $has_img = productImageExists($product['image_path'] ?? null);
                                        if ($p_qty <= 0) {
                                            $badge_cls = 'text-bg-danger';
                                            $badge_txt = 'Out of Stock';
                                        } elseif ($p_qty <= $low_stock_threshold) {
                                            $badge_cls = 'text-bg-warning';
                                            $badge_txt = 'Low Stock';
                                        } else {
                                            $badge_cls = 'text-bg-success';
                                            $badge_txt = 'In Stock';
                                        }
                                    ?>
                                    <div class="col-12 col-sm-6">
                                        <article class="product-grid-card">
                                            <div class="product-card-media">
                                                <?php if ($has_img): ?>
                                                    <img
                                                        src="<?= htmlspecialchars((string) $product['image_path'], ENT_QUOTES, 'UTF-8') ?>"
                                                        alt="<?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                        loading="lazy"
                                                    >
                                                <?php else: ?>
                                                    <div class="product-card-media-placeholder" aria-hidden="true">
                                                        <i class="bi bi-image"></i>
                                                        <span>No photo uploaded</span>
                                                    </div>
                                                <?php endif; ?>
                                                <span class="badge <?= $badge_cls ?> product-card-status-badge">
                                                    <?= htmlspecialchars($badge_txt, ENT_QUOTES, 'UTF-8') ?>
                                                </span>
                                                <span class="product-card-size-badge">
                                                    <?= htmlspecialchars($product['size'], ENT_QUOTES, 'UTF-8') ?>
                                                </span>
                                            </div>
                                            <div class="p-3 d-flex flex-column flex-grow-1">
                                                <span class="small text-primary fw-semibold mb-1">
                                                    <?= htmlspecialchars($product['category'], ENT_QUOTES, 'UTF-8') ?>
                                                </span>
                                                <h3 class="h6 fw-bold mb-1">
                                                    <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>
                                                </h3>
                                                <p class="small text-muted mb-2">
                                                    <?= htmlspecialchars($product['color'], ENT_QUOTES, 'UTF-8') ?>
                                                    &middot; <strong class="text-dark stat-value"><?= number_format($p_qty) ?></strong> units
                                                </p>
                                                <div class="mt-auto pt-2 border-top">
                                                    <?php
                                                        $disc_pct = (int) ($product['discount_percent'] ?? 0);
                                                        $orig_p   = (float) $product['selling_price'];
                                                        $net_p    = getDiscountedPrice($orig_p, $disc_pct);
                                                    ?>
                                                    <div class="d-flex align-items-center justify-content-between gap-2 mb-2">
                                                        <div class="d-flex align-items-baseline flex-wrap gap-1">
                                                            <span class="product-card-price<?= $disc_pct > 0 ? ' text-danger' : '' ?>">
                                                                <?= htmlspecialchars(formatPKR($net_p), ENT_QUOTES, 'UTF-8') ?>
                                                            </span>
                                                            <?php if ($disc_pct > 0): ?>
                                                                <del class="small text-muted stat-value"><?= htmlspecialchars(formatPKR($orig_p), ENT_QUOTES, 'UTF-8') ?></del>
                                                            <?php endif; ?>
                                                        </div>
                                                        <?php if ($disc_pct > 0): ?>
                                                            <span class="badge bg-danger text-nowrap"><?= $disc_pct ?>% OFF</span>
                                                        <?php endif; ?>
                                                    </div>
                                                    <div class="d-flex gap-2">
                                                        <a
                                                            href="add_stock.php?product_id=<?= (int) $product['id'] ?>"
                                                            class="btn btn-sm btn-outline-success flex-fill d-inline-flex align-items-center justify-content-center gap-1 text-nowrap"
                                                            aria-label="Add stock for <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                        >
                                                            <i class="bi bi-plus-lg" aria-hidden="true"></i>
                                                            <span>Stock</span>
                                                        </a>
                                                        <a
                                                            href="edit_product.php?id=<?= (int) $product['id'] ?>"
                                                            class="btn btn-sm btn-outline-primary flex-fill d-inline-flex align-items-center justify-content-center gap-1 text-nowrap"
                                                            aria-label="Edit <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                        >
                                                            <i class="bi bi-pencil-square" aria-hidden="true"></i>
                                                            <span>Edit</span>
                                                        </a>
                                                    </div>
                                                </div>
                                            </div>
                                        </article>
                                    </div>
                                <?php endforeach; ?>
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
                                    <span class="text-secondary">Every restock and customer sale updates inventory instantly and prevents overselling.</span>
                                </div>
                            </li>
                            <li class="d-flex align-items-start gap-3">
                                <span class="step-badge-circle" aria-hidden="true">3</span>
                                <div class="small">
                                    <strong class="d-block text-dark">Act on Low-Stock Alerts</strong>
                                    <span class="text-secondary">Get alerted when items run low (&le; <?= number_format($low_stock_threshold) ?>) and review all movements in Inventory History.</span>
                                </div>
                            </li>
                        </ol>
                    </div>

                    <div class="d-grid gap-2">
                        <a href="store.php" class="btn btn-primary btn-sm">
                            <i class="bi bi-shop me-1" aria-hidden="true"></i>
                            View Public Storefront
                        </a>
                        <a href="stock_history.php" class="btn btn-outline-primary btn-sm bg-white">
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
