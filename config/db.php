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
        'Dresses',
        'Hoodies',
        'Jackets',
        'Jeans',
        'Other',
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
