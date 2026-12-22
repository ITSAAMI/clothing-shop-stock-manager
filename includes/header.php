<?php
/**
 * Reusable Header Layout (Phase 3 Retail Design Language)
 * Includes a thin top utility bar, crisp white main header with global search,
 * live low-stock alert badge, and responsive mobile drawer button.
 */

$page_title    = $page_title ?? 'StyleStock — Clothing Shop Stock Manager';
$header_alerts = isset($conn) && function_exists('getAlertSummaryCounts')
    ? getAlertSummaryCounts($conn)
    : ['threshold' => 5, 'low_count' => 0, 'out_count' => 0, 'total_alerts' => 0];
$global_search = trim((string) ($_GET['search'] ?? ''));
$signed_in_user = function_exists('getCurrentShopkeeper') ? getCurrentShopkeeper() : null;
$header_csrf    = (string) ($_SESSION['csrf_token'] ?? '');
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($page_title, ENT_QUOTES, 'UTF-8') ?></title>

    <!-- Google Font: Plus Jakarta Sans (with clean system-ui fallback) -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link
        href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap"
        rel="stylesheet"
    >
    <!-- Bootstrap 5 CSS -->
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
        crossorigin="anonymous"
    >
    <!-- Bootstrap Icons -->
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
        rel="stylesheet"
    >
    <!-- Custom Project Design System -->
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="d-flex flex-column min-vh-100">
    <a class="visually-hidden-focusable position-absolute top-0 start-0 m-2 btn btn-primary z-3" href="#main-content">
        Skip to main content
    </a>

    <!-- Thin Retail Utility Top Bar -->
    <div class="top-utility-bar py-1 px-3 d-none d-sm-block">
        <div class="container-fluid px-0 d-flex justify-content-between align-items-center gap-2">
            <div class="d-flex align-items-center gap-3">
                <span class="d-inline-flex align-items-center gap-1">
                    <span class="store-status-dot" aria-hidden="true"></span>
                    <span>StyleStock Store Online</span>
                </span>
                <a href="low_stock.php" class="top-utility-link">
                    Min Stock Level: &le; <?= number_format((int) $header_alerts['threshold']) ?> units
                </a>
            </div>
            <div class="d-flex align-items-center gap-3">
                <span>
                    <i class="bi bi-calendar3 me-1" aria-hidden="true"></i>
                    <?= htmlspecialchars(date('D, d M Y'), ENT_QUOTES, 'UTF-8') ?>
                </span>
                <a href="store.php" class="top-utility-link">
                    <i class="bi bi-shop me-1" aria-hidden="true"></i>Public Storefront
                </a>
                <?php if ($signed_in_user !== null): ?>
                    <span class="text-muted">
                        <i class="bi bi-person-circle me-1" aria-hidden="true"></i><?= htmlspecialchars($signed_in_user['full_name'], ENT_QUOTES, 'UTF-8') ?>
                    </span>
                    <form method="POST" action="logout.php" class="d-inline">
                        <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($header_csrf, ENT_QUOTES, 'UTF-8') ?>">
                        <button type="submit" class="btn btn-link p-0 top-utility-link border-0 align-baseline">
                            <i class="bi bi-box-arrow-right me-1" aria-hidden="true"></i>Sign Out
                        </button>
                    </form>
                <?php endif; ?>
            </div>
        </div>
    </div>

    <!-- Main White Retail Header -->
    <header class="sticky-top app-header py-2 px-3">
        <div class="container-fluid px-0">
            <div class="d-flex flex-wrap align-items-center justify-content-between gap-2 gap-lg-3">
                <!-- Left: Mobile Menu Button + Brand Wordmark -->
                <div class="d-flex align-items-center gap-2">
                    <button
                        type="button"
                        class="btn btn-outline-secondary d-lg-none d-inline-flex align-items-center justify-content-center"
                        style="min-width: 44px; min-height: 44px;"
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
                            <span class="brand-tagline">Clothing Stock Manager</span>
                        </span>
                    </a>
                </div>

                <!-- Center: Global Product Search Bar (Desktop/Tablet) -->
                <div class="header-search-form flex-grow-1 order-3 order-md-2 mt-1 mt-md-0">
                    <search>
                        <form method="GET" action="products.php" class="header-search-group" aria-label="Global product search">
                            <label for="header-global-search" class="visually-hidden">Search clothing products</label>
                            <span class="header-search-icon" aria-hidden="true">
                                <i class="bi bi-search"></i>
                            </span>
                            <input
                                type="search"
                                id="header-global-search"
                                name="search"
                                class="form-control header-search-input"
                                placeholder="What product are you looking for?"
                                value="<?= htmlspecialchars($global_search, ENT_QUOTES, 'UTF-8') ?>"
                                autocorrect="off"
                                spellcheck="false"
                                enterkeyhint="search"
                            >
                            <button type="submit" class="header-search-btn">Search</button>
                        </form>
                    </search>
                </div>

                <!-- Right: Live Low-Stock Bell + Quick Add Action -->
                <div class="d-flex align-items-center gap-2 order-2 order-md-3">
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

                    <a href="add_product.php" class="btn btn-primary d-inline-flex align-items-center gap-1" style="min-height: 44px;">
                        <i class="bi bi-plus-lg" aria-hidden="true"></i>
                        <span class="d-none d-sm-inline">Add Product</span>
                    </a>
                </div>
            </div>
        </div>
    </header>

    <!-- Page Body Wrapper (Sidebar + Main Content sit side by side on desktop) -->
    <div class="app-body d-flex flex-grow-1">
