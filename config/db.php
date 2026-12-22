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
