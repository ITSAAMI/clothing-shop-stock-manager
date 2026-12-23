<?php
/**
 * Reusable Responsive Sidebar Navigation
 * Displays as a clean white left sidebar on desktop (lg+) and an offcanvas drawer on mobile/tablet.
 */

$active_page = $active_page ?? 'dashboard';
$sidebar_alert_total = isset($header_alerts['total_alerts']) ? (int) $header_alerts['total_alerts'] : 0;

// Single list of menu items shared by both desktop and mobile menus
$nav_items = [
    [
        'key'      => 'dashboard',
        'label'    => 'Dashboard',
        'href'     => 'index.php',
        'icon'     => 'bi-house-door',
        'disabled' => false,
    ],
    [
        'key'      => 'products',
        'label'    => 'Products List',
        'href'     => 'products.php',
        'icon'     => 'bi-grid',
        'disabled' => false,
    ],
    [
        'key'      => 'add_product',
        'label'    => 'Add Product',
        'href'     => 'add_product.php',
        'icon'     => 'bi-plus-square',
        'disabled' => false,
    ],
    [
        'key'      => 'categories',
        'label'    => 'Categories',
        'href'     => 'categories.php',
        'icon'     => 'bi-bookmarks',
        'disabled' => false,
    ],
];

$stock_items = [
    [
        'key'      => 'sales',
        'label'    => 'Sales & Profit',
        'href'     => 'sales.php',
        'icon'     => 'bi-receipt',
        'disabled' => false,
    ],
    [
        'key'      => 'add_stock',
        'label'    => 'Add Stock (IN)',
        'href'     => 'add_stock.php',
        'icon'     => 'bi-arrow-down-circle',
        'disabled' => false,
    ],
    [
        'key'      => 'reduce_stock',
        'label'    => 'Reduce Stock (OUT)',
        'href'     => 'reduce_stock.php',
        'icon'     => 'bi-arrow-up-circle',
        'disabled' => false,
    ],
    [
        'key'        => 'low_stock',
        'label'      => 'Low Stock Alerts',
        'href'       => 'low_stock.php',
        'icon'       => 'bi-bell',
        'disabled'   => false,
        'badge_num'  => $sidebar_alert_total,
    ],
    [
        'key'      => 'stock_history',
        'label'    => 'Inventory History',
        'href'     => 'stock_history.php',
        'icon'     => 'bi-clock-history',
        'disabled' => false,
    ],
    [
        'key'      => 'reports',
        'label'    => 'Reports & Exports',
        'href'     => 'reports.php',
        'icon'     => 'bi-bar-chart-line',
        'disabled' => false,
    ],
];

/**
 * Helper to render grouped navigation links without duplicating markup.
 */
function renderSidebarList(array $items, string $active_page): void
{
    echo '<ul class="nav flex-column gap-1 sidebar-nav">';
    foreach ($items as $item) {
        $is_active = ($active_page === $item['key']);
        $classes   = 'nav-link' . ($is_active ? ' active' : '');
        $aria_cur  = $is_active ? ' aria-current="page"' : '';

        echo '<li class="nav-item">';
        echo '<a class="' . $classes . '" href="' . htmlspecialchars($item['href'], ENT_QUOTES, 'UTF-8') . '"' . $aria_cur . '>';
        echo '<i class="bi ' . htmlspecialchars($item['icon'], ENT_QUOTES, 'UTF-8') . '" aria-hidden="true"></i>';
        echo '<span class="flex-grow-1">' . htmlspecialchars($item['label'], ENT_QUOTES, 'UTF-8') . '</span>';
        if (!empty($item['badge_num']) && (int) $item['badge_num'] > 0) {
            echo '<span class="badge rounded-pill text-bg-danger stat-value">' . (int) $item['badge_num'] . '</span>';
        }
        echo '</a>';
        echo '</li>';
    }
    echo '</ul>';
}

function renderSidebarMenu(array $nav_items, array $stock_items, string $active_page): void
{
    echo '<p class="sidebar-section-title mb-2">Catalog</p>';
    renderSidebarList($nav_items, $active_page);

    echo '<hr class="my-3">';
    echo '<p class="sidebar-section-title mb-2">Stock Operations</p>';
    renderSidebarList($stock_items, $active_page);

    echo '<hr class="my-3">';
    echo '<p class="sidebar-section-title mb-2">Storefront &amp; Account</p>';
    echo '<ul class="nav flex-column gap-1 sidebar-nav">';
    echo '<li class="nav-item">';
    echo '<a class="nav-link" href="store.php">';
    echo '<i class="bi bi-shop" aria-hidden="true"></i>';
    echo '<span>View Public Store</span>';
    echo '</a>';
    echo '</li>';

    $leads_active = ($active_page === 'demo_leads');
    echo '<li class="nav-item">';
    echo '<a class="nav-link' . ($leads_active ? ' active' : '') . '" href="demo_leads.php"' . ($leads_active ? ' aria-current="page"' : '') . '>';
    echo '<i class="bi bi-person-lines-fill" aria-hidden="true"></i>';
    echo '<span>Demo Leads</span>';
    echo '</a>';
    echo '</li>';

    $sec_active = ($active_page === 'change_password');
    echo '<li class="nav-item">';
    echo '<a class="nav-link' . ($sec_active ? ' active' : '') . '" href="change_password.php"' . ($sec_active ? ' aria-current="page"' : '') . '>';
    echo '<i class="bi bi-lock" aria-hidden="true"></i>';
    echo '<span>Account Security</span>';
    echo '</a>';
    echo '</li>';

    if (!empty($_SESSION['shopkeeper_id']) && !empty($_SESSION['csrf_token'])) {
        echo '<li class="nav-item mt-1">';
        echo '<form method="POST" action="logout.php">';
        echo '<input type="hidden" name="csrf_token" value="' . htmlspecialchars((string) $_SESSION['csrf_token'], ENT_QUOTES, 'UTF-8') . '">';
        echo '<button type="submit" class="nav-link w-100 text-start border-0 bg-transparent text-danger">';
        echo '<i class="bi bi-box-arrow-right" aria-hidden="true"></i>';
        echo '<span>Sign Out</span>';
        echo '</button>';
        echo '</form>';
        echo '</li>';
    }
    echo '</ul>';
}
?>

<!-- Desktop Sidebar (visible on lg screens and up) -->
<aside class="app-sidebar d-none d-lg-flex flex-column p-3" aria-label="Sidebar">
    <nav aria-label="Primary">
        <?php renderSidebarMenu($nav_items, $stock_items, $active_page); ?>
    </nav>
</aside>

<!-- Mobile Offcanvas Sidebar (visible below lg screens when toggled) -->
<div
    class="offcanvas offcanvas-start d-lg-none"
    tabindex="-1"
    id="mobileSidebar"
    aria-labelledby="mobileSidebarLabel"
>
    <div class="offcanvas-header border-bottom">
        <h2 class="offcanvas-title h6 fw-bold mb-0" id="mobileSidebarLabel">
            <span class="text-primary">Syed</span> <span class="text-danger">&amp; Sons</span> Menu
        </h2>
        <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close navigation menu"></button>
    </div>
    <div class="offcanvas-body">
        <nav aria-label="Mobile">
            <?php renderSidebarMenu($nav_items, $stock_items, $active_page); ?>
        </nav>
    </div>
</div>

<!-- Independent Right Content Scroll Pane (Main Content + Footer on Desktop) -->
<div class="app-content-pane d-flex flex-column flex-grow-1 min-w-0">
