<?php
/**
 * Public Customer Storefront — StyleStock Pakistan
 * Clean, lightweight, airy retail storefront in Pakistani Rupees (Rs.) featuring:
 *  - Vivid Red & Yellow blinking 11.11 Urdu Sale Banner (iPhone-style Urdu typography)
 *  - Sleek single-row sticky navigation bar
 *  - 2-slide interactive Hero Carousel Slider
 *  - 6 photo-backed Shop by Category cards
 *  - Uncluttered catalog toolbar + slide-over Filters drawer + 12-item pagination
 *  - Minimalist product cards with % OFF badges and multi-image gallery links (`product.php`)
 */

require_once __DIR__ . '/config/db.php';
require_once __DIR__ . '/includes/upload_helper.php';

$low_stock_threshold = getLowStockThreshold($conn);
$per_page            = 12;

// Read & sanitize query filters
$search       = trim((string) ($_GET['search'] ?? ''));
$category     = trim((string) ($_GET['category'] ?? ''));
$size         = trim((string) ($_GET['size'] ?? ''));
$color        = trim((string) ($_GET['color'] ?? ''));
$sort         = strtolower(trim((string) ($_GET['sort'] ?? 'newest')));
$availability = strtolower(trim((string) ($_GET['availability'] ?? 'all')));
$min_price    = trim((string) ($_GET['min_price'] ?? ''));
$max_price    = trim((string) ($_GET['max_price'] ?? ''));
$page_num     = max(1, (int) ($_GET['page'] ?? 1));

if (!in_array($sort, ['newest', 'discount_desc', 'price_asc', 'price_desc', 'name_asc'], true)) {
    $sort = 'newest';
}
if (!in_array($availability, ['all', 'on_sale', 'in_stock', 'low'], true)) {
    $availability = 'all';
}

$min_price_val = ($min_price !== '' && is_numeric($min_price) && (float) $min_price >= 0)
    ? round((float) $min_price, 0)
    : null;
$max_price_val = ($max_price !== '' && is_numeric($max_price) && (float) $max_price >= 0)
    ? round((float) $max_price, 0)
    : null;

$active_params = [
    'search'       => $search,
    'category'     => $category,
    'size'         => $size,
    'color'        => $color,
    'min_price'    => $min_price_val !== null ? (string) $min_price_val : '',
    'max_price'    => $max_price_val !== null ? (string) $max_price_val : '',
    'availability' => $availability !== 'all' ? $availability : '',
    'sort'         => $sort !== 'newest' ? $sort : '',
];

$active_filter_count = 0;
foreach (['search', 'category', 'size', 'color', 'min_price', 'max_price', 'availability'] as $fk) {
    if ($active_params[$fk] !== '') {
        $active_filter_count++;
    }
}
$has_filters = ($active_filter_count > 0 || $sort !== 'newest');

function buildStoreUrl(array $current, array $overrides = [], string $anchor = '#catalog'): string
{
    $merged = array_merge($current, $overrides);
    if (!array_key_exists('page', $overrides)) {
        unset($merged['page']);
    }
    $clean = [];
    foreach ($merged as $k => $v) {
        if ($v !== '' && $v !== null) {
            $clean[$k] = $v;
        }
    }
    $qs = $clean !== [] ? '?' . http_build_query($clean) : '';
    return 'store.php' . $qs . $anchor;
}

$store_error      = '';
$products         = [];
$total_matched    = 0;
$total_pages      = 1;
$categories_list  = [];
$sizes_list       = [];
$colors_list      = [];
$gallery_counts   = getProductGalleryCounts($conn);
$featured_bridal  = null;
$on_sale_count    = 0;

if ($conn instanceof mysqli) {
    try {
        // 1. On-sale item count for hero & badges
        $sale_cnt_stmt = $conn->prepare('SELECT COUNT(*) AS cnt FROM products WHERE quantity > 0 AND discount_percent > 0');
        $sale_cnt_stmt->execute();
        $on_sale_count = (int) $sale_cnt_stmt->get_result()->fetch_assoc()['cnt'];
        $sale_cnt_stmt->close();

        // 2. Categories with representative studio photo
        $cat_stmt = $conn->prepare("
            SELECT
                c.name,
                COUNT(p.id) AS product_count,
                MAX(CASE WHEN p.image_path IS NOT NULL AND p.image_path <> '' THEN p.image_path ELSE NULL END) AS sample_image
            FROM product_categories c
            INNER JOIN products p ON p.category = c.name
            GROUP BY c.id, c.name
            ORDER BY (c.name = 'Bridal Dresses') DESC, product_count DESC, c.name ASC
        ");
        $cat_stmt->execute();
        $categories_list = $cat_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $cat_stmt->close();

        // 3. Distinct sizes & colors for Filter Drawer
        $sz_stmt = $conn->prepare('SELECT DISTINCT size FROM products WHERE size <> "" ORDER BY size ASC');
        $sz_stmt->execute();
        foreach ($sz_stmt->get_result()->fetch_all(MYSQLI_ASSOC) as $r) {
            $sizes_list[] = (string) $r['size'];
        }
        $sz_stmt->close();

        $cl_stmt = $conn->prepare('SELECT DISTINCT color FROM products WHERE color <> "" ORDER BY color ASC');
        $cl_stmt->execute();
        foreach ($cl_stmt->get_result()->fetch_all(MYSQLI_ASSOC) as $r) {
            $colors_list[] = (string) $r['color'];
        }
        $cl_stmt->close();

        // 4. Featured bridal piece for Hero Slide 2
        $feat_stmt = $conn->prepare("
            SELECT id, product_name, category, size, color, selling_price, discount_percent, quantity, image_path
            FROM products
            WHERE quantity > 0
            ORDER BY (category = 'Bridal Dresses') DESC, (image_path IS NOT NULL AND image_path <> '') DESC, id ASC
            LIMIT 1
        ");
        $feat_stmt->execute();
        $featured_bridal = $feat_stmt->get_result()->fetch_assoc();
        $feat_stmt->close();

        // 5. Filtered & paginated public product query (strictly public columns — never purchase_price)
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

        if ($color !== '') {
            $conditions[]  = 'color = ?';
            $bind_types   .= 's';
            $bind_params[] = $color;
        }

        if ($availability === 'in_stock') {
            $conditions[] = 'quantity > 0';
        } elseif ($availability === 'on_sale') {
            $conditions[] = 'quantity > 0 AND discount_percent > 0';
        } elseif ($availability === 'low') {
            $conditions[]  = 'quantity > 0 AND quantity <= ?';
            $bind_types   .= 'i';
            $bind_params[] = $low_stock_threshold;
        }

        if ($min_price_val !== null) {
            $conditions[]  = 'ROUND(selling_price * (1 - (discount_percent / 100))) >= ?';
            $bind_types   .= 'd';
            $bind_params[] = $min_price_val;
        }

        if ($max_price_val !== null) {
            $conditions[]  = 'ROUND(selling_price * (1 - (discount_percent / 100))) <= ?';
            $bind_types   .= 'd';
            $bind_params[] = $max_price_val;
        }

        $where_sql = count($conditions) > 0 ? 'WHERE ' . implode(' AND ', $conditions) : '';

        // Total count for pagination
        $count_stmt = $conn->prepare("SELECT COUNT(*) AS cnt FROM products {$where_sql}");
        if ($bind_types !== '') {
            $count_stmt->bind_param($bind_types, ...$bind_params);
        }
        $count_stmt->execute();
        $total_matched = (int) $count_stmt->get_result()->fetch_assoc()['cnt'];
        $count_stmt->close();

        $total_pages = max(1, (int) ceil($total_matched / $per_page));
        if ($page_num > $total_pages) {
            $page_num = $total_pages;
        }
        $offset = ($page_num - 1) * $per_page;

        $order_sql = match ($sort) {
            'discount_desc' => 'ORDER BY discount_percent DESC, selling_price DESC',
            'price_asc'     => 'ORDER BY ROUND(selling_price * (1 - (discount_percent / 100))) ASC, product_name ASC',
            'price_desc'    => 'ORDER BY ROUND(selling_price * (1 - (discount_percent / 100))) DESC, product_name ASC',
            'name_asc'      => 'ORDER BY product_name ASC',
            default         => 'ORDER BY (image_path IS NOT NULL AND image_path <> \'\') DESC, created_at DESC, id DESC',
        };

        $catalog_sql = "
            SELECT id, product_name, category, size, color, selling_price, discount_percent, quantity, image_path
            FROM products
            {$where_sql}
            {$order_sql}
            LIMIT ? OFFSET ?
        ";

        $stmt = $conn->prepare($catalog_sql);
        $full_types  = $bind_types . 'ii';
        $full_params = array_merge($bind_params, [$per_page, $offset]);
        $stmt->bind_param($full_types, ...$full_params);
        $stmt->execute();
        $products = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $stmt->close();
    } catch (mysqli_sql_exception $e) {
        $store_error = 'Our catalog is temporarily refreshing. Please try again shortly.';
    }
} else {
    $store_error = 'Our store catalog is temporarily unavailable. Please check back shortly.';
}

$range_start = $total_matched > 0 ? (($page_num - 1) * $per_page) + 1 : 0;
$range_end   = min($total_matched, $page_num * $per_page);
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StyleStock Pakistan — Bridal Dresses &amp; Clothing Store</title>

    <!-- Crisp Latin + iPhone-Style Modern Urdu Fonts (SF Arabic / Geeza Pro / Gulzar / IBM Plex Sans Arabic) -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link
        href="https://fonts.googleapis.com/css2?family=Gulzar&family=IBM+Plex+Sans+Arabic:wght@500;600;700&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap"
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
    <a class="visually-hidden-focusable position-absolute top-0 start-0 m-2 btn btn-primary z-3" href="#catalog">
        Skip to collection
    </a>

    <!-- Vivid Red & Yellow Blinking 11.11 Urdu Announcement Strip -->
    <div class="sale-ticker-bar py-1 px-3">
        <div class="container d-flex justify-content-between align-items-center gap-2">
            <a href="store.php?availability=on_sale&amp;sort=discount_desc#catalog" class="sale-ticker-link d-inline-flex align-items-center gap-2">
                <span class="sale-blink-pill" dir="rtl">11.11 سیل</span>
                <span class="urdu-ios-text small" dir="rtl">
                    11.11 میگا سیل جاری ہے — دلہن کے جوڑوں اور تمام کپڑوں پر 30% تک رعایت &middot; لبرٹی مارکیٹ لاہور
                </span>
            </a>
            <a href="index.php" class="text-white-50 text-decoration-none small d-none d-md-inline text-nowrap">
                <i class="bi bi-person-lock me-1" aria-hidden="true"></i>Shopkeeper
            </a>
        </div>
    </div>

    <!-- Clean Single-Row White Sticky Navigation Bar -->
    <header class="sticky-top store-navbar py-2 px-3">
        <div class="container">
            <div class="d-flex align-items-center justify-content-between gap-3">
                <!-- Left: Mobile Drawer Button + Clean Brand -->
                <div class="d-flex align-items-center gap-2">
                    <button
                        type="button"
                        class="btn btn-light border d-lg-none d-inline-flex align-items-center justify-content-center"
                        style="width: 42px; height: 42px;"
                        data-bs-toggle="offcanvas"
                        data-bs-target="#storeMobileDrawer"
                        aria-controls="storeMobileDrawer"
                        aria-label="Open menu"
                    >
                        <i class="bi bi-list fs-5" aria-hidden="true"></i>
                    </button>

                    <a class="brand-wordmark" href="store.php">
                        <span class="brand-icon-box" style="width: 36px; height: 36px; font-size: 1.05rem;" aria-hidden="true">
                            <i class="bi bi-bag-check-fill"></i>
                        </span>
                        <span>
                            <span class="brand-title-main">
                                Style<span class="brand-title-accent">Stock</span>
                            </span>
                            <span class="brand-tagline d-none d-sm-block">Lahore &middot; Pakistan</span>
                        </span>
                    </a>
                </div>

                <!-- Center: 5 Clean Minimal Navigation Links (Desktop) -->
                <nav class="d-none d-lg-flex align-items-center gap-1" aria-label="Main store navigation">
                    <a href="store.php" class="store-nav-link<?= !$has_filters ? ' active' : '' ?>">Home</a>
                    <a href="store.php?category=Bridal+Dresses#catalog" class="store-nav-link<?= $category === 'Bridal Dresses' ? ' active' : '' ?>">Bridal</a>
                    <a href="store.php?category=Lawn+%26+Pret#catalog" class="store-nav-link<?= $category === 'Lawn & Pret' ? ' active' : '' ?>">Lawn</a>
                    <a href="store.php?category=Shalwar+Kameez#catalog" class="store-nav-link<?= $category === 'Shalwar Kameez' ? ' active' : '' ?>">Men</a>
                    <a href="store.php?availability=on_sale&amp;sort=discount_desc#catalog" class="store-nav-link store-nav-link--sale<?= $availability === 'on_sale' ? ' active' : '' ?>">
                        11.11 Sale
                    </a>
                </nav>

                <!-- Right: Compact Pill Search + WhatsApp -->
                <div class="d-flex align-items-center gap-2">
                    <form method="GET" action="store.php#catalog" class="store-compact-search d-none d-md-flex" role="search" aria-label="Search store">
                        <label for="store-search-input" class="visually-hidden">Search products</label>
                        <i class="bi bi-search store-compact-search-icon" aria-hidden="true"></i>
                        <input
                            type="search"
                            id="store-search-input"
                            name="search"
                            class="form-control store-compact-search-input"
                            placeholder="Search bridal, lawn, kurta..."
                            value="<?= htmlspecialchars($search, ENT_QUOTES, 'UTF-8') ?>"
                            enterkeyhint="search"
                        >
                    </form>

                    <a
                        href="https://wa.me/923004128910"
                        target="_blank"
                        rel="noopener noreferrer"
                        class="btn btn-success btn-sm d-inline-flex align-items-center gap-1 px-3"
                        style="min-height: 40px;"
                        title="Order on WhatsApp (+92 300 4128910)"
                    >
                        <i class="bi bi-whatsapp" aria-hidden="true"></i>
                        <span class="d-none d-xl-inline">WhatsApp</span>
                    </a>
                </div>
            </div>
        </div>
    </header>

    <!-- Mobile Slide-Out Navigation Drawer -->
    <div
        class="offcanvas offcanvas-start d-lg-none"
        tabindex="-1"
        id="storeMobileDrawer"
        aria-labelledby="storeMobileDrawerLabel"
    >
        <div class="offcanvas-header border-bottom">
            <h2 class="offcanvas-title h6 fw-bold mb-0" id="storeMobileDrawerLabel">
                <span class="text-primary">Style</span><span class="text-danger">Stock</span> Pakistan
            </h2>
            <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close menu"></button>
        </div>
        <div class="offcanvas-body">
            <form method="GET" action="store.php#catalog" class="mb-3">
                <div class="input-group">
                    <input type="search" name="search" class="form-control" placeholder="Search bridal, lawn..." value="<?= htmlspecialchars($search, ENT_QUOTES, 'UTF-8') ?>">
                    <button type="submit" class="btn btn-primary" aria-label="Search"><i class="bi bi-search"></i></button>
                </div>
            </form>

            <ul class="nav flex-column gap-1 sidebar-nav mb-3">
                <li class="nav-item"><a class="nav-link<?= !$has_filters ? ' active' : '' ?>" href="store.php"><i class="bi bi-house-door"></i><span>Home</span></a></li>
                <li class="nav-item"><a class="nav-link text-danger fw-bold" href="store.php?availability=on_sale&amp;sort=discount_desc#catalog"><i class="bi bi-percent"></i><span>11.11 Mega Sale (30% OFF)</span></a></li>
                <?php foreach (array_slice($categories_list, 0, 7) as $m_cat): ?>
                    <li class="nav-item">
                        <a class="nav-link<?= $category === $m_cat['name'] ? ' active' : '' ?>" href="store.php?category=<?= urlencode((string) $m_cat['name']) ?>#catalog">
                            <i class="bi bi-chevron-right"></i>
                            <span class="flex-grow-1"><?= htmlspecialchars($m_cat['name'], ENT_QUOTES, 'UTF-8') ?></span>
                            <span class="badge text-bg-light border stat-value"><?= (int) $m_cat['product_count'] ?></span>
                        </a>
                    </li>
                <?php endforeach; ?>
            </ul>
            <hr>
            <a href="index.php" class="btn btn-outline-primary w-100 btn-sm">
                <i class="bi bi-person-lock me-1"></i>Shopkeeper Panel
            </a>
        </div>
    </div>

    <main id="store-main" class="flex-grow-1 py-4">
        <div class="container">
            <?php if ($store_error !== ''): ?>
                <div class="alert alert-warning mb-4" role="alert">
                    <?= htmlspecialchars($store_error, ENT_QUOTES, 'UTF-8') ?>
                </div>
            <?php endif; ?>

            <!-- Clean 2-Slide Hero Carousel (Slide 1: Red & Yellow Blinking Urdu 11.11 Sale Banner) -->
            <section class="hero-carousel-wrap mb-5" aria-label="Featured promotions">
                <div
                    id="storeHeroCarousel"
                    class="carousel slide"
                    data-bs-ride="carousel"
                    data-bs-interval="6000"
                    data-bs-pause="hover"
                >
                    <div class="carousel-inner rounded-4">
                        <!-- Slide 1: Vivid Red & Yellow Blinking Urdu 11.11 Offer Banner (iPhone Urdu Fonts) -->
                        <div class="carousel-item active">
                            <div class="hero-banner hero-banner--urdu11 p-4 p-lg-5">
                                <div class="row align-items-center g-4 px-md-4">
                                    <div class="col-12 col-lg-7 text-end" dir="rtl">
                                        <div class="d-inline-flex flex-wrap align-items-center gap-2 mb-3">
                                            <span class="sale-blink-pill sale-blink-pill--lg">11.11 لائیو آفر</span>
                                            <span class="urdu-ios-text small text-white fw-semibold">محدود مدت کی خصوصی سیل</span>
                                        </div>

                                        <h1 class="urdu-ios-display mb-2">
                                            11.11 میگا سیل — 30% تک فلیٹ رعایت!
                                        </h1>

                                        <p class="urdu-ios-text hero-urdu-sub mb-3">
                                            شادی سیزن کے برائیڈل لہنگے، فارمل ڈریسز، تھری پیس لان اور مردانہ شیروانی پر
                                            پاکستانی روپے (Rs.) میں شاندار بچت حاصل کریں۔
                                        </p>

                                        <div class="d-flex flex-wrap gap-2 mb-4">
                                            <span class="urdu-offer-chip urdu-ios-text">برائیڈل جوڑے · 25%–30% OFF</span>
                                            <span class="urdu-offer-chip urdu-ios-text">فارمل اور شیروانی · 20% OFF</span>
                                            <span class="urdu-offer-chip urdu-ios-text">لان اور کرتا · 15% OFF</span>
                                        </div>

                                        <div class="d-flex flex-wrap gap-2">
                                            <a href="store.php?availability=on_sale&amp;sort=discount_desc#catalog" class="btn btn-sale-yellow urdu-ios-text px-4 py-2">
                                                تمام 11.11 آفرز دیکھیں
                                                <i class="bi bi-arrow-left ms-1" aria-hidden="true"></i>
                                            </a>
                                            <a href="store.php?category=Bridal+Dresses#catalog" class="btn btn-hero-outline urdu-ios-text px-4 py-2">
                                                دلہن کے جوڑے دیکھیں
                                            </a>
                                        </div>
                                    </div>

                                    <div class="col-12 col-lg-5">
                                        <div class="sale-banner-visual text-center">
                                            <img
                                                src="assets/images/sale_11_11_banner.svg"
                                                alt="11.11 Mega Sale — 30% OFF"
                                                class="img-fluid rounded-4 shadow-sm mb-3"
                                                style="max-height: 185px;"
                                            >
                                            <div class="d-flex justify-content-center align-items-center gap-2" id="sale-countdown" aria-label="11.11 sale countdown">
                                                <span class="sale-cd-chip stat-value"><strong id="cd-hours">11</strong>h</span>
                                                <span class="text-warning fw-bold">:</span>
                                                <span class="sale-cd-chip stat-value"><strong id="cd-mins">11</strong>m</span>
                                                <span class="text-warning fw-bold">:</span>
                                                <span class="sale-cd-chip stat-value"><strong id="cd-secs">00</strong>s</span>
                                                <span class="small text-warning fw-semibold ms-1 stat-value">&middot; <?= number_format($on_sale_count) ?> Deals</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Slide 2: Clean Royal Cobalt + Crimson Bridal & Festive Collection -->
                        <div class="carousel-item">
                            <div class="hero-banner p-4 p-lg-5">
                                <div class="row align-items-center g-4 px-md-4">
                                    <div class="col-12 col-lg-7">
                                        <span class="hero-eyebrow mb-3">
                                            <i class="bi bi-bag" aria-hidden="true"></i>
                                            Wedding &amp; Festive 2026
                                        </span>
                                        <h2 class="hero-title mb-2">Pakistani Bridal &amp; Luxury Apparel</h2>
                                        <p class="hero-subtitle mb-3">
                                            Hand-worked Barat &amp; Walima lehengas, embroidered formals, and tailored menswear —
                                            try in Liberty Market, Lahore or order with nationwide Cash on Delivery.
                                        </p>
                                        <div class="d-flex flex-wrap gap-2 mb-4">
                                            <span class="hero-feature-chip">Barat &amp; Walima Bridal</span>
                                            <span class="hero-feature-chip">3-Piece Lawn &amp; Pret</span>
                                            <span class="hero-feature-chip">Nationwide COD</span>
                                        </div>
                                        <div class="d-flex flex-wrap gap-2">
                                            <a href="store.php?category=Bridal+Dresses#catalog" class="btn btn-hero-crimson d-inline-flex align-items-center gap-2">
                                                <span>Explore Bridal Collection</span>
                                                <i class="bi bi-arrow-right" aria-hidden="true"></i>
                                            </a>
                                            <a href="#catalog" class="btn btn-hero-outline">Browse All</a>
                                        </div>
                                    </div>

                                    <?php if ($featured_bridal): ?>
                                        <?php
                                            $fb_img  = productImageExists($featured_bridal['image_path'] ?? null);
                                            $fb_disc = (int) ($featured_bridal['discount_percent'] ?? 0);
                                            $fb_orig = (float) $featured_bridal['selling_price'];
                                            $fb_net  = getDiscountedPrice($fb_orig, $fb_disc);
                                        ?>
                                        <div class="col-12 col-lg-5">
                                            <a href="product.php?id=<?= (int) $featured_bridal['id'] ?>" class="hero-featured-card d-block text-decoration-none">
                                                <div class="d-flex align-items-center gap-3">
                                                    <div class="hero-featured-thumb">
                                                        <?php if ($fb_img): ?>
                                                            <img src="<?= htmlspecialchars((string) $featured_bridal['image_path'], ENT_QUOTES, 'UTF-8') ?>" alt="<?= htmlspecialchars($featured_bridal['product_name'], ENT_QUOTES, 'UTF-8') ?>">
                                                        <?php endif; ?>
                                                    </div>
                                                    <div class="min-w-0 flex-grow-1">
                                                        <?php if ($fb_disc > 0): ?>
                                                            <span class="badge bg-danger mb-1"><?= $fb_disc ?>% OFF</span>
                                                        <?php endif; ?>
                                                        <h3 class="h6 fw-bold text-dark mb-1 text-truncate">
                                                            <?= htmlspecialchars($featured_bridal['product_name'], ENT_QUOTES, 'UTF-8') ?>
                                                        </h3>
                                                        <p class="small text-muted mb-1">
                                                            <?= htmlspecialchars($featured_bridal['category'] . ' · Size ' . $featured_bridal['size'], ENT_QUOTES, 'UTF-8') ?>
                                                        </p>
                                                        <div class="d-flex align-items-baseline gap-2">
                                                            <span class="fs-5 fw-bold text-danger stat-value"><?= htmlspecialchars(formatPKR($fb_net), ENT_QUOTES, 'UTF-8') ?></span>
                                                            <?php if ($fb_disc > 0): ?>
                                                                <del class="small text-muted stat-value"><?= htmlspecialchars(formatPKR($fb_orig), ENT_QUOTES, 'UTF-8') ?></del>
                                                            <?php endif; ?>
                                                        </div>
                                                    </div>
                                                </div>
                                            </a>
                                        </div>
                                    <?php endif; ?>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Circular White Slider Arrows -->
                    <button class="hero-carousel-btn hero-carousel-btn--prev" type="button" data-bs-target="#storeHeroCarousel" data-bs-slide="prev" aria-label="Previous slide">
                        <i class="bi bi-chevron-left" aria-hidden="true"></i>
                    </button>
                    <button class="hero-carousel-btn hero-carousel-btn--next" type="button" data-bs-target="#storeHeroCarousel" data-bs-slide="next" aria-label="Next slide">
                        <i class="bi bi-chevron-right" aria-hidden="true"></i>
                    </button>

                    <!-- Clean Pagination Dots -->
                    <div class="hero-carousel-dots carousel-indicators position-static mt-3 mb-0">
                        <button type="button" data-bs-target="#storeHeroCarousel" data-bs-slide-to="0" class="active" aria-current="true" aria-label="11.11 Urdu Sale Banner"></button>
                        <button type="button" data-bs-target="#storeHeroCarousel" data-bs-slide-to="1" aria-label="Bridal and Festive Collection"></button>
                    </div>
                </div>
            </section>

            <!-- Clean 6-Tile Shop by Category Row -->
            <?php if (count($categories_list) > 0): ?>
                <section id="categories" class="mb-5" aria-label="Shop by category">
                    <div class="section-header-row">
                        <h2 class="section-title">Shop by Category</h2>
                        <?php if ($category !== ''): ?>
                            <a href="store.php#catalog" class="section-view-all">View all <i class="bi bi-chevron-right" aria-hidden="true"></i></a>
                        <?php endif; ?>
                    </div>
                    <div class="row g-3">
                        <?php foreach (array_slice($categories_list, 0, 6) as $tile): ?>
                            <?php
                                $tile_active = ($category === $tile['name']);
                                $tile_photo  = productImageExists($tile['sample_image'] ?? null);
                            ?>
                            <div class="col-6 col-sm-4 col-md-2">
                                <a
                                    href="<?= htmlspecialchars(buildStoreUrl($active_params, ['category' => $tile['name']]), ENT_QUOTES, 'UTF-8') ?>"
                                    class="category-tile<?= $tile_active ? ' border-primary bg-primary-subtle' : '' ?>"
                                >
                                    <?php if ($tile_photo): ?>
                                        <span class="category-tile-photo">
                                            <img src="<?= htmlspecialchars((string) $tile['sample_image'], ENT_QUOTES, 'UTF-8') ?>" alt="<?= htmlspecialchars($tile['name'], ENT_QUOTES, 'UTF-8') ?>" loading="lazy">
                                        </span>
                                    <?php else: ?>
                                        <span class="category-tile-icon" aria-hidden="true"><i class="bi bi-tag"></i></span>
                                    <?php endif; ?>
                                    <span class="category-tile-name"><?= htmlspecialchars($tile['name'], ENT_QUOTES, 'UTF-8') ?></span>
                                    <span class="category-tile-count stat-value"><?= number_format((int) $tile['product_count']) ?> styles</span>
                                </a>
                            </div>
                        <?php endforeach; ?>
                    </div>
                </section>
            <?php endif; ?>

            <!-- Clean, Uncluttered Catalog Section with Single Toolbar + Slide-Over Filters + Pagination -->
            <section id="catalog" class="mb-5" aria-label="Clothing catalog">
                <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 pb-3 mb-3 border-bottom">
                    <div>
                        <h2 class="section-title mb-1">
                            <?php if ($category !== ''): ?>
                                <?= htmlspecialchars($category, ENT_QUOTES, 'UTF-8') ?>
                            <?php elseif ($availability === 'on_sale'): ?>
                                11.11 Sale &amp; Discounted Offers
                            <?php elseif ($search !== ''): ?>
                                Results for &ldquo;<?= htmlspecialchars($search, ENT_QUOTES, 'UTF-8') ?>&rdquo;
                            <?php else: ?>
                                All Collection
                            <?php endif; ?>
                        </h2>
                        <p class="small text-muted mb-0 stat-value">
                            <?php if ($total_matched > 0): ?>
                                Showing <?= $range_start ?>&ndash;<?= $range_end ?> of <?= number_format($total_matched) ?> items
                            <?php else: ?>
                                0 items found
                            <?php endif; ?>
                        </p>
                    </div>

                    <div class="d-flex flex-wrap align-items-center gap-2">
                        <!-- Quick On-Sale Toggle -->
                        <a
                            href="<?= htmlspecialchars(buildStoreUrl($active_params, ['availability' => $availability === 'on_sale' ? '' : 'on_sale']), ENT_QUOTES, 'UTF-8') ?>"
                            class="btn btn-sm <?= $availability === 'on_sale' ? 'btn-danger' : 'btn-outline-danger' ?> px-3"
                            style="min-height: 40px;"
                        >
                            <i class="bi bi-percent me-1" aria-hidden="true"></i>On Sale
                        </a>

                        <!-- Clean Auto-Submit Sort Dropdown -->
                        <form method="GET" action="store.php#catalog" class="d-inline-block">
                            <?php foreach (['search', 'category', 'size', 'color', 'min_price', 'max_price', 'availability'] as $hk): ?>
                                <?php if ($active_params[$hk] !== ''): ?>
                                    <input type="hidden" name="<?= $hk ?>" value="<?= htmlspecialchars($active_params[$hk], ENT_QUOTES, 'UTF-8') ?>">
                                <?php endif; ?>
                            <?php endforeach; ?>
                            <label for="catalog-sort" class="visually-hidden">Sort products</label>
                            <select id="catalog-sort" name="sort" class="form-select form-select-sm" style="min-height: 40px;" data-auto-submit="true">
                                <option value="newest" <?= $sort === 'newest' ? 'selected' : '' ?>>Sort: Newest</option>
                                <option value="discount_desc" <?= $sort === 'discount_desc' ? 'selected' : '' ?>>Sort: Biggest % OFF</option>
                                <option value="price_asc" <?= $sort === 'price_asc' ? 'selected' : '' ?>>Price: Low to High</option>
                                <option value="price_desc" <?= $sort === 'price_desc' ? 'selected' : '' ?>>Price: High to Low</option>
                                <option value="name_asc" <?= $sort === 'name_asc' ? 'selected' : '' ?>>Name: A to Z</option>
                            </select>
                        </form>

                        <!-- Slide-Over Filter Drawer Trigger -->
                        <button
                            type="button"
                            class="btn btn-light border btn-sm px-3 d-inline-flex align-items-center gap-2"
                            style="min-height: 40px;"
                            data-bs-toggle="offcanvas"
                            data-bs-target="#storeFilterDrawer"
                            aria-controls="storeFilterDrawer"
                        >
                            <i class="bi bi-sliders" aria-hidden="true"></i>
                            <span>Filters</span>
                            <?php if ($active_filter_count > 0): ?>
                                <span class="badge rounded-pill text-bg-primary stat-value"><?= $active_filter_count ?></span>
                            <?php endif; ?>
                        </button>
                    </div>
                </div>

                <!-- Active Removable Filter Chips (only shown when filters are active) -->
                <?php if ($has_filters): ?>
                    <div class="d-flex flex-wrap align-items-center gap-2 mb-4" aria-label="Active filters">
                        <?php if ($search !== ''): ?>
                            <a href="<?= htmlspecialchars(buildStoreUrl($active_params, ['search' => '']), ENT_QUOTES, 'UTF-8') ?>" class="active-filter-chip">
                                &ldquo;<?= htmlspecialchars($search, ENT_QUOTES, 'UTF-8') ?>&rdquo; &times;
                            </a>
                        <?php endif; ?>
                        <?php if ($category !== ''): ?>
                            <a href="<?= htmlspecialchars(buildStoreUrl($active_params, ['category' => '']), ENT_QUOTES, 'UTF-8') ?>" class="active-filter-chip">
                                <?= htmlspecialchars($category, ENT_QUOTES, 'UTF-8') ?> &times;
                            </a>
                        <?php endif; ?>
                        <?php if ($size !== ''): ?>
                            <a href="<?= htmlspecialchars(buildStoreUrl($active_params, ['size' => '']), ENT_QUOTES, 'UTF-8') ?>" class="active-filter-chip">
                                Size <?= htmlspecialchars($size, ENT_QUOTES, 'UTF-8') ?> &times;
                            </a>
                        <?php endif; ?>
                        <?php if ($color !== ''): ?>
                            <a href="<?= htmlspecialchars(buildStoreUrl($active_params, ['color' => '']), ENT_QUOTES, 'UTF-8') ?>" class="active-filter-chip">
                                <?= htmlspecialchars($color, ENT_QUOTES, 'UTF-8') ?> &times;
                            </a>
                        <?php endif; ?>
                        <?php if ($min_price_val !== null): ?>
                            <a href="<?= htmlspecialchars(buildStoreUrl($active_params, ['min_price' => '']), ENT_QUOTES, 'UTF-8') ?>" class="active-filter-chip">
                                Min <?= htmlspecialchars(formatPKR($min_price_val), ENT_QUOTES, 'UTF-8') ?> &times;
                            </a>
                        <?php endif; ?>
                        <?php if ($max_price_val !== null): ?>
                            <a href="<?= htmlspecialchars(buildStoreUrl($active_params, ['max_price' => '']), ENT_QUOTES, 'UTF-8') ?>" class="active-filter-chip">
                                Max <?= htmlspecialchars(formatPKR($max_price_val), ENT_QUOTES, 'UTF-8') ?> &times;
                            </a>
                        <?php endif; ?>
                        <?php if ($availability !== 'all'): ?>
                            <a href="<?= htmlspecialchars(buildStoreUrl($active_params, ['availability' => '']), ENT_QUOTES, 'UTF-8') ?>" class="active-filter-chip">
                                <?= $availability === 'on_sale' ? 'On Sale' : ($availability === 'low' ? 'Limited Stock' : 'In Stock') ?> &times;
                            </a>
                        <?php endif; ?>
                        <a href="store.php#catalog" class="small text-muted text-decoration-none ms-1">Clear all</a>
                    </div>
                <?php endif; ?>

                <!-- Clean Airy 4-Column Product Grid (12 items per page) -->
                <?php if (count($products) === 0): ?>
                    <div class="card">
                        <div class="card-body text-center py-5">
                            <i class="bi bi-bag-x fs-1 text-secondary d-block mb-2" aria-hidden="true"></i>
                            <h3 class="h6 fw-bold mb-1">No products matched your filters</h3>
                            <p class="text-muted small mb-3">Try clearing a filter or exploring all styles.</p>
                            <a href="store.php#catalog" class="btn btn-primary btn-sm">Show All Styles</a>
                        </div>
                    </div>
                <?php else: ?>
                    <div class="row g-3 g-lg-4">
                        <?php foreach ($products as $item): ?>
                            <?php
                                $pid       = (int) $item['id'];
                                $qty       = (int) $item['quantity'];
                                $has_img   = productImageExists($item['image_path'] ?? null);
                                $disc_pct  = (int) ($item['discount_percent'] ?? 0);
                                $orig_p    = (float) $item['selling_price'];
                                $net_p     = getDiscountedPrice($orig_p, $disc_pct);
                                $photo_cnt = ($has_img ? 1 : 0) + (int) ($gallery_counts[$pid] ?? 0);
                            ?>
                            <div class="col-12 col-sm-6 col-lg-4 col-xl-3">
                                <article class="product-grid-card">
                                    <a href="product.php?id=<?= $pid ?>" class="product-card-media text-decoration-none">
                                        <?php if ($has_img): ?>
                                            <img
                                                src="<?= htmlspecialchars((string) $item['image_path'], ENT_QUOTES, 'UTF-8') ?>"
                                                alt="<?= htmlspecialchars($item['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                loading="lazy"
                                            >
                                        <?php else: ?>
                                            <div class="product-card-media-placeholder" aria-hidden="true">
                                                <i class="bi bi-bag"></i>
                                            </div>
                                        <?php endif; ?>

                                        <?php if ($disc_pct > 0): ?>
                                            <span class="badge sale-off-tag product-card-status-badge">
                                                <?= $disc_pct ?>% OFF
                                            </span>
                                        <?php elseif ($qty <= 0): ?>
                                            <span class="badge text-bg-danger product-card-status-badge">Out of Stock</span>
                                        <?php elseif ($qty <= $low_stock_threshold): ?>
                                            <span class="badge text-bg-warning product-card-status-badge">Only <?= $qty ?> Left</span>
                                        <?php endif; ?>

                                        <?php if ($photo_cnt > 1): ?>
                                            <span class="product-card-photo-count">
                                                <i class="bi bi-images me-1" aria-hidden="true"></i><?= $photo_cnt ?>
                                            </span>
                                        <?php endif; ?>
                                    </a>

                                    <div class="p-3 d-flex flex-column flex-grow-1">
                                        <span class="small text-muted mb-1">
                                            <?= htmlspecialchars($item['category'], ENT_QUOTES, 'UTF-8') ?> &middot; <?= htmlspecialchars($item['size'], ENT_QUOTES, 'UTF-8') ?>
                                        </span>
                                        <h3 class="h6 fw-bold mb-1 product-title-clamp">
                                            <a href="product.php?id=<?= $pid ?>" class="text-dark text-decoration-none stretched-link">
                                                <?= htmlspecialchars($item['product_name'], ENT_QUOTES, 'UTF-8') ?>
                                            </a>
                                        </h3>
                                        <p class="small text-muted mb-2"><?= htmlspecialchars($item['color'], ENT_QUOTES, 'UTF-8') ?></p>

                                        <div class="d-flex align-items-baseline gap-2 mt-auto pt-2 border-top">
                                            <span class="product-card-price<?= $disc_pct > 0 ? ' text-danger' : '' ?>">
                                                <?= htmlspecialchars(formatPKR($net_p), ENT_QUOTES, 'UTF-8') ?>
                                            </span>
                                            <?php if ($disc_pct > 0): ?>
                                                <del class="small text-muted stat-value"><?= htmlspecialchars(formatPKR($orig_p), ENT_QUOTES, 'UTF-8') ?></del>
                                            <?php endif; ?>
                                        </div>
                                    </div>
                                </article>
                            </div>
                        <?php endforeach; ?>
                    </div>

                    <!-- Clean Pagination Controls -->
                    <?php if ($total_pages > 1): ?>
                        <nav class="mt-5 d-flex justify-content-center" aria-label="Catalog pagination">
                            <ul class="pagination mb-0">
                                <li class="page-item<?= $page_num <= 1 ? ' disabled' : '' ?>">
                                    <a class="page-link" href="<?= htmlspecialchars(buildStoreUrl($active_params, ['page' => max(1, $page_num - 1)]), ENT_QUOTES, 'UTF-8') ?>">
                                        Previous
                                    </a>
                                </li>
                                <?php for ($p = 1; $p <= $total_pages; $p++): ?>
                                    <li class="page-item<?= $p === $page_num ? ' active' : '' ?>">
                                        <a class="page-link" href="<?= htmlspecialchars(buildStoreUrl($active_params, ['page' => $p]), ENT_QUOTES, 'UTF-8') ?>"<?= $p === $page_num ? ' aria-current="page"' : '' ?>>
                                            <?= $p ?>
                                        </a>
                                    </li>
                                <?php endfor; ?>
                                <li class="page-item<?= $page_num >= $total_pages ? ' disabled' : '' ?>">
                                    <a class="page-link" href="<?= htmlspecialchars(buildStoreUrl($active_params, ['page' => min($total_pages, $page_num + 1)]), ENT_QUOTES, 'UTF-8') ?>">
                                        Next
                                    </a>
                                </li>
                            </ul>
                        </nav>
                    <?php endif; ?>
                <?php endif; ?>
            </section>

            <!-- Compact 4-Item Pakistan Retail Trust Strip -->
            <section class="trust-strip py-4" aria-label="Store promises">
                <div class="row g-3 text-center text-md-start">
                    <div class="col-6 col-md-3">
                        <div class="d-flex flex-column flex-md-row align-items-center gap-2">
                            <i class="bi bi-truck fs-4 text-primary" aria-hidden="true"></i>
                            <div class="small">
                                <strong class="d-block">COD Nationwide</strong>
                                <span class="text-muted">All Pakistan delivery</span>
                            </div>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="d-flex flex-column flex-md-row align-items-center gap-2">
                            <i class="bi bi-check-circle fs-4 text-primary" aria-hidden="true"></i>
                            <div class="small">
                                <strong class="d-block">Authentic Fabrics</strong>
                                <span class="text-muted">Bridal, Lawn &amp; Boski</span>
                            </div>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="d-flex flex-column flex-md-row align-items-center gap-2">
                            <i class="bi bi-arrow-repeat fs-4 text-primary" aria-hidden="true"></i>
                            <div class="small">
                                <strong class="d-block">7-Day Exchange</strong>
                                <span class="text-muted">Easy size swap</span>
                            </div>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="d-flex flex-column flex-md-row align-items-center gap-2">
                            <i class="bi bi-shop fs-4 text-primary" aria-hidden="true"></i>
                            <div class="small">
                                <strong class="d-block">Liberty Market</strong>
                                <span class="text-muted">Gulberg III, Lahore</span>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </div>

        <!-- Clean Right-Side Slide-Over Filter Drawer (Keeps Main Page Uncluttered!) -->
        <div
            class="offcanvas offcanvas-end"
            tabindex="-1"
            id="storeFilterDrawer"
            aria-labelledby="storeFilterDrawerLabel"
        >
            <div class="offcanvas-header border-bottom">
                <h2 class="offcanvas-title h6 fw-bold mb-0" id="storeFilterDrawerLabel">Filter Collection</h2>
                <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close filters"></button>
            </div>
            <div class="offcanvas-body">
                <form method="GET" action="store.php#catalog" class="d-grid gap-3">
                    <?php if ($sort !== 'newest'): ?>
                        <input type="hidden" name="sort" value="<?= htmlspecialchars($sort, ENT_QUOTES, 'UTF-8') ?>">
                    <?php endif; ?>

                    <div>
                        <label for="drawer-search" class="form-label small fw-semibold">Keyword</label>
                        <input type="search" id="drawer-search" name="search" class="form-control" placeholder="e.g., Bridal, Boski, Maroon" value="<?= htmlspecialchars($search, ENT_QUOTES, 'UTF-8') ?>">
                    </div>

                    <div>
                        <label for="drawer-category" class="form-label small fw-semibold">Category</label>
                        <select id="drawer-category" name="category" class="form-select">
                            <option value="">All Categories</option>
                            <?php foreach ($categories_list as $c_opt): ?>
                                <option value="<?= htmlspecialchars($c_opt['name'], ENT_QUOTES, 'UTF-8') ?>" <?= $category === $c_opt['name'] ? 'selected' : '' ?>>
                                    <?= htmlspecialchars($c_opt['name'] . ' (' . (int) $c_opt['product_count'] . ')', ENT_QUOTES, 'UTF-8') ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </div>

                    <div class="row g-2">
                        <div class="col-6">
                            <label for="drawer-size" class="form-label small fw-semibold">Size</label>
                            <select id="drawer-size" name="size" class="form-select">
                                <option value="">Any Size</option>
                                <?php foreach ($sizes_list as $sz_opt): ?>
                                    <option value="<?= htmlspecialchars($sz_opt, ENT_QUOTES, 'UTF-8') ?>" <?= $size === $sz_opt ? 'selected' : '' ?>>
                                        <?= htmlspecialchars($sz_opt, ENT_QUOTES, 'UTF-8') ?>
                                    </option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                        <div class="col-6">
                            <label for="drawer-color" class="form-label small fw-semibold">Color</label>
                            <select id="drawer-color" name="color" class="form-select">
                                <option value="">Any Color</option>
                                <?php foreach ($colors_list as $col_opt): ?>
                                    <option value="<?= htmlspecialchars($col_opt, ENT_QUOTES, 'UTF-8') ?>" <?= $color === $col_opt ? 'selected' : '' ?>>
                                        <?= htmlspecialchars($col_opt, ENT_QUOTES, 'UTF-8') ?>
                                    </option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                    </div>

                    <div class="row g-2">
                        <div class="col-6">
                            <label for="drawer-min" class="form-label small fw-semibold">Min Price (Rs.)</label>
                            <input type="number" id="drawer-min" name="min_price" min="0" step="500" class="form-control" placeholder="0" value="<?= $min_price_val !== null ? htmlspecialchars((string) $min_price_val, ENT_QUOTES, 'UTF-8') : '' ?>">
                        </div>
                        <div class="col-6">
                            <label for="drawer-max" class="form-label small fw-semibold">Max Price (Rs.)</label>
                            <input type="number" id="drawer-max" name="max_price" min="0" step="500" class="form-control" placeholder="Any" value="<?= $max_price_val !== null ? htmlspecialchars((string) $max_price_val, ENT_QUOTES, 'UTF-8') : '' ?>">
                        </div>
                    </div>

                    <div>
                        <label class="form-label small fw-semibold d-block">Quick Budget (PKR)</label>
                        <div class="d-flex flex-wrap gap-2">
                            <a href="<?= htmlspecialchars(buildStoreUrl($active_params, ['min_price' => '', 'max_price' => '5000']), ENT_QUOTES, 'UTF-8') ?>" class="filter-pill">Under Rs. 5,000</a>
                            <a href="<?= htmlspecialchars(buildStoreUrl($active_params, ['min_price' => '5000', 'max_price' => '15000']), ENT_QUOTES, 'UTF-8') ?>" class="filter-pill">Rs. 5k &ndash; 15k</a>
                            <a href="<?= htmlspecialchars(buildStoreUrl($active_params, ['min_price' => '30000', 'max_price' => '']), ENT_QUOTES, 'UTF-8') ?>" class="filter-pill">Rs. 30,000+</a>
                        </div>
                    </div>

                    <div>
                        <label for="drawer-avail" class="form-label small fw-semibold">Deals &amp; Stock</label>
                        <select id="drawer-avail" name="availability" class="form-select">
                            <option value="all" <?= $availability === 'all' ? 'selected' : '' ?>>All Items</option>
                            <option value="on_sale" <?= $availability === 'on_sale' ? 'selected' : '' ?>>On Sale (% OFF)</option>
                            <option value="in_stock" <?= $availability === 'in_stock' ? 'selected' : '' ?>>In Stock Only</option>
                            <option value="low" <?= $availability === 'low' ? 'selected' : '' ?>>Limited Stock</option>
                        </select>
                    </div>

                    <div class="d-grid gap-2 pt-2">
                        <button type="submit" class="btn btn-primary">Apply Filters</button>
                        <?php if ($has_filters): ?>
                            <a href="store.php#catalog" class="btn btn-outline-secondary">Reset All</a>
                        <?php endif; ?>
                    </div>
                </form>
            </div>
        </div>
    </main>

    <!-- Clean Deep-Navy Pakistan Footer -->
    <footer class="app-footer mt-auto pt-4 pb-3 px-3">
        <div class="container">
            <div class="row g-4 pb-3">
                <div class="col-12 col-md-4">
                    <div class="d-flex align-items-center gap-2 mb-2">
                        <span class="brand-icon-box" style="width: 32px; height: 32px; font-size: 0.95rem;" aria-hidden="true">
                            <i class="bi bi-bag-check-fill"></i>
                        </span>
                        <span class="fs-5 fw-bold text-white">Style<span style="color: #f87171;">Stock</span> Pakistan</span>
                    </div>
                    <p class="small mb-0" style="color: #cbd5e1;">
                        Bridal dresses, festive formals, 3-piece lawn, and men&rsquo;s ethnic wear in PKR.
                    </p>
                </div>

                <div class="col-6 col-md-4">
                    <h2 class="app-footer-heading">Shop</h2>
                    <ul class="list-unstyled mb-0">
                        <li><a class="app-footer-link" href="store.php?category=Bridal+Dresses#catalog">Bridal Dresses</a></li>
                        <li><a class="app-footer-link" href="store.php?category=Lawn+%26+Pret#catalog">Lawn &amp; Pret</a></li>
                        <li><a class="app-footer-link" href="store.php?category=Shalwar+Kameez#catalog">Shalwar Kameez</a></li>
                        <li><a class="app-footer-link text-warning" href="store.php?availability=on_sale#catalog">11.11 Sale (30% OFF)</a></li>
                    </ul>
                </div>

                <div class="col-6 col-md-4">
                    <h2 class="app-footer-heading">Lahore Boutique</h2>
                    <ul class="list-unstyled small mb-0" style="color: #cbd5e1;">
                        <li class="py-1"><i class="bi bi-geo-alt me-2"></i>Liberty Market, Gulberg III, Lahore</li>
                        <li class="py-1"><i class="bi bi-whatsapp me-2"></i>+92 300 4128910 &middot; 11 AM &ndash; 11 PM</li>
                        <li class="pt-1"><a class="app-footer-link" href="index.php"><i class="bi bi-person-lock me-1"></i>Shopkeeper Panel</a></li>
                    </ul>
                </div>
            </div>

            <div class="app-footer-bottom pt-3 d-flex justify-content-between align-items-center gap-2">
                <span>&copy; <?= htmlspecialchars(date('Y'), ENT_QUOTES, 'UTF-8') ?> StyleStock Pakistan</span>
                <button type="button" id="scrollTopBtn" class="scroll-top-btn" aria-label="Scroll back to top" title="Back to top">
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
