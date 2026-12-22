<?php
/**
 * Reusable MySQLi Database Connection File
 * Project: Clothing Shop Stock Management System
 */

// Default XAMPP MySQL credentials
$db_host = 'localhost';
$db_user = 'root';
$db_pass = '';
$db_name = 'clothing_shop_db';

// Report MySQLi errors as exceptions so we can catch and handle them cleanly
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

$conn = null;
$db_error = '';

try {
    // Open a connection to the MySQL database
    $conn = new mysqli($db_host, $db_user, $db_pass, $db_name);

    // Use utf8mb4 encoding so all text and currency symbols are stored accurately
    $conn->set_charset('utf8mb4');
} catch (mysqli_sql_exception $e) {
    // Store the real error message instead of crashing with an uncaught fatal error
    $db_error = $e->getMessage();
}

/**
 * Reads the configurable minimum stock level from the `settings` table.
 * Falls back safely to 5 if the setting or table is not available.
 */
function getLowStockThreshold(?mysqli $conn): int
{
    $default = 5;
    if (!($conn instanceof mysqli)) {
        return $default;
    }

    try {
        $stmt = $conn->prepare('SELECT setting_value FROM settings WHERE setting_key = ?');
        $key = 'low_stock_threshold';
        $stmt->bind_param('s', $key);
        $stmt->execute();
        $row = $stmt->get_result()->fetch_assoc();
        $stmt->close();

        if ($row && isset($row['setting_value'])) {
            $val = filter_var($row['setting_value'], FILTER_VALIDATE_INT);
            if ($val !== false && $val >= 1) {
                return (int) $val;
            }
        }
    } catch (mysqli_sql_exception $e) {
        // Fallback cleanly to default threshold
    }

    return $default;
}

/**
 * Loads all clothing category names from the `product_categories` table.
 * Falls back to a default list if the database connection is unavailable.
 */
function getProductCategories(?mysqli $conn): array
{
    $fallback = [
        'Accessories',
        'Activewear',
        'Bridal Dresses',
        'Dresses',
        'Formal Wear',
        'Hoodies',
        'Jackets',
        'Jeans',
        'Lawn & Pret',
        'Other',
        'Shalwar Kameez',
        'Sherwani & Waistcoats',
        'Shirts',
        'T-Shirts',
        'Trousers',
    ];

    if (!($conn instanceof mysqli)) {
        return $fallback;
    }

    try {
        $stmt = $conn->prepare('SELECT name FROM product_categories ORDER BY name ASC');
        $stmt->execute();
        $rows = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $stmt->close();

        $names = [];
        foreach ($rows as $row) {
            if (isset($row['name']) && trim((string) $row['name']) !== '') {
                $names[] = (string) $row['name'];
            }
        }
        return $names;
    } catch (mysqli_sql_exception $e) {
        return $fallback;
    }
}

/**
 * Returns live low-stock and out-of-stock alert counts for header/sidebar badges.
 */
function getAlertSummaryCounts(?mysqli $conn): array
{
    $threshold = getLowStockThreshold($conn);
    $result = [
        'threshold'    => $threshold,
        'low_count'    => 0,
        'out_count'    => 0,
        'total_alerts' => 0,
    ];

    if (!($conn instanceof mysqli)) {
        return $result;
    }

    try {
        $stmt = $conn->prepare("
            SELECT
                COALESCE(SUM(CASE WHEN quantity > 0 AND quantity <= ? THEN 1 ELSE 0 END), 0) AS low_count,
                COALESCE(SUM(CASE WHEN quantity = 0 THEN 1 ELSE 0 END), 0) AS out_count
            FROM products
        ");
        $stmt->bind_param('i', $threshold);
        $stmt->execute();
        $row = $stmt->get_result()->fetch_assoc();
        $stmt->close();

        if ($row) {
            $result['low_count']    = (int) $row['low_count'];
            $result['out_count']    = (int) $row['out_count'];
            $result['total_alerts'] = $result['low_count'] + $result['out_count'];
        }
    } catch (mysqli_sql_exception $e) {
        // Return safe zero defaults if query cannot run
    }

    return $result;
}

/**
 * Formats a monetary amount in Pakistani Rupees (PKR), e.g., "Rs. 4,500" or "-Rs. 1,200".
 */
function formatPKR(float $amount, bool $showPlus = false): string
{
    $rounded = round($amount);
    $prefix  = '';
    if ($rounded < 0) {
        $prefix = '-';
    } elseif ($showPlus && $rounded > 0) {
        $prefix = '+';
    }
    return $prefix . 'Rs. ' . number_format(abs($rounded), 0);
}

/**
 * Calculates the final net retail price after applying a product's discount percentage (0–90%).
 */
function getDiscountedPrice(float $selling_price, int $discount_percent): float
{
    $pct = max(0, min(90, $discount_percent));
    if ($pct <= 0) {
        return round($selling_price, 2);
    }
    return round($selling_price * (1 - ($pct / 100)), 0);
}
