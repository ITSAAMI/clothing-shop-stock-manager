<?php
/**
 * Reusable Header Layout
 * Include at the top of every page after setting $page_title (optional).
 */

$page_title = $page_title ?? 'Clothing Shop Stock Manager';
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($page_title, ENT_QUOTES, 'UTF-8') ?></title>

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
    <!-- Custom Project Styles -->
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="d-flex flex-column min-vh-100">
    <a class="visually-hidden-focusable position-absolute top-0 start-0 m-2 btn btn-primary" href="#main-content">
        Skip to main content
    </a>

    <!-- Top Navigation Bar -->
    <header class="sticky-top app-navbar">
        <nav class="navbar navbar-dark bg-dark border-bottom border-secondary-subtle px-3" aria-label="Top bar">
            <div class="container-fluid px-0">
                <div class="d-flex align-items-center gap-2">
                    <!-- Mobile Sidebar Toggle Button (visible below lg breakpoint) -->
                    <button
                        type="button"
                        class="btn btn-outline-light btn-sm d-lg-none"
                        data-bs-toggle="offcanvas"
                        data-bs-target="#mobileSidebar"
                        aria-controls="mobileSidebar"
                        aria-label="Open navigation menu"
                    >
                        <i class="bi bi-list fs-5" aria-hidden="true"></i>
                    </button>

                    <a class="navbar-brand fw-semibold d-flex align-items-center gap-2 mb-0" href="index.php">
                        <i class="bi bi-bag-check-fill text-primary" aria-hidden="true"></i>
                        <span>Clothing Stock Manager</span>
                    </a>
                </div>

                <span class="navbar-text small text-light-emphasis d-none d-sm-inline">
                    <i class="bi bi-calendar3 me-1" aria-hidden="true"></i>
                    <?= htmlspecialchars(date('D, d M Y'), ENT_QUOTES, 'UTF-8') ?>
                </span>
            </div>
        </nav>
    </header>

    <!-- Page Body Wrapper (Sidebar + Main Content sit side by side on desktop) -->
    <div class="app-body d-flex flex-grow-1">
