<?php
/**
 * Reusable Responsive Sidebar Navigation
 * Displays as a fixed left column on desktop (lg+) and an offcanvas drawer on mobile/tablet.
 */

$active_page = $active_page ?? 'dashboard';

// Single list of menu items shared by both desktop and mobile menus
$nav_items = [
    [
        'key'      => 'dashboard',
        'label'    => 'Dashboard',
        'href'     => 'index.php',
        'icon'     => 'bi-speedometer2',
        'disabled' => false,
    ],
    [
        'key'      => 'products',
        'label'    => 'Products List',
        'href'     => 'products.php',
        'icon'     => 'bi-box-seam',
        'disabled' => false,
    ],
    [
        'key'      => 'add_product',
        'label'    => 'Add Product',
        'href'     => 'add_product.php',
        'icon'     => 'bi-plus-circle',
        'disabled' => false,
    ],
    [
        'key'      => 'add_stock',
        'label'    => 'Add Stock',
        'href'     => 'add_stock.php',
        'icon'     => 'bi-box-arrow-in-down',
        'disabled' => false,
    ],
    [
        'key'      => 'reduce_stock',
        'label'    => 'Reduce Stock',
        'href'     => 'reduce_stock.php',
        'icon'     => 'bi-box-arrow-up',
        'disabled' => false,
    ],
    [
        'key'      => 'low_stock',
        'label'    => 'Low Stock Alerts',
        'href'     => 'low_stock.php',
        'icon'     => 'bi-exclamation-triangle',
        'disabled' => false,
    ],
    [
        'key'      => 'categories',
        'label'    => 'Categories',
        'href'     => 'categories.php',
        'icon'     => 'bi-tags',
        'disabled' => false,
    ],
    [
        'key'      => 'stock_history',
        'label'    => 'Inventory History',
        'href'     => 'stock_history.php',
        'icon'     => 'bi-clock-history',
        'disabled' => false,
    ],
];

/**
 * Helper to render sidebar menu links cleanly without repeating markup.
 */
function renderSidebarMenu(array $items, string $active_page): void
{
    echo '<p class="sidebar-section-title mb-2">Inventory Menu</p>';
    echo '<ul class="nav nav-pills flex-column gap-1 sidebar-nav">';

    foreach ($items as $item) {
        $is_active   = ($active_page === $item['key']);
        $is_disabled = !empty($item['disabled']);
        $classes     = 'nav-link';
        if ($is_active) {
            $classes .= ' active';
        } elseif ($is_disabled) {
            $classes .= ' disabled';
        }

        echo '<li class="nav-item">';
        if ($is_disabled) {
            echo '<span class="' . $classes . '" aria-disabled="true">';
            echo '<i class="bi ' . htmlspecialchars($item['icon'], ENT_QUOTES, 'UTF-8') . '" aria-hidden="true"></i>';
            echo '<span class="flex-grow-1">' . htmlspecialchars($item['label'], ENT_QUOTES, 'UTF-8') . '</span>';
            if (!empty($item['badge'])) {
                echo '<span class="badge text-bg-secondary">' . htmlspecialchars($item['badge'], ENT_QUOTES, 'UTF-8') . '</span>';
            }
            echo '</span>';
        } else {
            $aria_current = $is_active ? ' aria-current="page"' : '';
            echo '<a class="' . $classes . '" href="' . htmlspecialchars($item['href'], ENT_QUOTES, 'UTF-8') . '"' . $aria_current . '>';
            echo '<i class="bi ' . htmlspecialchars($item['icon'], ENT_QUOTES, 'UTF-8') . '" aria-hidden="true"></i>';
            echo '<span>' . htmlspecialchars($item['label'], ENT_QUOTES, 'UTF-8') . '</span>';
            echo '</a>';
        }
        echo '</li>';
    }

    echo '</ul>';

    echo '<hr class="my-3">';
    echo '<p class="sidebar-section-title mb-2">System</p>';
    echo '<ul class="nav nav-pills flex-column gap-1 sidebar-nav">';
    echo '<li class="nav-item">';
    echo '<a class="nav-link" href="test_connection.php">';
    echo '<i class="bi bi-database-check" aria-hidden="true"></i>';
    echo '<span>DB Connection Test</span>';
    echo '</a>';
    echo '</li>';
    echo '</ul>';
}
?>

<!-- Desktop Sidebar (visible on lg screens and up) -->
<aside class="app-sidebar d-none d-lg-flex flex-column p-3" aria-label="Sidebar navigation">
    <nav aria-label="Main navigation">
        <?php renderSidebarMenu($nav_items, $active_page); ?>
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
            <i class="bi bi-bag-check-fill text-primary me-1" aria-hidden="true"></i>
            Clothing Stock Manager
        </h2>
        <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close navigation menu"></button>
    </div>
    <div class="offcanvas-body">
        <nav aria-label="Mobile navigation">
            <?php renderSidebarMenu($nav_items, $active_page); ?>
        </nav>
    </div>
</div>
