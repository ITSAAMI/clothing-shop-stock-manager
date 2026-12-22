<?php
/**
 * Public Customer Storefront Page — StyleStock Clothing Shop
 * Clean, customer-facing retail storefront displaying live clothing products,
 * studio photos, categories, sizes, selling prices, and real-time store availability.
 * Never exposes internal purchase costs, profit margins, or shopkeeper tools.
 */

require_once __DIR__ . '/config/db.php';
require_once __DIR__ . '/includes/upload_helper.php';

$low_stock_threshold = getLowStockThreshold($conn);

// Read and sanitize customer filter parameters
$search       = trim((string) ($_GET['search'] ?? ''));
$category     = trim((string) ($_GET['category'] ?? ''));
$size         = trim((string) ($_GET['size'] ?? ''));
$sort         = strtolower(trim((string) ($_GET['sort'] ?? 'newest')));
$availability = strtolower(trim((string) ($_GET['availability'] ?? 'all')));
$max_price    = trim((string) ($_GET['max_price'] ?? ''));

if (!in_array($sort, ['newest', 'price_asc', 'price_desc', 'name_asc'], true)) {
    $sort = 'newest';
}
if (!in_array($availability, ['all', 'in_stock', 'low'], true)) {
    $availability = 'all';
}
$max_price_val = ($max_price !== '' && is_numeric($max_price) && (float) $max_price > 0)
    ? round((float) $max_price, 2)
    : null;

$has_filters = ($search !== '' || $category !== '' || $size !== '' || $availability !== 'all' || $max_price_val !== null || $sort !== 'newest');

/**
 * Picks a fitting Bootstrap Icon for each clothing category tile.
 */
function getStoreCategoryIcon(string $category_name): string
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

$store_error      = '';
$products         = [];
$categories_list  = [];
$sizes_list       = [];
$featured_product = null;
$store_counts     = [
    'total_items'    => 0,
    'in_stock_items' => 0,
    'total_cats'     => 0,
];

if ($conn instanceof mysqli) {
    try {
        // 1. Live storefront summary counts (no internal costs or admin numbers)
        $cnt_stmt = $conn->prepare("
            SELECT
                COUNT(*) AS total_items,
                COALESCE(SUM(CASE WHEN quantity > 0 THEN 1 ELSE 0 END), 0) AS in_stock_items,
                COUNT(DISTINCT category) AS total_cats
            FROM products
        ");
        $cnt_stmt->execute();
        $cnt_row = $cnt_stmt->get_result()->fetch_assoc();
        $cnt_stmt->close();
        if ($cnt_row) {
            $store_counts['total_items']    = (int) $cnt_row['total_items'];
            $store_counts['in_stock_items'] = (int) $cnt_row['in_stock_items'];
            $store_counts['total_cats']     = (int) $cnt_row['total_cats'];
        }

        // 2. Categories with live product counts (for navigation strip & browse tiles)
        $cat_stmt = $conn->prepare("
            SELECT c.name, COUNT(p.id) AS product_count
            FROM product_categories c
            INNER JOIN products p ON p.category = c.name
            GROUP BY c.id, c.name
            ORDER BY product_count DESC, c.name ASC
        ");
        $cat_stmt->execute();
        $categories_list = $cat_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $cat_stmt->close();

        // 3. Distinct available sizes for the size filter dropdown
        $size_stmt = $conn->prepare('SELECT DISTINCT size FROM products ORDER BY size ASC');
        $size_stmt->execute();
        $size_rows = $size_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $size_stmt->close();
        foreach ($size_rows as $sr) {
            $sizes_list[] = (string) $sr['size'];
        }

        // 4. Featured hero spotlight item (prefer newest in-stock item with a photo)
        $feat_stmt = $conn->prepare("
            SELECT id, product_name, category, size, color, selling_price, quantity, image_path
            FROM products
            WHERE quantity > 0
            ORDER BY (image_path IS NOT NULL AND image_path <> '') DESC, created_at DESC, id DESC
            LIMIT 1
        ");
        $feat_stmt->execute();
        $featured_product = $feat_stmt->get_result()->fetch_assoc();
        $feat_stmt->close();

        // 5. Filtered public clothing catalog query (strictly public columns only)
        $conditions  = [];
        $bind_types  = '';
        $bind_params = [];

        if ($search !== '') {
            $like = '%' . $search . '%';
            $conditions[]  = '(product_name LIKE ? OR category LIKE ? OR color LIKE ? OR size LIKE ?)';
            $bind_types   .= 'ssss';
            $bind_params[] = $like;
            $bind_params[] = $like;
            $bind_params[] = $like;
            $bind_params[] = $like;
        }

        if ($category !== '') {
            $conditions[]  = 'category = ?';
            $bind_types   .= 's';
            $bind_params[] = $category;
        }

        if ($size !== '') {
            $conditions[]  = 'size = ?';
            $bind_types   .= 's';
            $bind_params[] = $size;
        }

        if ($availability === 'in_stock') {
            $conditions[] = 'quantity > 0';
        } elseif ($availability === 'low') {
            $conditions[]  = 'quantity > 0 AND quantity <= ?';
            $bind_types   .= 'i';
            $bind_params[] = $low_stock_threshold;
        }

        if ($max_price_val !== null) {
            $conditions[]  = 'selling_price <= ?';
            $bind_types   .= 'd';
            $bind_params[] = $max_price_val;
        }

        $where_sql = count($conditions) > 0 ? 'WHERE ' . implode(' AND ', $conditions) : '';

        $order_sql = match ($sort) {
            'price_asc'  => 'ORDER BY selling_price ASC, product_name ASC',
            'price_desc' => 'ORDER BY selling_price DESC, product_name ASC',
            'name_asc'   => 'ORDER BY product_name ASC',
            default      => 'ORDER BY (image_path IS NOT NULL AND image_path <> \'\') DESC, created_at DESC, id DESC',
        };

        $catalog_sql = "
            SELECT id, product_name, category, size, color, selling_price, quantity, image_path, created_at
            FROM products
            {$where_sql}
            {$order_sql}
        ";

        $stmt = $conn->prepare($catalog_sql);
        if ($bind_types !== '') {
            $stmt->bind_param($bind_types, ...$bind_params);
        }
        $stmt->execute();
        $products = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $stmt->close();
    } catch (mysqli_sql_exception $e) {
        $store_error = 'Our catalog is temporarily refreshing. Please try again in a moment.';
    }
} else {
    $store_error = 'Our store catalog is temporarily unavailable. Please check back shortly.';
}

/**
 * Returns customer-friendly availability label and badge class.
 */
function getCustomerStockBadge(int $qty, int $threshold): array
{
    if ($qty <= 0) {
        return ['label' => 'Out of Stock', 'class' => 'text-bg-danger'];
    }
    if ($qty <= $threshold) {
        return ['label' => 'Only ' . $qty . ' Left', 'class' => 'text-bg-warning'];
    }
    return ['label' => 'In Stock', 'class' => 'text-bg-success'];
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StyleStock — Modern Clothing Storefront</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link
        href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap"
        rel="stylesheet"
    >
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
        crossorigin="anonymous"
    >
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
        rel="stylesheet"
    >
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="d-flex flex-column min-vh-100">
    <a class="visually-hidden-focusable position-absolute top-0 start-0 m-2 btn btn-primary z-3" href="#store-main">
        Skip to catalog
    </a>

    <!-- Top Customer Utility Strip -->
    <div class="top-utility-bar py-1 px-3">
        <div class="container d-flex flex-wrap justify-content-between align-items-center gap-2">
            <div class="d-flex align-items-center gap-3">
                <span>
                    <i class="bi bi-geo-alt me-1 text-primary" aria-hidden="true"></i>
                    Free In-Store Pickup &middot; Open Daily 10 AM &ndash; 9 PM
                </span>
            </div>
            <div class="d-flex align-items-center gap-3">
                <span class="d-none d-md-inline">
                    <i class="bi bi-telephone me-1" aria-hidden="true"></i>
                    Hotline: <strong>(555) 019-2840</strong>
                </span>
                <a href="index.php" class="top-utility-link">
                    <i class="bi bi-speedometer2 me-1" aria-hidden="true"></i>Shopkeeper Panel
                </a>
            </div>
        </div>
    </div>

    <!-- Main Crisp White Store Header -->
    <header class="sticky-top app-header py-2 px-3">
        <div class="container">
            <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
                <!-- Brand Wordmark -->
                <a class="brand-wordmark" href="store.php">
                    <span class="brand-icon-box" aria-hidden="true">
                        <i class="bi bi-bag-check-fill"></i>
                    </span>
                    <span>
                        <span class="brand-title-main">
                            Style<span class="brand-title-accent">Stock</span>
                        </span>
                        <span class="brand-tagline">Everyday Fashion &amp; Apparel</span>
                    </span>
                </a>

                <!-- Center Customer Search Bar -->
                <div class="header-search-form flex-grow-1 order-3 order-md-2">
                    <search>
                        <form method="GET" action="store.php#catalog" class="header-search-group" aria-label="Search store products">
                            <label for="store-search-input" class="visually-hidden">Search clothing catalog</label>
                            <span class="header-search-icon" aria-hidden="true">
                                <i class="bi bi-search"></i>
                            </span>
                            <input
                                type="search"
                                id="store-search-input"
                                name="search"
                                class="form-control header-search-input"
                                placeholder="What are you looking for? (e.g., Hoodie, Jeans, Navy)"
                                value="<?= htmlspecialchars($search, ENT_QUOTES, 'UTF-8') ?>"
                                autocorrect="off"
                                spellcheck="false"
                                enterkeyhint="search"
                            >
                            <button type="submit" class="header-search-btn">Search</button>
                        </form>
                    </search>
                </div>

                <!-- Right: Store Hotline & Live Availability Pill -->
                <div class="d-flex align-items-center gap-3 order-2 order-md-3">
                    <div class="d-none d-lg-flex align-items-center gap-2">
                        <span class="store-hotline-icon" aria-hidden="true">
                            <i class="bi bi-headset"></i>
                        </span>
                        <div class="lh-sm">
                            <div class="small fw-bold text-dark">Hotline: (555) 019-2840</div>
                            <div class="text-muted" style="font-size: 0.72rem;">Reserve &amp; pickup in store</div>
                        </div>
                    </div>

                    <a href="#catalog" class="btn btn-primary d-inline-flex align-items-center gap-2" style="min-height: 44px;">
                        <i class="bi bi-bag-heart" aria-hidden="true"></i>
                        <span>Shop (<?= number_format($store_counts['in_stock_items']) ?>)</span>
                    </a>
                </div>
            </div>
        </div>
    </header>

    <!-- Secondary Category Navigation Bar -->
    <nav class="store-subnav" aria-label="Shop categories">
        <div class="container d-flex align-items-center justify-content-between gap-3">
            <ul class="nav store-subnav-list flex-nowrap overflow-auto py-1">
                <li class="nav-item">
                    <a
                        href="store.php"
                        class="nav-link store-subnav-link<?= ($category === '' && !$has_filters) ? ' active' : '' ?>"
                        <?= ($category === '' && !$has_filters) ? 'aria-current="page"' : '' ?>
                    >
                        All Styles
                    </a>
                </li>
                <?php foreach (array_slice($categories_list, 0, 7) as $nav_cat): ?>
                    <?php $is_active_cat = ($category === $nav_cat['name']); ?>
                    <li class="nav-item">
                        <a
                            href="store.php?category=<?= urlencode((string) $nav_cat['name']) ?>#catalog"
                            class="nav-link store-subnav-link<?= $is_active_cat ? ' active' : '' ?>"
                            <?= $is_active_cat ? 'aria-current="page"' : '' ?>
                        >
                            <?= htmlspecialchars($nav_cat['name'], ENT_QUOTES, 'UTF-8') ?>
                        </a>
                    </li>
                <?php endforeach; ?>
            </ul>

            <a href="store.php?availability=low#catalog" class="store-promo-badge d-none d-md-inline-flex align-items-center gap-1 text-nowrap">
                <i class="bi bi-fire" aria-hidden="true"></i>
                <span>Limited Stock Picks</span>
            </a>
        </div>
    </nav>

    <main id="store-main" class="flex-grow-1 py-4">
        <div class="container">
            <?php if ($store_error !== ''): ?>
                <div class="alert alert-warning mb-4" role="alert">
                    <i class="bi bi-info-circle-fill me-2" aria-hidden="true"></i>
                    <?= htmlspecialchars($store_error, ENT_QUOTES, 'UTF-8') ?>
                </div>
            <?php endif; ?>

            <!-- Royal Cobalt + Crimson Hero Banner (Reference Design Language) -->
            <section class="hero-banner p-4 p-lg-5 mb-4" aria-label="Featured seasonal collection">
                <div class="row align-items-center g-4">
                    <div class="col-12 col-lg-7">
                        <span class="hero-eyebrow mb-3">
                            <i class="bi bi-stars" aria-hidden="true"></i>
                            New Season Apparel
                        </span>
                        <h1 class="hero-title mb-2">Fresh Styles, Live In Store</h1>
                        <p class="hero-subtitle mb-4">
                            Discover <strong><?= number_format($store_counts['in_stock_items']) ?></strong> ready-to-wear
                            clothing pieces across <strong><?= number_format($store_counts['total_cats']) ?></strong> categories
                            with real-time store stock availability.
                        </p>
                        <div class="d-flex flex-wrap gap-2">
                            <a href="#catalog" class="btn btn-hero-crimson d-inline-flex align-items-center gap-2">
                                <span>Shop Collection</span>
                                <i class="bi bi-arrow-down" aria-hidden="true"></i>
                            </a>
                            <a href="#categories" class="btn btn-hero-outline d-inline-flex align-items-center gap-2">
                                <span>Browse Categories</span>
                            </a>
                        </div>
                    </div>

                    <?php if ($featured_product): ?>
                        <?php
                            $feat_img   = productImageExists($featured_product['image_path'] ?? null);
                            $feat_qty   = (int) $featured_product['quantity'];
                            $feat_badge = getCustomerStockBadge($feat_qty, $low_stock_threshold);
                        ?>
                        <div class="col-12 col-lg-5">
                            <div class="hero-featured-card">
                                <div class="d-flex align-items-center gap-3">
                                    <div class="hero-featured-thumb">
                                        <?php if ($feat_img): ?>
                                            <img
                                                src="<?= htmlspecialchars((string) $featured_product['image_path'], ENT_QUOTES, 'UTF-8') ?>"
                                                alt="<?= htmlspecialchars($featured_product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                            >
                                        <?php else: ?>
                                            <i class="bi bi-bag-heart fs-2 text-primary" aria-hidden="true"></i>
                                        <?php endif; ?>
                                    </div>
                                    <div class="min-w-0 flex-grow-1">
                                        <span class="badge text-bg-light text-primary border mb-1">Featured Arrival</span>
                                        <h2 class="h6 fw-bold text-dark mb-1 text-truncate">
                                            <?= htmlspecialchars($featured_product['product_name'], ENT_QUOTES, 'UTF-8') ?>
                                        </h2>
                                        <p class="small text-muted mb-2">
                                            <?= htmlspecialchars($featured_product['category'] . ' · Size ' . $featured_product['size'] . ' · ' . $featured_product['color'], ENT_QUOTES, 'UTF-8') ?>
                                        </p>
                                        <div class="d-flex align-items-center justify-content-between gap-2">
                                            <span class="fs-5 fw-bold text-primary stat-value">
                                                $<?= number_format((float) $featured_product['selling_price'], 2) ?>
                                            </span>
                                            <button
                                                type="button"
                                                class="btn btn-sm btn-dark"
                                                data-bs-toggle="modal"
                                                data-bs-target="#quickViewModal"
                                                data-name="<?= htmlspecialchars($featured_product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                data-category="<?= htmlspecialchars($featured_product['category'], ENT_QUOTES, 'UTF-8') ?>"
                                                data-size="<?= htmlspecialchars($featured_product['size'], ENT_QUOTES, 'UTF-8') ?>"
                                                data-color="<?= htmlspecialchars($featured_product['color'], ENT_QUOTES, 'UTF-8') ?>"
                                                data-price="$<?= number_format((float) $featured_product['selling_price'], 2) ?>"
                                                data-stock="<?= $feat_qty ?>"
                                                data-status-label="<?= htmlspecialchars($feat_badge['label'], ENT_QUOTES, 'UTF-8') ?>"
                                                data-status-class="<?= htmlspecialchars($feat_badge['class'], ENT_QUOTES, 'UTF-8') ?>"
                                                data-image="<?= $feat_img ? htmlspecialchars((string) $featured_product['image_path'], ENT_QUOTES, 'UTF-8') : '' ?>"
                                            >
                                                Quick View
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    <?php endif; ?>
                </div>
            </section>

            <!-- 3-Column Spotlight Promo Row (Dark Obsidian, Amber, Peach) -->
            <section class="row g-3 mb-5" aria-label="Curated collections">
                <div class="col-12 col-md-4">
                    <a href="store.php?sort=newest&amp;availability=in_stock#catalog" class="spotlight-card spotlight-card--dark">
                        <div>
                            <span class="spotlight-tag">New Arrivals</span>
                            <h2 class="h6 fw-bold mb-1">Latest Clothing Drops</h2>
                            <p class="small mb-0 opacity-75">Explore the newest additions in stock today</p>
                        </div>
                        <span class="spotlight-icon-circle" aria-hidden="true">
                            <i class="bi bi-stars"></i>
                        </span>
                    </a>
                </div>

                <div class="col-12 col-md-4">
                    <a href="store.php?max_price=50&amp;availability=in_stock#catalog" class="spotlight-card spotlight-card--amber">
                        <div>
                            <span class="spotlight-tag">Smart Value</span>
                            <h2 class="h6 fw-bold mb-1">Everyday Picks Under $50</h2>
                            <p class="small mb-0">Tees, shirts, and accessories at great prices</p>
                        </div>
                        <span class="spotlight-icon-circle" aria-hidden="true">
                            <i class="bi bi-tag-fill"></i>
                        </span>
                    </a>
                </div>

                <div class="col-12 col-md-4">
                    <a href="store.php?availability=low#catalog" class="spotlight-card spotlight-card--peach">
                        <div>
                            <span class="spotlight-tag">Going Fast</span>
                            <h2 class="h6 fw-bold mb-1">Last Few Pieces Left</h2>
                            <p class="small mb-0">Grab limited-stock garments before they sell out</p>
                        </div>
                        <span class="spotlight-icon-circle" aria-hidden="true">
                            <i class="bi bi-fire"></i>
                        </span>
                    </a>
                </div>
            </section>

            <!-- Browse by Category Tiles -->
            <?php if (count($categories_list) > 0): ?>
                <section id="categories" class="mb-5" aria-label="Shop by category">
                    <div class="section-header-row">
                        <h2 class="section-title">Shop by Category</h2>
                        <?php if ($category !== ''): ?>
                            <a href="store.php#catalog" class="section-view-all">
                                View all categories <i class="bi bi-chevron-right" aria-hidden="true"></i>
                            </a>
                        <?php endif; ?>
                    </div>
                    <div class="row g-3">
                        <?php foreach (array_slice($categories_list, 0, 6) as $tile): ?>
                            <?php $tile_active = ($category === $tile['name']); ?>
                            <div class="col-6 col-sm-4 col-md-2">
                                <a
                                    href="store.php?category=<?= urlencode((string) $tile['name']) ?>#catalog"
                                    class="category-tile<?= $tile_active ? ' border-primary bg-primary-subtle' : '' ?>"
                                >
                                    <span class="category-tile-icon" aria-hidden="true">
                                        <i class="bi <?= getStoreCategoryIcon((string) $tile['name']) ?>"></i>
                                    </span>
                                    <span class="category-tile-name">
                                        <?= htmlspecialchars($tile['name'], ENT_QUOTES, 'UTF-8') ?>
                                    </span>
                                    <span class="category-tile-count stat-value">
                                        <?= number_format((int) $tile['product_count']) ?> style<?= (int) $tile['product_count'] === 1 ? '' : 's' ?>
                                    </span>
                                </a>
                            </div>
                        <?php endforeach; ?>
                    </div>
                </section>
            <?php endif; ?>

            <!-- Live Filterable Clothing Catalog Grid -->
            <section id="catalog" class="mb-5" aria-label="Clothing catalog">
                <div class="section-header-row flex-wrap">
                    <div>
                        <h2 class="section-title">
                            <?php if ($category !== ''): ?>
                                <?= htmlspecialchars($category, ENT_QUOTES, 'UTF-8') ?> Collection
                            <?php elseif ($search !== ''): ?>
                                Results for &ldquo;<?= htmlspecialchars($search, ENT_QUOTES, 'UTF-8') ?>&rdquo;
                            <?php elseif ($max_price_val !== null): ?>
                                Picks Under $<?= number_format($max_price_val, 2) ?>
                            <?php elseif ($availability === 'low'): ?>
                                Limited Stock Picks
                            <?php else: ?>
                                All Clothing Styles
                            <?php endif; ?>
                        </h2>
                        <p class="small text-muted mb-0">
                            Showing <strong class="stat-value"><?= number_format(count($products)) ?></strong>
                            item<?= count($products) === 1 ? '' : 's' ?> available in our catalog
                        </p>
                    </div>
                    <?php if ($has_filters): ?>
                        <a href="store.php#catalog" class="btn btn-sm btn-outline-secondary">
                            <i class="bi bi-x-lg me-1" aria-hidden="true"></i>Clear Filters
                        </a>
                    <?php endif; ?>
                </div>

                <!-- Customer Filter Bar -->
                <div class="card mb-4">
                    <div class="card-body py-3">
                        <form method="GET" action="store.php#catalog" class="row g-2 align-items-end">
                            <?php if ($search !== ''): ?>
                                <input type="hidden" name="search" value="<?= htmlspecialchars($search, ENT_QUOTES, 'UTF-8') ?>">
                            <?php endif; ?>

                            <div class="col-6 col-md-3">
                                <label for="filter-category" class="form-label small fw-semibold mb-1">Category</label>
                                <select id="filter-category" name="category" class="form-select form-select-sm">
                                    <option value="">All Categories</option>
                                    <?php foreach ($categories_list as $c_opt): ?>
                                        <option
                                            value="<?= htmlspecialchars($c_opt['name'], ENT_QUOTES, 'UTF-8') ?>"
                                            <?= $category === $c_opt['name'] ? 'selected' : '' ?>
                                        >
                                            <?= htmlspecialchars($c_opt['name'], ENT_QUOTES, 'UTF-8') ?>
                                        </option>
                                    <?php endforeach; ?>
                                </select>
                            </div>

                            <div class="col-6 col-md-2">
                                <label for="filter-size" class="form-label small fw-semibold mb-1">Size</label>
                                <select id="filter-size" name="size" class="form-select form-select-sm">
                                    <option value="">Any Size</option>
                                    <?php foreach ($sizes_list as $sz_opt): ?>
                                        <option
                                            value="<?= htmlspecialchars($sz_opt, ENT_QUOTES, 'UTF-8') ?>"
                                            <?= $size === $sz_opt ? 'selected' : '' ?>
                                        >
                                            <?= htmlspecialchars($sz_opt, ENT_QUOTES, 'UTF-8') ?>
                                        </option>
                                    <?php endforeach; ?>
                                </select>
                            </div>

                            <div class="col-6 col-md-3">
                                <label for="filter-sort" class="form-label small fw-semibold mb-1">Sort By</label>
                                <select id="filter-sort" name="sort" class="form-select form-select-sm">
                                    <option value="newest" <?= $sort === 'newest' ? 'selected' : '' ?>>Newest Arrivals</option>
                                    <option value="price_asc" <?= $sort === 'price_asc' ? 'selected' : '' ?>>Price: Low to High</option>
                                    <option value="price_desc" <?= $sort === 'price_desc' ? 'selected' : '' ?>>Price: High to Low</option>
                                    <option value="name_asc" <?= $sort === 'name_asc' ? 'selected' : '' ?>>Name: A to Z</option>
                                </select>
                            </div>

                            <div class="col-6 col-md-2">
                                <label for="filter-availability" class="form-label small fw-semibold mb-1">Availability</label>
                                <select id="filter-availability" name="availability" class="form-select form-select-sm">
                                    <option value="all" <?= $availability === 'all' ? 'selected' : '' ?>>All Items</option>
                                    <option value="in_stock" <?= $availability === 'in_stock' ? 'selected' : '' ?>>In Stock Only</option>
                                    <option value="low" <?= $availability === 'low' ? 'selected' : '' ?>>Limited Stock</option>
                                </select>
                            </div>

                            <div class="col-12 col-md-2 d-grid">
                                <button type="submit" class="btn btn-primary btn-sm" style="min-height: 44px;">
                                    <i class="bi bi-funnel me-1" aria-hidden="true"></i>Apply
                                </button>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- Product Cards Grid -->
                <?php if (count($products) === 0): ?>
                    <div class="card">
                        <div class="card-body text-center py-5">
                            <i class="bi bi-bag-x fs-1 text-secondary d-block mb-2" aria-hidden="true"></i>
                            <h3 class="h6 fw-bold mb-1">No clothing styles matched your filters</h3>
                            <p class="text-muted small mb-3">
                                Try clearing one of your filters or searching a different keyword.
                            </p>
                            <a href="store.php#catalog" class="btn btn-primary btn-sm">Show All Styles</a>
                        </div>
                    </div>
                <?php else: ?>
                    <div class="row g-3 g-lg-4">
                        <?php foreach ($products as $item): ?>
                            <?php
                                $qty     = (int) $item['quantity'];
                                $badge   = getCustomerStockBadge($qty, $low_stock_threshold);
                                $has_img = productImageExists($item['image_path'] ?? null);
                            ?>
                            <div class="col-12 col-sm-6 col-lg-4 col-xl-3">
                                <article class="product-grid-card">
                                    <div class="product-card-media">
                                        <?php if ($has_img): ?>
                                            <img
                                                src="<?= htmlspecialchars((string) $item['image_path'], ENT_QUOTES, 'UTF-8') ?>"
                                                alt="<?= htmlspecialchars($item['product_name'] . ' in ' . $item['color'], ENT_QUOTES, 'UTF-8') ?>"
                                                loading="lazy"
                                            >
                                        <?php else: ?>
                                            <div class="product-card-media-placeholder" aria-hidden="true">
                                                <i class="bi bi-bag"></i>
                                                <span>Photo coming soon</span>
                                            </div>
                                        <?php endif; ?>

                                        <span class="badge <?= htmlspecialchars($badge['class'], ENT_QUOTES, 'UTF-8') ?> product-card-status-badge">
                                            <?= htmlspecialchars($badge['label'], ENT_QUOTES, 'UTF-8') ?>
                                        </span>
                                        <span class="product-card-size-badge">
                                            <?= htmlspecialchars($item['size'], ENT_QUOTES, 'UTF-8') ?>
                                        </span>
                                    </div>

                                    <div class="p-3 d-flex flex-column flex-grow-1">
                                        <span class="small text-primary fw-semibold mb-1">
                                            <?= htmlspecialchars($item['category'], ENT_QUOTES, 'UTF-8') ?>
                                        </span>
                                        <h3 class="h6 fw-bold mb-1">
                                            <?= htmlspecialchars($item['product_name'], ENT_QUOTES, 'UTF-8') ?>
                                        </h3>
                                        <p class="small text-muted mb-3">
                                            Color: <?= htmlspecialchars($item['color'], ENT_QUOTES, 'UTF-8') ?>
                                            &middot; Size <?= htmlspecialchars($item['size'], ENT_QUOTES, 'UTF-8') ?>
                                        </p>

                                        <div class="d-flex justify-content-between align-items-center mt-auto pt-2 border-top">
                                            <span class="product-card-price">
                                                $<?= number_format((float) $item['selling_price'], 2) ?>
                                            </span>
                                            <button
                                                type="button"
                                                class="btn btn-sm btn-outline-primary"
                                                data-bs-toggle="modal"
                                                data-bs-target="#quickViewModal"
                                                data-name="<?= htmlspecialchars($item['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                data-category="<?= htmlspecialchars($item['category'], ENT_QUOTES, 'UTF-8') ?>"
                                                data-size="<?= htmlspecialchars($item['size'], ENT_QUOTES, 'UTF-8') ?>"
                                                data-color="<?= htmlspecialchars($item['color'], ENT_QUOTES, 'UTF-8') ?>"
                                                data-price="$<?= number_format((float) $item['selling_price'], 2) ?>"
                                                data-stock="<?= $qty ?>"
                                                data-status-label="<?= htmlspecialchars($badge['label'], ENT_QUOTES, 'UTF-8') ?>"
                                                data-status-class="<?= htmlspecialchars($badge['class'], ENT_QUOTES, 'UTF-8') ?>"
                                                data-image="<?= $has_img ? htmlspecialchars((string) $item['image_path'], ENT_QUOTES, 'UTF-8') : '' ?>"
                                            >
                                                View Details
                                            </button>
                                        </div>
                                    </div>
                                </article>
                            </div>
                        <?php endforeach; ?>
                    </div>
                <?php endif; ?>
            </section>

            <!-- Frosted Ice-Blue "How It Works" Customer Panel (Reference Design Language) -->
            <section class="ice-panel p-4 p-lg-5 mb-5" aria-label="How shopping with us works">
                <div class="row align-items-center g-4">
                    <div class="col-12 col-lg-7">
                        <h2 class="h4 fw-bold mb-3">How Shopping With StyleStock Works</h2>
                        <ol class="list-unstyled d-grid gap-3 mb-0">
                            <li class="d-flex align-items-start gap-3">
                                <span class="step-badge-circle" aria-hidden="true">1</span>
                                <div>
                                    <strong class="d-block text-dark">Browse Live Store Styles &amp; Sizes</strong>
                                    <span class="small text-secondary">Filter by category, size, or keyword to find garments currently on our racks.</span>
                                </div>
                            </li>
                            <li class="d-flex align-items-start gap-3">
                                <span class="step-badge-circle" aria-hidden="true">2</span>
                                <div>
                                    <strong class="d-block text-dark">Check Real-Time Availability</strong>
                                    <span class="small text-secondary">Every stock badge updates directly from our store inventory so you never make a wasted trip.</span>
                                </div>
                            </li>
                            <li class="d-flex align-items-start gap-3">
                                <span class="step-badge-circle" aria-hidden="true">3</span>
                                <div>
                                    <strong class="d-block text-dark">Visit In Store or Call to Reserve</strong>
                                    <span class="small text-secondary">Call our hotline to hold your size for free same-day pickup and fitting.</span>
                                </div>
                            </li>
                        </ol>
                    </div>
                    <div class="col-12 col-lg-5">
                        <div class="bg-white rounded-4 p-4 border shadow-sm">
                            <span class="badge text-bg-primary mb-2">Visit Our Store</span>
                            <h3 class="h6 fw-bold mb-2">StyleStock Flagship Boutique</h3>
                            <p class="small text-muted mb-3">
                                123 Fashion Avenue, Main Market District<br>
                                Open Daily: 10:00 AM &ndash; 9:00 PM
                            </p>
                            <div class="d-flex flex-column gap-2 small">
                                <span><i class="bi bi-telephone-fill text-primary me-2" aria-hidden="true"></i><strong>(555) 019-2840</strong></span>
                                <span><i class="bi bi-envelope-fill text-primary me-2" aria-hidden="true"></i>hello@stylestock-shop.example</span>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Retail Trust Strip (Reference Footer Top Band) -->
            <section class="trust-strip py-4 mb-2" aria-label="Store guarantees">
                <div class="row g-3 text-center text-md-start">
                    <div class="col-6 col-md-3">
                        <div class="d-flex flex-column flex-md-row align-items-center gap-2">
                            <i class="bi bi-patch-check fs-3 text-primary" aria-hidden="true"></i>
                            <div class="small">
                                <strong class="d-block">Quality Fabrics</strong>
                                <span class="text-muted">Curated everyday apparel</span>
                            </div>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="d-flex flex-column flex-md-row align-items-center gap-2">
                            <i class="bi bi-arrow-repeat fs-3 text-primary" aria-hidden="true"></i>
                            <div class="small">
                                <strong class="d-block">Easy Exchanges</strong>
                                <span class="text-muted">7-day in-store size swap</span>
                            </div>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="d-flex flex-column flex-md-row align-items-center gap-2">
                            <i class="bi bi-shop fs-3 text-primary" aria-hidden="true"></i>
                            <div class="small">
                                <strong class="d-block">Free Store Pickup</strong>
                                <span class="text-muted">Try before you buy</span>
                            </div>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="d-flex flex-column flex-md-row align-items-center gap-2">
                            <i class="bi bi-clock fs-3 text-primary" aria-hidden="true"></i>
                            <div class="small">
                                <strong class="d-block">Live Stock Sync</strong>
                                <span class="text-muted">Always accurate counts</span>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </div>

        <!-- Product Quick-View Modal (Bootstrap 5) -->
        <div
            class="modal fade"
            id="quickViewModal"
            tabindex="-1"
            aria-labelledby="quickViewModalLabel"
            aria-hidden="true"
        >
            <div class="modal-dialog modal-dialog-centered modal-lg">
                <div class="modal-content">
                    <div class="modal-header border-bottom">
                        <h2 class="modal-title h5 fw-bold mb-0" id="quickViewModalLabel">Product Details</h2>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close product details"></button>
                    </div>
                    <div class="modal-body p-4">
                        <div class="row g-4 align-items-center">
                            <div class="col-12 col-md-6">
                                <div class="quickview-media">
                                    <img id="qv-image" src="" alt="" hidden>
                                    <div id="qv-placeholder" class="product-card-media-placeholder" aria-hidden="true">
                                        <i class="bi bi-bag"></i>
                                        <span>Photo coming soon</span>
                                    </div>
                                </div>
                            </div>
                            <div class="col-12 col-md-6">
                                <span class="small text-primary fw-bold text-uppercase" id="qv-category">Category</span>
                                <h3 class="h4 fw-bold mt-1 mb-2" id="qv-name">Product Name</h3>
                                <div class="d-flex align-items-center gap-2 mb-3">
                                    <span class="fs-3 fw-bold text-dark stat-value" id="qv-price">$0.00</span>
                                    <span class="badge text-bg-success" id="qv-status">In Stock</span>
                                </div>

                                <dl class="row small mb-4">
                                    <dt class="col-4 text-muted">Size</dt>
                                    <dd class="col-8 fw-semibold" id="qv-size">&mdash;</dd>

                                    <dt class="col-4 text-muted">Color</dt>
                                    <dd class="col-8 fw-semibold" id="qv-color">&mdash;</dd>

                                    <dt class="col-4 text-muted">Store Stock</dt>
                                    <dd class="col-8 fw-semibold stat-value" id="qv-stock">&mdash;</dd>
                                </dl>

                                <div class="ice-panel p-3 small">
                                    <strong class="d-block text-dark mb-1">
                                        <i class="bi bi-telephone-fill text-primary me-1" aria-hidden="true"></i>
                                        Want to reserve this item?
                                    </strong>
                                    <span class="text-secondary">
                                        Call <strong>(555) 019-2840</strong> or visit our store at 123 Fashion Avenue for free same-day fitting and pickup.
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer border-top">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <!-- Deep-Navy Retail Footer (Reference Design Language) -->
    <footer class="app-footer mt-auto pt-5 pb-3 px-3">
        <div class="container">
            <div class="row g-4 pb-4">
                <div class="col-12 col-md-4">
                    <div class="d-flex align-items-center gap-2 mb-2">
                        <span class="brand-icon-box" style="width: 34px; height: 34px; font-size: 1rem;" aria-hidden="true">
                            <i class="bi bi-bag-check-fill"></i>
                        </span>
                        <span class="fs-5 fw-bold text-white">
                            Style<span style="color: #f87171;">Stock</span>
                        </span>
                    </div>
                    <p class="small mb-0" style="color: #cbd5e1; max-width: 36ch;">
                        Your neighborhood clothing boutique for everyday essentials, seasonal jackets, denim, and fresh styles with live in-store availability.
                    </p>
                </div>

                <div class="col-6 col-md-4">
                    <h2 class="app-footer-heading">Shop Categories</h2>
                    <ul class="list-unstyled mb-0">
                        <li><a class="app-footer-link" href="store.php#catalog">All Styles</a></li>
                        <?php foreach (array_slice($categories_list, 0, 4) as $f_cat): ?>
                            <li>
                                <a class="app-footer-link" href="store.php?category=<?= urlencode((string) $f_cat['name']) ?>#catalog">
                                    <?= htmlspecialchars($f_cat['name'], ENT_QUOTES, 'UTF-8') ?>
                                </a>
                            </li>
                        <?php endforeach; ?>
                    </ul>
                </div>

                <div class="col-6 col-md-4">
                    <h2 class="app-footer-heading">Contact Store</h2>
                    <ul class="list-unstyled small mb-0" style="color: #cbd5e1;">
                        <li class="py-1"><i class="bi bi-geo-alt me-2" aria-hidden="true"></i>123 Fashion Avenue, Main Market</li>
                        <li class="py-1"><i class="bi bi-telephone me-2" aria-hidden="true"></i>(555) 019-2840</li>
                        <li class="py-1"><i class="bi bi-clock me-2" aria-hidden="true"></i>Open Daily 10 AM &ndash; 9 PM</li>
                        <li class="pt-2">
                            <a class="app-footer-link" href="index.php">
                                <i class="bi bi-speedometer2 me-1" aria-hidden="true"></i>Shopkeeper Panel
                            </a>
                        </li>
                    </ul>
                </div>
            </div>

            <div class="app-footer-bottom pt-3 d-flex flex-column flex-sm-row justify-content-between align-items-center gap-2">
                <span>&copy; <?= htmlspecialchars(date('Y'), ENT_QUOTES, 'UTF-8') ?> StyleStock Clothing Store &mdash; All Rights Reserved</span>
                <button
                    type="button"
                    id="scrollTopBtn"
                    class="scroll-top-btn"
                    aria-label="Scroll back to top"
                    title="Back to top"
                >
                    <i class="bi bi-chevron-up" aria-hidden="true"></i>
                </button>
            </div>
        </div>
    </footer>

    <script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"
    ></script>
    <script src="assets/js/main.js"></script>
</body>
</html>
