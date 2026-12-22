<?php
/**
 * Public Customer Product Detail Page (Multi-Image Gallery & Discount Breakdown)
 * Displays full garment details in Pakistani Rupees (Rs.), interactive multi-photo
 * gallery viewer, per-product OFF discount & savings, live stock status,
 * WhatsApp/Liberty Market Lahore booking info, and related Pakistani styles.
 */

require_once __DIR__ . '/config/db.php';
require_once __DIR__ . '/includes/upload_helper.php';

$low_stock_threshold = getLowStockThreshold($conn);
$product_id          = filter_var($_GET['id'] ?? '', FILTER_VALIDATE_INT);

$product          = null;
$gallery          = [];
$related_products = [];
$page_error       = '';

if ($product_id !== false && $product_id > 0 && $conn instanceof mysqli) {
    try {
        // Strictly public columns only — never loads internal purchase_price
        $stmt = $conn->prepare("
            SELECT id, product_name, category, size, color, selling_price, discount_percent, quantity, image_path, created_at
            FROM products
            WHERE id = ? AND is_active = 1
            LIMIT 1
        ");
        $stmt->bind_param('i', $product_id);
        $stmt->execute();
        $product = $stmt->get_result()->fetch_assoc();
        $stmt->close();

        if ($product) {
            $gallery = getProductGallery($conn, (int) $product['id'], $product['image_path'] ?? null);

            $rel_stmt = $conn->prepare("
                SELECT id, product_name, category, size, color, selling_price, discount_percent, quantity, image_path
                FROM products
                WHERE category = ? AND id <> ? AND quantity > 0 AND is_active = 1
                ORDER BY (image_path IS NOT NULL AND image_path <> '') DESC, id DESC
                LIMIT 4
            ");
            $cat_name = (string) $product['category'];
            $pid      = (int) $product['id'];
            $rel_stmt->bind_param('si', $cat_name, $pid);
            $rel_stmt->execute();
            $related_products = $rel_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
            $rel_stmt->close();
        }
    } catch (mysqli_sql_exception $e) {
        $page_error = 'Could not load product details right now. Please try again.';
    }
}

$page_title = $product
    ? $product['product_name'] . ' — StyleStock Pakistan'
    : 'Product Details — StyleStock Pakistan';
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($page_title, ENT_QUOTES, 'UTF-8') ?></title>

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
    <!-- Vivid Red & Yellow Blinking 11.11 Urdu Top Strip -->
    <div class="sale-ticker-bar py-1 px-3">
        <div class="container d-flex flex-wrap justify-content-between align-items-center gap-2">
            <a href="store.php?availability=on_sale&amp;sort=discount_desc#catalog" class="sale-ticker-link d-inline-flex align-items-center gap-2">
                <span class="sale-blink-pill" dir="rtl">11.11 سیل</span>
                <span class="urdu-ios-text small" dir="rtl">11.11 میگا سیل — 30% تک رعایت · لبرٹی مارکیٹ لاہور · پورے پاکستان میں COD</span>
            </a>
            <a href="index.php" class="text-white-50 text-decoration-none small d-none d-md-inline">
                <i class="bi bi-person-lock me-1" aria-hidden="true"></i>Shopkeeper
            </a>
        </div>
    </div>

    <!-- Clean Single-Row White Navbar -->
    <header class="sticky-top store-navbar py-2 px-3">
        <div class="container d-flex align-items-center justify-content-between gap-3">
            <a class="brand-wordmark" href="store.php">
                <span class="brand-icon-box" aria-hidden="true">
                    <i class="bi bi-bag-check-fill"></i>
                </span>
                <span>
                    <span class="brand-title-main">
                        Style<span class="brand-title-accent">Stock</span>
                    </span>
                    <span class="brand-tagline">Pakistan Bridal &amp; Apparel</span>
                </span>
            </a>

            <div class="d-flex align-items-center gap-2">
                <a href="store.php#catalog" class="btn btn-light border btn-sm px-3" style="min-height: 40px;">
                    <i class="bi bi-arrow-left me-1" aria-hidden="true"></i>Back to Store
                </a>
                <a href="store.php?availability=on_sale#catalog" class="btn btn-danger btn-sm fw-bold px-3" style="min-height: 40px;">
                    11.11 Sale
                </a>
            </div>
        </div>
    </header>

    <main class="flex-grow-1 py-4">
        <div class="container">
            <?php if ($page_error !== ''): ?>
                <div class="alert alert-warning" role="alert"><?= htmlspecialchars($page_error, ENT_QUOTES, 'UTF-8') ?></div>
            <?php elseif (!$product): ?>
                <div class="card">
                    <div class="card-body text-center py-5">
                        <i class="bi bi-bag-x fs-1 text-secondary d-block mb-2" aria-hidden="true"></i>
                        <h1 class="h5 fw-bold mb-2">Product Not Found</h1>
                        <p class="text-muted small mb-3">This clothing item is no longer available in our store catalog.</p>
                        <a href="store.php#catalog" class="btn btn-primary btn-sm">Browse All Products</a>
                    </div>
                </div>
            <?php else: ?>
                <?php
                    $qty       = (int) $product['quantity'];
                    $orig      = (float) $product['selling_price'];
                    $disc_pct  = (int) ($product['discount_percent'] ?? 0);
                    $net_price = getDiscountedPrice($orig, $disc_pct);
                    $savings   = max(0, $orig - $net_price);
                    $is_out    = ($qty <= 0);
                    $is_low    = ($qty > 0 && $qty <= $low_stock_threshold);
                ?>

                <!-- Breadcrumb -->
                <nav aria-label="Breadcrumb" class="mb-3">
                    <ol class="breadcrumb small mb-0">
                        <li class="breadcrumb-item"><a href="store.php" class="text-decoration-none">Store</a></li>
                        <li class="breadcrumb-item">
                            <a href="store.php?category=<?= urlencode((string) $product['category']) ?>#catalog" class="text-decoration-none">
                                <?= htmlspecialchars($product['category'], ENT_QUOTES, 'UTF-8') ?>
                            </a>
                        </li>
                        <li class="breadcrumb-item active" aria-current="page">
                            <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>
                        </li>
                    </ol>
                </nav>

                <!-- Product Showcase Card (Interactive Multi-Image Gallery + Pricing & Booking) -->
                <div class="card mb-5">
                    <div class="card-body p-3 p-md-4 p-lg-5">
                        <div class="row g-4 g-lg-5 align-items-start">
                            <!-- Left: Multi-Image Interactive Gallery -->
                            <div class="col-12 col-lg-6">
                                <div class="pdp-gallery" id="pdpGallery">
                                    <div class="pdp-main-stage mb-3">
                                        <?php if (count($gallery) > 0): ?>
                                            <img
                                                id="pdp-main-img"
                                                src="<?= htmlspecialchars($gallery[0]['image_path'], ENT_QUOTES, 'UTF-8') ?>"
                                                alt="<?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                            >
                                            <?php if ($disc_pct > 0): ?>
                                                <span class="badge bg-danger pdp-off-badge fs-6 fw-bold">
                                                    <?= $disc_pct ?>% OFF
                                                </span>
                                            <?php endif; ?>
                                            <?php if (count($gallery) > 1): ?>
                                                <button type="button" class="pdp-nav-btn pdp-nav-btn--prev" id="pdpPrevBtn" aria-label="Previous product photo">
                                                    <i class="bi bi-chevron-left" aria-hidden="true"></i>
                                                </button>
                                                <button type="button" class="pdp-nav-btn pdp-nav-btn--next" id="pdpNextBtn" aria-label="Next product photo">
                                                    <i class="bi bi-chevron-right" aria-hidden="true"></i>
                                                </button>
                                                <span class="pdp-photo-counter stat-value" id="pdpCounter">1 / <?= count($gallery) ?></span>
                                            <?php endif; ?>
                                        <?php else: ?>
                                            <div class="product-card-media-placeholder" aria-hidden="true">
                                                <i class="bi bi-bag"></i>
                                                <span>Photo coming soon</span>
                                            </div>
                                        <?php endif; ?>
                                    </div>

                                    <?php if (count($gallery) > 1): ?>
                                        <div class="pdp-thumb-strip" role="list" aria-label="Product gallery thumbnails">
                                            <?php foreach ($gallery as $idx => $gItem): ?>
                                                <button
                                                    type="button"
                                                    class="pdp-thumb-btn<?= $idx === 0 ? ' active' : '' ?>"
                                                    data-gallery-index="<?= $idx ?>"
                                                    data-gallery-src="<?= htmlspecialchars($gItem['image_path'], ENT_QUOTES, 'UTF-8') ?>"
                                                    aria-label="View photo <?= $idx + 1 ?> of <?= count($gallery) ?>"
                                                    aria-pressed="<?= $idx === 0 ? 'true' : 'false' ?>"
                                                >
                                                    <img
                                                        src="<?= htmlspecialchars($gItem['image_path'], ENT_QUOTES, 'UTF-8') ?>"
                                                        alt="<?= htmlspecialchars($product['product_name'] . ' view ' . ($idx + 1), ENT_QUOTES, 'UTF-8') ?>"
                                                    >
                                                </button>
                                            <?php endforeach; ?>
                                        </div>
                                    <?php endif; ?>
                                </div>
                            </div>

                            <!-- Right: Product Info, PKR Pricing, Discount & Booking -->
                            <div class="col-12 col-lg-6">
                                <div class="d-flex flex-wrap align-items-center gap-2 mb-2">
                                    <span class="badge text-bg-light border text-primary fw-semibold">
                                        <?= htmlspecialchars($product['category'], ENT_QUOTES, 'UTF-8') ?>
                                    </span>
                                    <?php if ($is_out): ?>
                                        <span class="badge text-bg-danger">Out of Stock</span>
                                    <?php elseif ($is_low): ?>
                                        <span class="badge text-bg-warning">Only <?= $qty ?> Left in Store</span>
                                    <?php else: ?>
                                        <span class="badge text-bg-success">In Stock (<?= number_format($qty) ?> Available)</span>
                                    <?php endif; ?>
                                    <?php if (count($gallery) > 1): ?>
                                        <span class="badge text-bg-light border text-muted">
                                            <i class="bi bi-images me-1" aria-hidden="true"></i><?= count($gallery) ?> Photos
                                        </span>
                                    <?php endif; ?>
                                </div>

                                <h1 class="h2 fw-bold mb-3"><?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?></h1>

                                <!-- PKR Price & OFF Savings Block -->
                                <div class="pdp-price-box p-3 rounded-3 mb-4">
                                    <div class="d-flex flex-wrap align-items-baseline gap-2">
                                        <span class="display-6 fw-bold stat-value <?= $disc_pct > 0 ? 'text-danger' : 'text-dark' ?>">
                                            <?= htmlspecialchars(formatPKR($net_price), ENT_QUOTES, 'UTF-8') ?>
                                        </span>
                                        <?php if ($disc_pct > 0): ?>
                                            <del class="fs-5 text-muted stat-value">
                                                <?= htmlspecialchars(formatPKR($orig), ENT_QUOTES, 'UTF-8') ?>
                                            </del>
                                            <span class="badge bg-danger fw-bold"><?= $disc_pct ?>% OFF</span>
                                        <?php endif; ?>
                                    </div>
                                    <?php if ($disc_pct > 0 && $savings > 0): ?>
                                        <div class="small text-success fw-semibold mt-1 stat-value">
                                            <i class="bi bi-tag-fill me-1" aria-hidden="true"></i>
                                            You save <?= htmlspecialchars(formatPKR($savings), ENT_QUOTES, 'UTF-8') ?> on this item!
                                        </div>
                                    <?php endif; ?>
                                </div>

                                <!-- Garment Specs -->
                                <dl class="row mb-4">
                                    <dt class="col-4 text-muted">Size</dt>
                                    <dd class="col-8 fw-semibold">
                                        <span class="badge text-bg-light border px-3 py-2 fs-6">
                                            <?= htmlspecialchars($product['size'], ENT_QUOTES, 'UTF-8') ?>
                                        </span>
                                    </dd>

                                    <dt class="col-4 text-muted">Color</dt>
                                    <dd class="col-8 fw-semibold"><?= htmlspecialchars($product['color'], ENT_QUOTES, 'UTF-8') ?></dd>

                                    <dt class="col-4 text-muted">Category</dt>
                                    <dd class="col-8 fw-semibold"><?= htmlspecialchars($product['category'], ENT_QUOTES, 'UTF-8') ?></dd>

                                    <dt class="col-4 text-muted">Delivery</dt>
                                    <dd class="col-8">Cash on Delivery across Pakistan (2&ndash;4 working days) or Same-Day Liberty Market Pickup</dd>
                                </dl>

                                <!-- Pakistan WhatsApp / Call to Order CTA -->
                                <?php
                                    $wa_text = sprintf(
                                        'Assalam-o-Alaikum StyleStock Pakistan! I would like to inquire/order: %s (Size: %s, Color: %s, Price: %s).',
                                        $product['product_name'],
                                        $product['size'],
                                        $product['color'],
                                        formatPKR($net_price)
                                    );
                                    $wa_url = 'https://wa.me/923119899940?text=' . rawurlencode($wa_text);
                                ?>
                                <div class="d-flex flex-wrap gap-2 mb-4">
                                    <a
                                        href="<?= htmlspecialchars($wa_url, ENT_QUOTES, 'UTF-8') ?>"
                                        target="_blank"
                                        rel="noopener noreferrer"
                                        class="btn btn-success px-4 py-2 fw-semibold flex-grow-1"
                                    >
                                        <i class="bi bi-whatsapp me-2" aria-hidden="true"></i>Order on WhatsApp (0311-9899940)
                                    </a>
                                    <a href="tel:+923119899940" class="btn btn-outline-primary px-4 py-2 fw-semibold">
                                        <i class="bi bi-telephone me-1" aria-hidden="true"></i>Call Store
                                    </a>
                                </div>

                                <div class="ice-panel p-3 small">
                                    <div class="d-grid gap-2">
                                        <div><i class="bi bi-geo-alt-fill text-primary me-2" aria-hidden="true"></i><strong>Visit Flagship Boutique:</strong> Liberty Market, Gulberg III, Lahore (11 AM &ndash; 11 PM)</div>
                                        <div><i class="bi bi-truck text-primary me-2" aria-hidden="true"></i><strong>Nationwide COD:</strong> Lahore, Karachi, Islamabad, Rawalpindi, Faisalabad, Multan &amp; all major cities</div>
                                        <div><i class="bi bi-arrow-repeat text-primary me-2" aria-hidden="true"></i><strong>Easy Exchange:</strong> 7-day size &amp; color exchange at store or via courier</div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Related Products Section -->
                <?php if (count($related_products) > 0): ?>
                    <section class="mb-4" aria-label="Related clothing styles">
                        <div class="section-header-row">
                            <h2 class="section-title">More in <?= htmlspecialchars($product['category'], ENT_QUOTES, 'UTF-8') ?></h2>
                            <a href="store.php?category=<?= urlencode((string) $product['category']) ?>#catalog" class="section-view-all">
                                View all <i class="bi bi-chevron-right" aria-hidden="true"></i>
                            </a>
                        </div>
                        <div class="row g-3">
                            <?php foreach ($related_products as $rel): ?>
                                <?php
                                    $r_disc = (int) ($rel['discount_percent'] ?? 0);
                                    $r_orig = (float) $rel['selling_price'];
                                    $r_net  = getDiscountedPrice($r_orig, $r_disc);
                                    $r_img  = productImageExists($rel['image_path'] ?? null);
                                ?>
                                <div class="col-12 col-sm-6 col-lg-3">
                                    <article class="product-grid-card">
                                        <a href="product.php?id=<?= (int) $rel['id'] ?>" class="product-card-media text-decoration-none">
                                            <?php if ($r_img): ?>
                                                <img src="<?= htmlspecialchars((string) $rel['image_path'], ENT_QUOTES, 'UTF-8') ?>" alt="<?= htmlspecialchars($rel['product_name'], ENT_QUOTES, 'UTF-8') ?>" loading="lazy">
                                            <?php else: ?>
                                                <div class="product-card-media-placeholder" aria-hidden="true"><i class="bi bi-bag"></i></div>
                                            <?php endif; ?>
                                            <?php if ($r_disc > 0): ?>
                                                <span class="badge bg-danger product-card-status-badge fw-bold"><?= $r_disc ?>% OFF</span>
                                            <?php endif; ?>
                                            <span class="product-card-size-badge"><?= htmlspecialchars($rel['size'], ENT_QUOTES, 'UTF-8') ?></span>
                                        </a>
                                        <div class="p-3 d-flex flex-column flex-grow-1">
                                            <h3 class="h6 fw-bold mb-1">
                                                <a href="product.php?id=<?= (int) $rel['id'] ?>" class="text-dark text-decoration-none">
                                                    <?= htmlspecialchars($rel['product_name'], ENT_QUOTES, 'UTF-8') ?>
                                                </a>
                                            </h3>
                                            <p class="small text-muted mb-2"><?= htmlspecialchars($rel['color'], ENT_QUOTES, 'UTF-8') ?></p>
                                            <div class="d-flex justify-content-between align-items-baseline mt-auto pt-2 border-top">
                                                <span class="product-card-price<?= $r_disc > 0 ? ' text-danger' : '' ?>">
                                                    <?= htmlspecialchars(formatPKR($r_net), ENT_QUOTES, 'UTF-8') ?>
                                                </span>
                                                <?php if ($r_disc > 0): ?>
                                                    <del class="small text-muted stat-value"><?= htmlspecialchars(formatPKR($r_orig), ENT_QUOTES, 'UTF-8') ?></del>
                                                <?php endif; ?>
                                            </div>
                                        </div>
                                    </article>
                                </div>
                            <?php endforeach; ?>
                        </div>
                    </section>
                <?php endif; ?>
            <?php endif; ?>
        </div>
    </main>

    <!-- Deep-Navy Pakistan Footer with Developer Credit -->
    <footer class="app-footer mt-auto pt-4 pb-3 px-3">
        <div class="container">
            <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 pb-3">
                <div class="d-flex align-items-center gap-3">
                    <div class="dev-avatar-frame dev-avatar-frame--sm">
                        <img
                            src="assets/images/developer_amir.png"
                            alt="Syed Amir Hayat Kakahel — System Designer and Software Engineer"
                            loading="lazy"
                        >
                    </div>
                    <div>
                        <span class="dev-eyebrow">System Designer &amp; Software Engineer</span>
                        <div class="dev-name">Syed Amir Hayat Kakahel</div>
                    </div>
                </div>
                <div class="d-flex flex-wrap align-items-center gap-2">
                    <a href="https://wa.me/923119899940" target="_blank" rel="noopener noreferrer" class="dev-contact-pill">
                        <i class="bi bi-whatsapp" aria-hidden="true"></i>0311-9899940
                    </a>
                    <a href="store.php" class="app-footer-link ms-2">Storefront</a>
                    <a href="store.php?availability=on_sale#catalog" class="app-footer-link text-warning">11.11 Sale</a>
                    <a href="index.php" class="app-footer-link">Shopkeeper Panel</a>
                </div>
            </div>
            <div class="app-footer-bottom pt-2 small">
                &copy; <?= htmlspecialchars(date('Y'), ENT_QUOTES, 'UTF-8') ?> StyleStock Pakistan &mdash; Liberty Market, Gulberg III, Lahore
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
