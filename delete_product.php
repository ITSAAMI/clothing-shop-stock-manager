<?php
/**
 * Step 7: Delete Product Handler
 * Accepts POST requests only, verifies CSRF token, validates product ID,
 * deletes the record safely using MySQLi prepared statements,
 * and redirects back to products.php with a success or error message.
 */

session_start();

require_once __DIR__ . '/config/db.php';
require_once __DIR__ . '/includes/upload_helper.php';

// Preserve any active search, category, and view mode when redirecting back to products.php
$search       = trim((string) ($_POST['search'] ?? ''));
$category     = trim((string) ($_POST['category'] ?? ''));
$view         = ($_POST['view'] ?? '') === 'cards' ? 'cards' : '';
$redirect_qs  = [];
if ($search !== '') {
    $redirect_qs['search'] = $search;
}
if ($category !== '') {
    $redirect_qs['category'] = $category;
}
if ($view === 'cards') {
    $redirect_qs['view'] = 'cards';
}
$redirect_url = 'products.php' . ($redirect_qs !== [] ? '?' . http_build_query($redirect_qs) : '');

// 1. Only allow POST requests for deleting database records (never GET)
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    $_SESSION['flash_error'] = 'Invalid request method. Please use the Delete button on the Products List page.';
    header('Location: ' . $redirect_url);
    exit;
}

// 2. Verify CSRF token
$submitted_token = (string) ($_POST['csrf_token'] ?? '');
if (empty($_SESSION['csrf_token']) || !hash_equals($_SESSION['csrf_token'], $submitted_token)) {
    $_SESSION['flash_error'] = 'Invalid security token. Please refresh the page and try again.';
    header('Location: ' . $redirect_url);
    exit;
}

// 3. Validate the product ID
$product_id = filter_var($_POST['id'] ?? '', FILTER_VALIDATE_INT);
if ($product_id === false || $product_id <= 0) {
    $_SESSION['flash_error'] = 'Invalid product ID provided for deletion.';
    header('Location: ' . $redirect_url);
    exit;
}

// 4. Verify database connection is available
if (!($conn instanceof mysqli)) {
    $_SESSION['flash_error'] = $db_error !== ''
        ? 'Database error: ' . $db_error
        : 'Database connection is unavailable. Please check MySQL in XAMPP.';
    header('Location: ' . $redirect_url);
    exit;
}

try {
    // 5. Look up the product first so we confirm it exists and know its image path for cleanup
    $lookup_stmt = $conn->prepare('SELECT product_name, size, color, image_path FROM products WHERE id = ?');
    $lookup_stmt->bind_param('i', $product_id);
    $lookup_stmt->execute();
    $product = $lookup_stmt->get_result()->fetch_assoc();
    $lookup_stmt->close();

    if (!$product) {
        $_SESSION['flash_error'] = sprintf('Product #%d was not found or has already been deleted.', $product_id);
        header('Location: ' . $redirect_url);
        exit;
    }

    // 6. Delete the exact product using a prepared statement (always include WHERE id = ?)
    $delete_stmt = $conn->prepare('DELETE FROM products WHERE id = ?');
    $delete_stmt->bind_param('i', $product_id);
    $delete_stmt->execute();
    $deleted_rows = $delete_stmt->affected_rows;
    $delete_stmt->close();

    if ($deleted_rows > 0) {
        // Also remove the product photo from disk if one was uploaded
        deleteProductImage($product['image_path'] ?? null);

        $_SESSION['flash_success'] = sprintf(
            'Product "%s" (%s, %s) was deleted successfully.',
            $product['product_name'],
            $product['size'],
            $product['color']
        );
    } else {
        $_SESSION['flash_error'] = 'Could not delete the selected product. Please try again.';
    }
} catch (mysqli_sql_exception $e) {
    $_SESSION['flash_error'] = 'Database error while deleting product: ' . $e->getMessage();
}

header('Location: ' . $redirect_url);
exit;
