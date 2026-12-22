<?php
/**
 * Step 5: View Products Page
 * Fetches clothing products from MySQL using prepared statements,
 * displays them in a responsive Bootstrap 5 table, supports basic search,
 * and shows clear stock status badges.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';
require_once __DIR__ . '/includes/upload_helper.php';

$page_title  = 'Products List — Clothing Stock Manager';
$active_page = 'products';

// Create a CSRF security token for destructive actions (such as deleting a product)
if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}

// Read and clear any one-time flash messages (after editing or deleting a product)
$success_message = '';
if (!empty($_SESSION['flash_success'])) {
    $success_message = (string) $_SESSION['flash_success'];
    unset($_SESSION['flash_success']);
}

$error_message = '';
if (!empty($_SESSION['flash_error'])) {
    $error_message = (string) $_SESSION['flash_error'];
    unset($_SESSION['flash_error']);
}

// Read and trim optional search, category, size, color, stock status, sort, and view mode values
$search          = trim((string) ($_GET['search'] ?? ''));
$filter_category = trim((string) ($_GET['category'] ?? ''));
$filter_size     = trim((string) ($_GET['size'] ?? ''));
$filter_color    = trim((string) ($_GET['color'] ?? ''));
$filter_status   = strtolower(trim((string) ($_GET['status'] ?? '')));
$sort_by         = strtolower(trim((string) ($_GET['sort'] ?? 'newest')));
$view_mode       = ($_GET['view'] ?? 'table') === 'cards' ? 'cards' : 'table';

if (!in_array($filter_status, ['', 'in_stock', 'low_stock', 'out_of_stock', 'on_sale', 'active', 'inactive'], true)) {
    $filter_status = '';
}
if (!in_array($sort_by, ['newest', 'name_asc', 'price_asc', 'price_desc', 'stock_asc', 'stock_desc'], true)) {
    $sort_by = 'newest';
}

$active_filters = [
    'search'   => $search,
    'category' => $filter_category,
    'size'     => $filter_size,
    'color'    => $filter_color,
    'status'   => $filter_status,
    'sort'     => $sort_by !== 'newest' ? $sort_by : '',
    'view'     => $view_mode === 'cards' ? 'cards' : '',
];

$has_filters = ($search !== '' || $filter_category !== '' || $filter_size !== '' || $filter_color !== '' || $filter_status !== '' || $sort_by !== 'newest');

/**
 * Helper to build a URL for products.php preserving active filters & view mode.
 */
function buildProductsUrl(array $current, array $overrides = []): string
{
    $merged = array_merge($current, $overrides);
    $params = [];
    foreach ($merged as $k => $v) {
        if ($v !== '' && $v !== null) {
            $params[$k] = $v;
        }
    }
    return 'products.php' . ($params !== [] ? '?' . http_build_query($params) : '');
}

$products            = [];
$categories_list     = getProductCategories($conn);
$gallery_counts      = getProductGalleryCounts($conn);
$sizes_list          = [];
$colors_list         = [];
$query_error         = $db_error;
$low_stock_threshold = getLowStockThreshold($conn);

/**
 * Returns the label, Bootstrap badge color, row highlight class, and icon for a stock quantity.
 * Uses the shop's configurable minimum stock level from the `settings` table.
 */
function getStockStatus(int $quantity, int $threshold): array
{
    if ($quantity <= 0) {
        return [
            'label'     => 'Out of Stock',
            'class'     => 'text-bg-danger',
            'row_class' => 'table-danger',
            'icon'      => 'bi-x-circle-fill',
        ];
    }

    if ($quantity <= $threshold) {
        return [
            'label'     => 'Low Stock',
            'class'     => 'text-bg-warning',
            'row_class' => 'table-warning',
            'icon'      => 'bi-exclamation-triangle-fill',
        ];
    }

    return [
        'label'     => 'In Stock',
        'class'     => 'text-bg-success',
        'row_class' => '',
        'icon'      => 'bi-check-circle-fill',
    ];
}

if ($conn instanceof mysqli) {
    try {
        // Distinct sizes & colors for filter dropdowns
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

        if ($filter_category !== '') {
            $conditions[]  = 'category = ?';
            $bind_types   .= 's';
            $bind_params[] = $filter_category;
        }

        if ($filter_size !== '') {
            $conditions[]  = 'size = ?';
            $bind_types   .= 's';
            $bind_params[] = $filter_size;
        }

        if ($filter_color !== '') {
            $conditions[]  = 'color = ?';
            $bind_types   .= 's';
            $bind_params[] = $filter_color;
        }

        if ($filter_status === 'out_of_stock') {
            $conditions[] = 'quantity = 0';
        } elseif ($filter_status === 'low_stock') {
            $conditions[]  = 'quantity > 0 AND quantity <= ?';
            $bind_types   .= 'i';
            $bind_params[] = $low_stock_threshold;
        } elseif ($filter_status === 'in_stock') {
            $conditions[]  = 'quantity > ?';
            $bind_types   .= 'i';
            $bind_params[] = $low_stock_threshold;
        } elseif ($filter_status === 'on_sale') {
            $conditions[] = 'discount_percent > 0';
        } elseif ($filter_status === 'active') {
            $conditions[] = 'is_active = 1';
        } elseif ($filter_status === 'inactive') {
            $conditions[] = 'is_active = 0';
        }

        $where_sql = count($conditions) > 0 ? 'WHERE ' . implode(' AND ', $conditions) : '';
        $order_sql = match ($sort_by) {
            'name_asc'   => 'ORDER BY product_name ASC',
            'price_asc'  => 'ORDER BY selling_price ASC, product_name ASC',
            'price_desc' => 'ORDER BY selling_price DESC, product_name ASC',
            'stock_asc'  => 'ORDER BY quantity ASC, product_name ASC',
            'stock_desc' => 'ORDER BY quantity DESC, product_name ASC',
            default      => 'ORDER BY created_at DESC, id DESC',
        };

        $sql = "
            SELECT id, product_name, category, size, color, purchase_price, selling_price, discount_percent, quantity, is_active, image_path, created_at
            FROM products
            {$where_sql}
            {$order_sql}
        ";

        $stmt = $conn->prepare($sql);
        if ($bind_types !== '') {
            $stmt->bind_param($bind_types, ...$bind_params);
        }
        $stmt->execute();
        $products = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $stmt->close();
    } catch (mysqli_sql_exception $e) {
        $query_error = 'Could not load products right now. Please refresh and try again.';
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
                <h1 class="h3 fw-bold mb-1">Products List</h1>
                <p class="text-muted mb-0">Browse your clothing inventory, search items, and monitor stock levels.</p>
            </div>
            <a href="add_product.php" class="btn btn-primary">
                <i class="bi bi-plus-circle me-1" aria-hidden="true"></i>
                Add Product
            </a>
        </div>

        <?php if ($success_message !== ''): ?>
            <div class="alert alert-success alert-dismissible fade show" role="status">
                <i class="bi bi-check-circle-fill me-2" aria-hidden="true"></i>
                <?= htmlspecialchars($success_message, ENT_QUOTES, 'UTF-8') ?>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close message"></button>
            </div>
        <?php endif; ?>

        <?php if ($error_message !== ''): ?>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="bi bi-exclamation-octagon-fill me-2" aria-hidden="true"></i>
                <?= htmlspecialchars($error_message, ENT_QUOTES, 'UTF-8') ?>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close error message"></button>
            </div>
        <?php endif; ?>

        <?php if ($query_error !== ''): ?>
            <div class="alert alert-danger" role="alert">
                <i class="bi bi-exclamation-octagon-fill me-2" aria-hidden="true"></i>
                <?= htmlspecialchars($query_error, ENT_QUOTES, 'UTF-8') ?>
            </div>
        <?php endif; ?>

        <!-- Multi-Filter & Search Card -->
        <div class="card mb-4">
            <div class="card-body">
                <search>
                    <form method="GET" action="products.php" class="row g-2 align-items-end">
                        <?php if ($view_mode === 'cards'): ?>
                            <input type="hidden" name="view" value="cards">
                        <?php endif; ?>
                        <div class="col-12 col-md-6 col-xl-3">
                            <label for="search" class="form-label small fw-semibold mb-1">Search Products</label>
                            <input
                                type="search"
                                id="search"
                                name="search"
                                class="form-control"
                                placeholder="Name, category, color, size..."
                                value="<?= htmlspecialchars($search, ENT_QUOTES, 'UTF-8') ?>"
                                autocorrect="off"
                                spellcheck="false"
                                enterkeyhint="search"
                            >
                        </div>
                        <div class="col-6 col-md-3 col-xl-2">
                            <label for="category" class="form-label small fw-semibold mb-1">Category</label>
                            <select id="category" name="category" class="form-select">
                                <option value="">All Categories</option>
                                <?php foreach ($categories_list as $cat_opt): ?>
                                    <option
                                        value="<?= htmlspecialchars($cat_opt, ENT_QUOTES, 'UTF-8') ?>"
                                        <?= $filter_category === $cat_opt ? 'selected' : '' ?>
                                    >
                                        <?= htmlspecialchars($cat_opt, ENT_QUOTES, 'UTF-8') ?>
                                    </option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                        <div class="col-6 col-md-3 col-xl-1">
                            <label for="size" class="form-label small fw-semibold mb-1">Size</label>
                            <select id="size" name="size" class="form-select">
                                <option value="">Any</option>
                                <?php foreach ($sizes_list as $sz_opt): ?>
                                    <option
                                        value="<?= htmlspecialchars($sz_opt, ENT_QUOTES, 'UTF-8') ?>"
                                        <?= $filter_size === $sz_opt ? 'selected' : '' ?>
                                    >
                                        <?= htmlspecialchars($sz_opt, ENT_QUOTES, 'UTF-8') ?>
                                    </option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                        <div class="col-6 col-md-3 col-xl-2">
                            <label for="color" class="form-label small fw-semibold mb-1">Color</label>
                            <select id="color" name="color" class="form-select">
                                <option value="">Any Color</option>
                                <?php foreach ($colors_list as $col_opt): ?>
                                    <option
                                        value="<?= htmlspecialchars($col_opt, ENT_QUOTES, 'UTF-8') ?>"
                                        <?= $filter_color === $col_opt ? 'selected' : '' ?>
                                    >
                                        <?= htmlspecialchars($col_opt, ENT_QUOTES, 'UTF-8') ?>
                                    </option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                        <div class="col-6 col-md-3 col-xl-2">
                            <label for="status" class="form-label small fw-semibold mb-1">Stock / Offer</label>
                            <select id="status" name="status" class="form-select">
                                <option value="">All Items</option>
                                <option value="on_sale" <?= $filter_status === 'on_sale' ? 'selected' : '' ?>>On Sale (% OFF)</option>
                                <option value="in_stock" <?= $filter_status === 'in_stock' ? 'selected' : '' ?>>In Stock</option>
                                <option value="low_stock" <?= $filter_status === 'low_stock' ? 'selected' : '' ?>>Low Stock (&le; <?= (int) $low_stock_threshold ?>)</option>
                                <option value="out_of_stock" <?= $filter_status === 'out_of_stock' ? 'selected' : '' ?>>Out of Stock</option>
                                <option value="active" <?= $filter_status === 'active' ? 'selected' : '' ?>>Active (Visible)</option>
                                <option value="inactive" <?= $filter_status === 'inactive' ? 'selected' : '' ?>>Inactive (Hidden)</option>
                            </select>
                        </div>
                        <div class="col-12 col-md-6 col-xl-2">
                            <label for="sort" class="form-label small fw-semibold mb-1">Sort By</label>
                            <select id="sort" name="sort" class="form-select">
                                <option value="newest" <?= $sort_by === 'newest' ? 'selected' : '' ?>>Newest First</option>
                                <option value="name_asc" <?= $sort_by === 'name_asc' ? 'selected' : '' ?>>Name: A to Z</option>
                                <option value="price_asc" <?= $sort_by === 'price_asc' ? 'selected' : '' ?>>Price: Low to High</option>
                                <option value="price_desc" <?= $sort_by === 'price_desc' ? 'selected' : '' ?>>Price: High to Low</option>
                                <option value="stock_asc" <?= $sort_by === 'stock_asc' ? 'selected' : '' ?>>Stock: Low to High</option>
                                <option value="stock_desc" <?= $sort_by === 'stock_desc' ? 'selected' : '' ?>>Stock: High to Low</option>
                            </select>
                        </div>
                        <div class="col-12 d-flex flex-wrap justify-content-between align-items-center gap-2 pt-2 border-top mt-2">
                            <div class="d-flex flex-wrap align-items-center gap-2">
                                <?php if ($has_filters): ?>
                                    <span class="small text-muted fw-semibold">Active:</span>
                                    <?php if ($filter_category !== ''): ?>
                                        <a href="<?= htmlspecialchars(buildProductsUrl($active_filters, ['category' => '']), ENT_QUOTES, 'UTF-8') ?>" class="active-filter-chip">
                                            <?= htmlspecialchars($filter_category, ENT_QUOTES, 'UTF-8') ?> &times;
                                        </a>
                                    <?php endif; ?>
                                    <?php if ($filter_size !== ''): ?>
                                        <a href="<?= htmlspecialchars(buildProductsUrl($active_filters, ['size' => '']), ENT_QUOTES, 'UTF-8') ?>" class="active-filter-chip">
                                            Size <?= htmlspecialchars($filter_size, ENT_QUOTES, 'UTF-8') ?> &times;
                                        </a>
                                    <?php endif; ?>
                                    <?php if ($filter_color !== ''): ?>
                                        <a href="<?= htmlspecialchars(buildProductsUrl($active_filters, ['color' => '']), ENT_QUOTES, 'UTF-8') ?>" class="active-filter-chip">
                                            <?= htmlspecialchars($filter_color, ENT_QUOTES, 'UTF-8') ?> &times;
                                        </a>
                                    <?php endif; ?>
                                    <?php if ($filter_status !== ''): ?>
                                        <a href="<?= htmlspecialchars(buildProductsUrl($active_filters, ['status' => '']), ENT_QUOTES, 'UTF-8') ?>" class="active-filter-chip">
                                            <?= htmlspecialchars(ucwords(str_replace('_', ' ', $filter_status)), ENT_QUOTES, 'UTF-8') ?> &times;
                                        </a>
                                    <?php endif; ?>
                                <?php else: ?>
                                    <span class="small text-muted">Filter by category, size, color, stock status, or sort order.</span>
                                <?php endif; ?>
                            </div>
                            <div class="d-flex gap-2">
                                <?php if ($has_filters): ?>
                                    <a href="<?= htmlspecialchars(buildProductsUrl(['view' => $view_mode === 'cards' ? 'cards' : '']), ENT_QUOTES, 'UTF-8') ?>" class="btn btn-outline-secondary btn-sm">Reset</a>
                                <?php endif; ?>
                                <button type="submit" class="btn btn-primary btn-sm px-4">
                                    <i class="bi bi-sliders me-1" aria-hidden="true"></i>Apply Filters
                                </button>
                            </div>
                        </div>
                    </form>
                </search>
            </div>
        </div>

        <!-- Products Table Card -->
        <div class="card">
            <div class="card-header bg-white py-3 d-flex flex-wrap justify-content-between align-items-center gap-2">
                <h2 class="h6 fw-bold mb-0">
                    <?php if ($filter_category !== '' && $search !== ''): ?>
                        <?= htmlspecialchars($filter_category, ENT_QUOTES, 'UTF-8') ?> matching &ldquo;<?= htmlspecialchars($search, ENT_QUOTES, 'UTF-8') ?>&rdquo;
                    <?php elseif ($filter_category !== ''): ?>
                        Category: <?= htmlspecialchars($filter_category, ENT_QUOTES, 'UTF-8') ?>
                    <?php elseif ($search !== ''): ?>
                        Search Results for &ldquo;<?= htmlspecialchars($search, ENT_QUOTES, 'UTF-8') ?>&rdquo;
                    <?php else: ?>
                        All Clothing Products
                    <?php endif; ?>
                </h2>
                <div class="d-flex flex-wrap align-items-center gap-2">
                    <div class="btn-group btn-group-sm" role="group" aria-label="Switch catalog view">
                        <a
                            href="<?= htmlspecialchars(buildProductsUrl($active_filters, ['view' => '']), ENT_QUOTES, 'UTF-8') ?>"
                            class="btn <?= $view_mode === 'table' ? 'btn-primary' : 'btn-outline-secondary' ?>"
                            <?= $view_mode === 'table' ? 'aria-current="page"' : '' ?>
                        >
                            <i class="bi bi-table me-1" aria-hidden="true"></i>Table
                        </a>
                        <a
                            href="<?= htmlspecialchars(buildProductsUrl($active_filters, ['view' => 'cards']), ENT_QUOTES, 'UTF-8') ?>"
                            class="btn <?= $view_mode === 'cards' ? 'btn-primary' : 'btn-outline-secondary' ?>"
                            <?= $view_mode === 'cards' ? 'aria-current="page"' : '' ?>
                        >
                            <i class="bi bi-grid-3x3-gap me-1" aria-hidden="true"></i>Cards
                        </a>
                    </div>
                    <a
                        href="low_stock.php"
                        class="badge text-bg-warning text-decoration-none"
                        title="Click to configure minimum stock level"
                    >
                        Low Stock Alert: &le; <?= number_format($low_stock_threshold) ?>
                    </a>
                    <span class="badge text-bg-light border stat-value">
                        <?= number_format(count($products)) ?> item<?= count($products) === 1 ? '' : 's' ?>
                    </span>
                </div>
            </div>

            <div class="card-body p-0">
                <?php if (count($products) === 0): ?>
                    <div class="text-center py-5 px-3">
                        <i class="bi bi-box-seam fs-1 text-secondary d-block mb-2" aria-hidden="true"></i>
                        <?php if ($has_filters): ?>
                            <h3 class="h6 fw-semibold mb-1">No matching products found</h3>
                            <p class="text-muted small mb-3">
                                Try adjusting your search keyword or selected category filter.
                            </p>
                            <a href="products.php" class="btn btn-outline-primary btn-sm">Show All Products</a>
                        <?php else: ?>
                            <h3 class="h6 fw-semibold mb-1">No products in stock yet</h3>
                            <p class="text-muted small mb-3">
                                Start building your clothing inventory by adding your first product.
                            </p>
                            <a href="add_product.php" class="btn btn-primary btn-sm">
                                <i class="bi bi-plus-circle me-1" aria-hidden="true"></i>
                                Add Your First Product
                            </a>
                        <?php endif; ?>
                    </div>
                <?php elseif ($view_mode === 'cards'): ?>
                    <div class="p-3 p-md-4">
                        <div class="row g-3">
                            <?php foreach ($products as $product): ?>
                                <?php
                                    $pid        = (int) $product['id'];
                                    $qty        = (int) $product['quantity'];
                                    $status     = getStockStatus($qty, $low_stock_threshold);
                                    $has_img    = productImageExists($product['image_path'] ?? null);
                                    $disc_pct   = (int) ($product['discount_percent'] ?? 0);
                                    $orig_price = (float) $product['selling_price'];
                                    $net_price  = getDiscountedPrice($orig_price, $disc_pct);
                                    $profit     = $net_price - (float) $product['purchase_price'];
                                    $photo_cnt  = ($has_img ? 1 : 0) + (int) ($gallery_counts[$pid] ?? 0);
                                ?>
                                <div class="col-12 col-sm-6 col-xl-4 col-xxl-3">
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

                                            <?php if ($disc_pct > 0): ?>
                                                <span class="badge bg-danger product-card-status-badge fw-bold">
                                                    <?= $disc_pct ?>% OFF
                                                </span>
                                            <?php else: ?>
                                                <span class="badge <?= $status['class'] ?> product-card-status-badge d-inline-flex align-items-center gap-1">
                                                    <i class="bi <?= $status['icon'] ?>" aria-hidden="true"></i>
                                                    <span><?= htmlspecialchars($status['label'], ENT_QUOTES, 'UTF-8') ?></span>
                                                </span>
                                            <?php endif; ?>
                                            <span class="product-card-size-badge">
                                                <?= htmlspecialchars($product['size'], ENT_QUOTES, 'UTF-8') ?>
                                            </span>
                                            <?php if ($photo_cnt > 1): ?>
                                                <span class="product-card-photo-count">
                                                    <i class="bi bi-images me-1" aria-hidden="true"></i><?= $photo_cnt ?>
                                                </span>
                                            <?php endif; ?>
                                        </div>

                                        <div class="p-3 d-flex flex-column flex-grow-1">
                                            <div class="d-flex justify-content-between align-items-center gap-1 mb-1">
                                                <span class="small text-primary fw-semibold">
                                                    <?= htmlspecialchars($product['category'], ENT_QUOTES, 'UTF-8') ?>
                                                </span>
                                                <?php if ($disc_pct > 0): ?>
                                                    <span class="badge <?= $status['class'] ?>"><?= htmlspecialchars($status['label'], ENT_QUOTES, 'UTF-8') ?></span>
                                                <?php endif; ?>
                                            </div>
                                            <h3 class="h6 fw-bold mb-1">
                                                <a href="product.php?id=<?= $pid ?>" class="text-dark text-decoration-none">
                                                    <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>
                                                </a>
                                            </h3>
                                            <p class="small text-muted mb-2">
                                                Color: <?= htmlspecialchars($product['color'], ENT_QUOTES, 'UTF-8') ?>
                                                &middot;
                                                <strong class="text-dark stat-value"><?= number_format($qty) ?></strong> in stock
                                            </p>

                                            <div class="d-flex justify-content-between align-items-baseline mt-auto pt-2 border-top">
                                                <div>
                                                    <span class="product-card-price<?= $disc_pct > 0 ? ' text-danger' : '' ?>">
                                                        <?= htmlspecialchars(formatPKR($net_price), ENT_QUOTES, 'UTF-8') ?>
                                                    </span>
                                                    <?php if ($disc_pct > 0): ?>
                                                        <del class="small text-muted ms-1 stat-value"><?= htmlspecialchars(formatPKR($orig_price), ENT_QUOTES, 'UTF-8') ?></del>
                                                    <?php endif; ?>
                                                </div>
                                                <span class="small text-muted stat-value">
                                                    Cost <?= htmlspecialchars(formatPKR((float) $product['purchase_price']), ENT_QUOTES, 'UTF-8') ?>
                                                    <?php if ($profit >= 0): ?>
                                                        &middot; <span class="text-success"><?= htmlspecialchars(formatPKR($profit, true), ENT_QUOTES, 'UTF-8') ?></span>
                                                    <?php endif; ?>
                                                </span>
                                            </div>

                                            <div class="d-flex flex-wrap align-items-center gap-1 mt-3">
                                                <a
                                                    href="product.php?id=<?= $pid ?>"
                                                    class="btn btn-sm btn-outline-secondary d-inline-flex align-items-center justify-content-center"
                                                    title="View Public Product Page"
                                                    aria-label="View public page for <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                >
                                                    <i class="bi bi-eye" aria-hidden="true"></i>
                                                </a>
                                                <a
                                                    href="add_stock.php?product_id=<?= $pid ?>"
                                                    class="btn btn-sm btn-outline-success flex-grow-1 d-inline-flex align-items-center justify-content-center gap-1 text-nowrap"
                                                    aria-label="Add stock for <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                >
                                                    <i class="bi bi-plus-lg" aria-hidden="true"></i> Stock
                                                </a>
                                                <?php if ($qty > 0): ?>
                                                    <a
                                                        href="reduce_stock.php?product_id=<?= $pid ?>"
                                                        class="btn btn-sm btn-outline-warning text-dark flex-grow-1 d-inline-flex align-items-center justify-content-center gap-1 text-nowrap"
                                                        aria-label="Reduce stock for <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                    >
                                                        <i class="bi bi-dash-lg" aria-hidden="true"></i> Stock
                                                    </a>
                                                <?php else: ?>
                                                    <button type="button" class="btn btn-sm btn-outline-secondary flex-grow-1 d-inline-flex align-items-center justify-content-center gap-1 text-nowrap" disabled title="Out of stock">
                                                        <i class="bi bi-dash-lg" aria-hidden="true"></i> Stock
                                                    </button>
                                                <?php endif; ?>
                                                <a
                                                    href="edit_product.php?id=<?= $pid ?>"
                                                    class="btn btn-sm btn-outline-primary d-inline-flex align-items-center justify-content-center"
                                                    aria-label="Edit <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                >
                                                    <i class="bi bi-pencil-square" aria-hidden="true"></i>
                                                </a>
                                                <button
                                                    type="button"
                                                    class="btn btn-sm btn-outline-danger d-inline-flex align-items-center justify-content-center"
                                                    data-bs-toggle="modal"
                                                    data-bs-target="#deleteConfirmModal"
                                                    data-product-id="<?= $pid ?>"
                                                    data-product-name="<?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                    data-product-details="<?= htmlspecialchars($product['size'] . ', ' . $product['color'], ENT_QUOTES, 'UTF-8') ?>"
                                                    aria-label="Delete <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                >
                                                    <i class="bi bi-trash" aria-hidden="true"></i>
                                                </button>
                                            </div>
                                        </div>
                                    </article>
                                </div>
                            <?php endforeach; ?>
                        </div>
                    </div>
                <?php else: ?>
                    <div
                        class="table-responsive"
                        tabindex="0"
                        role="region"
                        aria-labelledby="products-table-caption"
                    >
                        <table class="table table-hover align-middle mb-0">
                            <caption id="products-table-caption" class="visually-hidden">
                                Clothing shop products list with prices, stock quantities, and stock status
                            </caption>
                            <thead class="table-light">
                                <tr>
                                    <th scope="col">#</th>
                                    <th scope="col">Product</th>
                                    <th scope="col">Category</th>
                                    <th scope="col">Size</th>
                                    <th scope="col">Color</th>
                                    <th scope="col" class="text-end">Cost (PKR)</th>
                                    <th scope="col" class="text-end">Price &amp; Off</th>
                                    <th scope="col" class="text-end">Quantity</th>
                                    <th scope="col">Stock Status</th>
                                    <th scope="col">Added On</th>
                                    <th scope="col" class="text-end">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach ($products as $product): ?>
                                    <?php
                                        $pid        = (int) $product['id'];
                                        $qty        = (int) $product['quantity'];
                                        $status     = getStockStatus($qty, $low_stock_threshold);
                                        $has_img    = productImageExists($product['image_path'] ?? null);
                                        $disc_pct   = (int) ($product['discount_percent'] ?? 0);
                                        $orig_price = (float) $product['selling_price'];
                                        $net_price  = getDiscountedPrice($orig_price, $disc_pct);
                                        $photo_cnt  = ($has_img ? 1 : 0) + (int) ($gallery_counts[$pid] ?? 0);
                                        $is_active  = (int) ($product['is_active'] ?? 1) === 1;
                                        $added      = !empty($product['created_at'])
                                            ? date('d M Y', strtotime((string) $product['created_at']))
                                            : '—';
                                    ?>
                                    <tr<?= $status['row_class'] !== '' ? ' class="' . $status['row_class'] . '"' : '' ?>>
                                        <td class="text-muted stat-value"><?= $pid ?></td>
                                        <th scope="row" class="fw-semibold">
                                            <div class="d-flex align-items-center gap-2">
                                                <?php if ($has_img): ?>
                                                    <img
                                                        src="<?= htmlspecialchars((string) $product['image_path'], ENT_QUOTES, 'UTF-8') ?>"
                                                        alt="<?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                        class="product-thumb"
                                                        loading="lazy"
                                                    >
                                                <?php else: ?>
                                                    <span class="product-thumb-placeholder" aria-hidden="true">
                                                        <i class="bi bi-bag"></i>
                                                    </span>
                                                <?php endif; ?>
                                                <div>
                                                    <a href="product.php?id=<?= $pid ?>" class="text-dark text-decoration-none">
                                                        <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>
                                                    </a>
                                                    <?php if ($photo_cnt > 1): ?>
                                                        <div class="small text-muted fw-normal">
                                                            <i class="bi bi-images me-1" aria-hidden="true"></i><?= $photo_cnt ?> photos
                                                        </div>
                                                    <?php endif; ?>
                                                </div>
                                            </div>
                                        </th>
                                        <td><?= htmlspecialchars($product['category'], ENT_QUOTES, 'UTF-8') ?></td>
                                        <td>
                                            <span class="badge text-bg-light border">
                                                <?= htmlspecialchars($product['size'], ENT_QUOTES, 'UTF-8') ?>
                                            </span>
                                        </td>
                                        <td><?= htmlspecialchars($product['color'], ENT_QUOTES, 'UTF-8') ?></td>
                                        <td class="text-end stat-value text-nowrap"><?= htmlspecialchars(formatPKR((float) $product['purchase_price']), ENT_QUOTES, 'UTF-8') ?></td>
                                        <td class="text-end fw-semibold stat-value text-nowrap">
                                            <span class="<?= $disc_pct > 0 ? 'text-danger' : '' ?>">
                                                <?= htmlspecialchars(formatPKR($net_price), ENT_QUOTES, 'UTF-8') ?>
                                            </span>
                                            <?php if ($disc_pct > 0): ?>
                                                <div class="small fw-normal">
                                                    <del class="text-muted"><?= htmlspecialchars(formatPKR($orig_price), ENT_QUOTES, 'UTF-8') ?></del>
                                                    <span class="badge bg-danger ms-1"><?= $disc_pct ?>% OFF</span>
                                                </div>
                                            <?php endif; ?>
                                        </td>
                                        <td class="text-end fw-semibold stat-value"><?= number_format($qty) ?></td>
                                        <td>
                                            <span class="badge <?= $status['class'] ?> d-inline-flex align-items-center gap-1">
                                                <i class="bi <?= $status['icon'] ?>" aria-hidden="true"></i>
                                                <span><?= htmlspecialchars($status['label'], ENT_QUOTES, 'UTF-8') ?></span>
                                            </span>
                                            <?php if (!$is_active): ?>
                                                <span class="badge text-bg-secondary d-inline-flex align-items-center gap-1 mt-1">
                                                    <i class="bi bi-eye-slash" aria-hidden="true"></i>
                                                    <span>Inactive</span>
                                                </span>
                                            <?php endif; ?>
                                        </td>
                                        <td class="text-muted small text-nowrap"><?= htmlspecialchars($added, ENT_QUOTES, 'UTF-8') ?></td>
                                        <td class="text-end text-nowrap">
                                            <div class="d-inline-flex gap-1">
                                                <form method="POST" action="toggle_product_status.php" class="d-inline">
                                                    <input type="hidden" name="csrf_token" value="<?= htmlspecialchars((string) $_SESSION['csrf_token'], ENT_QUOTES, 'UTF-8') ?>">
                                                    <input type="hidden" name="product_id" value="<?= $pid ?>">
                                                    <input type="hidden" name="is_active" value="<?= $is_active ? '0' : '1' ?>">
                                                    <input type="hidden" name="return_to" value="<?= htmlspecialchars(buildProductsUrl($active_filters), ENT_QUOTES, 'UTF-8') ?>">
                                                    <button
                                                        type="submit"
                                                        class="btn btn-sm <?= $is_active ? 'btn-outline-secondary' : 'btn-outline-success' ?>"
                                                        title="<?= $is_active ? 'Deactivate (hide from storefront)' : 'Activate (show on storefront)' ?>"
                                                        aria-label="<?= $is_active ? 'Deactivate' : 'Activate' ?> <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                    >
                                                        <i class="bi <?= $is_active ? 'bi-toggle-on' : 'bi-toggle-off' ?>" aria-hidden="true"></i>
                                                    </button>
                                                </form>
                                                <a
                                                    href="product.php?id=<?= $pid ?>"
                                                    class="btn btn-sm btn-outline-secondary"
                                                    title="View Public Product Page"
                                                    aria-label="View public page for <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                >
                                                    <i class="bi bi-eye" aria-hidden="true"></i>
                                                </a>
                                                <a
                                                    href="add_stock.php?product_id=<?= $pid ?>"
                                                    class="btn btn-sm btn-outline-success"
                                                    aria-label="Add stock for <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                >
                                                    <i class="bi bi-plus-lg" aria-hidden="true"></i> Stock
                                                </a>
                                                <?php if ($qty > 0): ?>
                                                    <a
                                                        href="reduce_stock.php?product_id=<?= $pid ?>"
                                                        class="btn btn-sm btn-outline-warning text-dark"
                                                        aria-label="Reduce stock for <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                    >
                                                        <i class="bi bi-dash-lg" aria-hidden="true"></i> Stock
                                                    </a>
                                                <?php else: ?>
                                                    <button
                                                        type="button"
                                                        class="btn btn-sm btn-outline-secondary"
                                                        disabled
                                                        title="Out of stock"
                                                        aria-label="Cannot reduce stock for <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>, out of stock"
                                                    >
                                                        <i class="bi bi-dash-lg" aria-hidden="true"></i> Stock
                                                    </button>
                                                <?php endif; ?>
                                                <a
                                                    href="edit_product.php?id=<?= $pid ?>"
                                                    class="btn btn-sm btn-outline-primary"
                                                    aria-label="Edit <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                >
                                                    <i class="bi bi-pencil-square me-1" aria-hidden="true"></i>Edit
                                                </a>
                                                <button
                                                    type="button"
                                                    class="btn btn-sm btn-outline-danger"
                                                    data-bs-toggle="modal"
                                                    data-bs-target="#deleteConfirmModal"
                                                    data-product-id="<?= $pid ?>"
                                                    data-product-name="<?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                    data-product-details="<?= htmlspecialchars($product['size'] . ', ' . $product['color'], ENT_QUOTES, 'UTF-8') ?>"
                                                    aria-label="Delete <?= htmlspecialchars($product['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                >
                                                    <i class="bi bi-trash me-1" aria-hidden="true"></i>Delete
                                                </button>
                                            </div>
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

    <!-- Delete Confirmation Modal (Bootstrap 5) -->
    <div
        class="modal fade"
        id="deleteConfirmModal"
        tabindex="-1"
        aria-labelledby="deleteConfirmModalLabel"
        aria-hidden="true"
    >
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h2 class="modal-title h5 fw-bold text-danger mb-0" id="deleteConfirmModalLabel">
                        <i class="bi bi-exclamation-triangle-fill me-2" aria-hidden="true"></i>
                        Confirm Delete
                    </h2>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close dialog"></button>
                </div>
                <div class="modal-body">
                    <p class="mb-2">
                        Are you sure you want to permanently delete
                        <strong id="delete-product-summary">this product</strong>?
                    </p>
                    <p class="text-muted small mb-0">This action cannot be undone.</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" id="delete-cancel-btn" data-bs-dismiss="modal">
                        Cancel
                    </button>
                    <form method="POST" action="delete_product.php" class="d-inline">
                        <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($_SESSION['csrf_token'], ENT_QUOTES, 'UTF-8') ?>">
                        <input type="hidden" name="id" id="delete-product-id" value="">
                        <input type="hidden" name="search" value="<?= htmlspecialchars($search, ENT_QUOTES, 'UTF-8') ?>">
                        <input type="hidden" name="category" value="<?= htmlspecialchars($filter_category, ENT_QUOTES, 'UTF-8') ?>">
                        <input type="hidden" name="size" value="<?= htmlspecialchars($filter_size, ENT_QUOTES, 'UTF-8') ?>">
                        <input type="hidden" name="color" value="<?= htmlspecialchars($filter_color, ENT_QUOTES, 'UTF-8') ?>">
                        <input type="hidden" name="status" value="<?= htmlspecialchars($filter_status, ENT_QUOTES, 'UTF-8') ?>">
                        <input type="hidden" name="sort" value="<?= htmlspecialchars($sort_by !== 'newest' ? $sort_by : '', ENT_QUOTES, 'UTF-8') ?>">
                        <input type="hidden" name="view" value="<?= htmlspecialchars($view_mode, ENT_QUOTES, 'UTF-8') ?>">
                        <button type="submit" class="btn btn-danger">
                            <i class="bi bi-trash me-1" aria-hidden="true"></i>
                            Yes, Delete Product
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</main>

<?php include __DIR__ . '/includes/footer.php'; ?>
