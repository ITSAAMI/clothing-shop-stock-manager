<?php
/**
 * Step 7: Delete Product Handler
 * Accepts POST requests only, verifies CSRF token, validates product ID,
 * deletes the record safely using MySQLi prepared statements,
 * and redirects back to products.php with a success or error message.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';
require_once __DIR__ . '/includes/upload_helper.php';

// Preserve any active filters and view mode when redirecting back to products.php
$redirect_qs = [];
foreach (['search', 'category', 'size', 'color', 'status', 'sort'] as $fk) {
    $val = trim((string) ($_POST[$fk] ?? ''));
    if ($val !== '') {
        $redirect_qs[$fk] = $val;
    }
}
if (($_POST['view'] ?? '') === 'cards') {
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
    $_SESSION['flash_error'] = 'Your session expired. Please refresh the page and try again.';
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
    $_SESSION['flash_error'] = 'Store service is temporarily unavailable. Please try again in a moment.';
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

    // Fetch extra gallery paths before cascade delete removes `product_images` rows
    $gal_stmt = $conn->prepare('SELECT image_path FROM product_images WHERE product_id = ?');
    $gal_stmt->bind_param('i', $product_id);
    $gal_stmt->execute();
    $gal_rows = $gal_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
    $gal_stmt->close();

    // 6. Delete the exact product using a prepared statement (always include WHERE id = ?)
    $delete_stmt = $conn->prepare('DELETE FROM products WHERE id = ?');
    $delete_stmt->bind_param('i', $product_id);
    $delete_stmt->execute();
    $deleted_rows = $delete_stmt->affected_rows;
    $delete_stmt->close();

    if ($deleted_rows > 0) {
        // Also remove user-uploaded cover & gallery photos from disk
        deleteProductImage($product['image_path'] ?? null);
        foreach ($gal_rows as $gr) {
            deleteProductImage($gr['image_path'] ?? null);
        }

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
    $_SESSION['flash_error'] = 'Could not delete the selected product right now. Please try again.';
}

header('Location: ' . $redirect_url);
exit;
