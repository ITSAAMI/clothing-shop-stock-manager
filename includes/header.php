<?php
/**
 * Reusable Clean Single-Row Shopkeeper Header
 * Streamlined white sticky navbar with global product search, low-stock bell,
 * public storefront link, signed-in profile indicator, and Add Product action.
 */

$page_title     = $page_title ?? 'StyleStock Pakistan — Inventory Manager';
$header_alerts  = isset($conn) && function_exists('getAlertSummaryCounts')
    ? getAlertSummaryCounts($conn)
    : ['threshold' => 5, 'low_count' => 0, 'out_count' => 0, 'total_alerts' => 0];
$global_search  = trim((string) ($_GET['search'] ?? ''));
$signed_in_user = function_exists('getCurrentShopkeeper') ? getCurrentShopkeeper() : null;
$header_csrf    = (string) ($_SESSION['csrf_token'] ?? '');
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
<body class="app-shell d-flex flex-column min-vh-100">
    <a class="visually-hidden-focusable position-absolute top-0 start-0 m-2 btn btn-primary z-3" href="#main-content">
        Skip to main content
    </a>

    <!-- Clean Single-Row Sticky Shopkeeper Navbar -->
    <header class="sticky-top app-header py-2 px-3">
        <div class="container-fluid px-0">
            <div class="d-flex align-items-center justify-content-between gap-3">
                <!-- Left: Mobile Drawer Toggle + Clean Brand -->
                <div class="d-flex align-items-center gap-2">
                    <button
                        type="button"
                        class="btn btn-light border d-lg-none d-inline-flex align-items-center justify-content-center"
                        style="width: 42px; height: 42px;"
                        data-bs-toggle="offcanvas"
                        data-bs-target="#mobileSidebar"
                        aria-controls="mobileSidebar"
                        aria-label="Open navigation menu"
                    >
                        <i class="bi bi-list fs-5" aria-hidden="true"></i>
                    </button>

                    <a class="brand-wordmark" href="index.php">
                        <span class="brand-icon-box" aria-hidden="true">
                            <i class="bi bi-bag-check-fill"></i>
                        </span>
                        <span>
                            <span class="brand-title-main">
                                Style<span class="brand-title-accent">Stock</span>
                            </span>
                            <span class="brand-tagline d-none d-sm-block">Pakistan Store Manager</span>
                        </span>
                    </a>
                </div>

                <!-- Center: Clean Compact Global Search -->
                <div class="header-search-form flex-grow-1 d-none d-md-block">
                    <search>
                        <form method="GET" action="products.php" class="header-search-group" aria-label="Search inventory">
                            <label for="header-global-search" class="visually-hidden">Search products</label>
                            <span class="header-search-icon" aria-hidden="true">
                                <i class="bi bi-search"></i>
                            </span>
                            <input
                                type="search"
                                id="header-global-search"
                                name="search"
                                class="form-control header-search-input"
                                placeholder="Search products, bridal wear, colors, sizes..."
                                value="<?= htmlspecialchars($global_search, ENT_QUOTES, 'UTF-8') ?>"
                                autocorrect="off"
                                spellcheck="false"
                                enterkeyhint="search"
                            >
                            <button type="submit" class="header-search-btn">Search</button>
                        </form>
                    </search>
                </div>

                <!-- Right: Store Link, Alert Bell, Add Product & Account -->
                <div class="d-flex align-items-center gap-2">
                    <a
                        href="store.php"
                        class="btn btn-light border btn-sm d-none d-xl-inline-flex align-items-center gap-1 px-3"
                        style="min-height: 42px;"
                        title="Open Public Storefront"
                    >
                        <i class="bi bi-shop text-primary" aria-hidden="true"></i>
                        <span>Storefront</span>
                    </a>

                    <a
                        href="low_stock.php"
                        class="header-alert-btn"
                        aria-label="Low stock alerts (<?= (int) $header_alerts['total_alerts'] ?> items need attention)"
                        title="Low Stock Alerts"
                    >
                        <i class="bi bi-bell fs-5" aria-hidden="true"></i>
                        <?php if ((int) $header_alerts['total_alerts'] > 0): ?>
                            <span class="header-alert-count" aria-hidden="true">
                                <?= (int) $header_alerts['total_alerts'] > 99 ? '99+' : (int) $header_alerts['total_alerts'] ?>
                            </span>
                        <?php endif; ?>
                    </a>

                    <a href="add_product.php" class="btn btn-primary btn-sm d-inline-flex align-items-center gap-1 px-3" style="min-height: 42px;">
                        <i class="bi bi-plus-lg" aria-hidden="true"></i>
                        <span class="d-none d-sm-inline">Add Product</span>
                    </a>

                    <?php if ($signed_in_user !== null): ?>
                        <span class="d-none d-xxl-inline-flex align-items-center gap-1 small text-muted px-2">
                            <i class="bi bi-person-circle" aria-hidden="true"></i>
                            <?= htmlspecialchars($signed_in_user['full_name'], ENT_QUOTES, 'UTF-8') ?>
                        </span>
                        <form method="POST" action="logout.php" class="d-none d-md-inline">
                            <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($header_csrf, ENT_QUOTES, 'UTF-8') ?>">
                            <button
                                type="submit"
                                class="btn btn-outline-secondary btn-sm d-inline-flex align-items-center gap-1"
                                style="min-height: 42px;"
                                title="Sign Out"
                            >
                                <i class="bi bi-box-arrow-right" aria-hidden="true"></i>
                                <span class="d-none d-xl-inline">Sign Out</span>
                            </button>
                        </form>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </header>

    <!-- Page Body Wrapper (Sidebar + Main Content sit side by side on desktop) -->
    <div class="app-body d-flex flex-grow-1">
