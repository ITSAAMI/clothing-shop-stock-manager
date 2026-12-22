<?php
/**
 * Toggle Product Visibility (Active / Inactive)
 * Inactive products stay in the shopkeeper panel but are hidden from the public storefront.
 * POST-only and CSRF-protected.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';

$redirect = 'products.php';
$back     = (string) ($_POST['return_to'] ?? '');
if ($back !== '' && preg_match('/^products\.php(\?[^\r\n]*)?$/', $back)) {
    $redirect = $back;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: ' . $redirect);
    exit;
}

$token = (string) ($_POST['csrf_token'] ?? '');
if (empty($_SESSION['csrf_token']) || !hash_equals((string) $_SESSION['csrf_token'], $token)) {
    $_SESSION['flash_error'] = 'Your session expired. Please refresh the page and try again.';
    header('Location: ' . $redirect);
    exit;
}

$product_id = filter_var($_POST['product_id'] ?? '', FILTER_VALIDATE_INT);
$new_status = (string) ($_POST['is_active'] ?? '') === '1' ? 1 : 0;

if ($product_id === false || $product_id <= 0 || !($conn instanceof mysqli)) {
    $_SESSION['flash_error'] = 'Invalid product selected.';
    header('Location: ' . $redirect);
    exit;
}

try {
    $stmt = $conn->prepare('UPDATE products SET is_active = ? WHERE id = ?');
    $stmt->bind_param('ii', $new_status, $product_id);
    $stmt->execute();
    $changed = $stmt->affected_rows;
    $stmt->close();

    $name_stmt = $conn->prepare('SELECT product_name FROM products WHERE id = ?');
    $name_stmt->bind_param('i', $product_id);
    $name_stmt->execute();
    $row = $name_stmt->get_result()->fetch_assoc();
    $name_stmt->close();

    if (!$row) {
        $_SESSION['flash_error'] = 'That product no longer exists.';
    } else {
        $_SESSION['flash_success'] = sprintf(
            '"%s" is now %s.',
            $row['product_name'],
            $new_status === 1 ? 'Active and visible on the storefront' : 'Inactive and hidden from customers'
        );
    }
} catch (mysqli_sql_exception $e) {
    $_SESSION['flash_error'] = 'Could not update product status. Please try again.';
}

header('Location: ' . $redirect);
exit;
