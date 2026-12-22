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
