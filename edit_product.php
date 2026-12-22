<?php
/**
 * Step 6: Edit Product Page
 * Loads an existing clothing product by ID, pre-fills the form,
 * validates changes on the server, and updates MySQL using prepared statements.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';
require_once __DIR__ . '/includes/upload_helper.php';

$page_title  = 'Edit Product — Clothing Stock Manager';
$active_page = 'products';

// Load dynamic clothing categories from the `product_categories` database table
$categories = getProductCategories($conn);

$sizes = [
    'XS',
    'S',
    'M',
    'L',
    'XL',
    'XXL',
    '28',
    '30',
    '32',
    '34',
    '36',
    'Free Size',
    'Unstitched',
];

// Create a CSRF security token for this session if one does not exist yet
if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}

// Validate the product ID from POST (on form submit) or GET (when opening the page)
$raw_id     = $_POST['id'] ?? ($_GET['id'] ?? '');
$product_id = filter_var($raw_id, FILTER_VALIDATE_INT);

$product       = null;
$not_found     = false;
$errors        = [];
$general_error = $db_error;

$form = [
    'product_name'     => '',
    'category'         => '',
    'size'             => '',
    'color'            => '',
    'purchase_price'   => '',
    'selling_price'    => '',
    'discount_percent' => '0',
    'quantity'         => '',
];
$existing_gallery = [];

// 1. Load the existing product from MySQL using a prepared statement
if ($product_id === false || $product_id <= 0) {
    $not_found = true;
} elseif ($conn instanceof mysqli) {
    try {
        $select_sql = "
            SELECT id, product_name, category, size, color, purchase_price, selling_price, discount_percent, quantity, image_path, created_at
            FROM products
            WHERE id = ?
        ";
        $stmt = $conn->prepare($select_sql);
        $stmt->bind_param('i', $product_id);
        $stmt->execute();
        $product = $stmt->get_result()->fetch_assoc();
        $stmt->close();

        if (!$product) {
            $not_found = true;
        } else {
            // Pre-fill form fields with current database values
            $form['product_name']     = (string) $product['product_name'];
            $form['category']         = (string) $product['category'];
            $form['size']             = (string) $product['size'];
            $form['color']            = (string) $product['color'];
            $form['purchase_price']   = number_format((float) $product['purchase_price'], 0, '.', '');
            $form['selling_price']    = number_format((float) $product['selling_price'], 0, '.', '');
            $form['discount_percent'] = (string) ((int) ($product['discount_percent'] ?? 0));
            $form['quantity']         = (string) ((int) $product['quantity']);

            // Load additional gallery photos from product_images
            $gal_stmt = $conn->prepare('SELECT id, image_path FROM product_images WHERE product_id = ? ORDER BY sort_order ASC, id ASC');
            $gal_stmt->bind_param('i', $product_id);
            $gal_stmt->execute();
            $existing_gallery = $gal_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
            $gal_stmt->close();

            // Preserve any custom category/size already saved in the database
            if ($form['category'] !== '' && !in_array($form['category'], $categories, true)) {
                $categories[] = $form['category'];
            }
            if ($form['size'] !== '' && !in_array($form['size'], $sizes, true)) {
                $sizes[] = $form['size'];
            }
        }
    } catch (mysqli_sql_exception $e) {
        $general_error = 'Could not load product details: ' . $e->getMessage();
    }
}

// 2. Process the submitted edit form
if ($_SERVER['REQUEST_METHOD'] === 'POST' && !$not_found) {
    $submitted_token = (string) ($_POST['csrf_token'] ?? '');
    if (!hash_equals($_SESSION['csrf_token'], $submitted_token)) {
        $general_error = 'Your session expired. Please refresh the page and try again.';
    } else {
        // Read and trim edited values
        $form['product_name']   = trim((string) ($_POST['product_name'] ?? ''));
        $form['category']       = trim((string) ($_POST['category'] ?? ''));
        $form['size']           = trim((string) ($_POST['size'] ?? ''));
        $form['color']          = trim((string) ($_POST['color'] ?? ''));
        $form['purchase_price']   = trim((string) ($_POST['purchase_price'] ?? ''));
        $form['selling_price']    = trim((string) ($_POST['selling_price'] ?? ''));
        $form['discount_percent'] = trim((string) ($_POST['discount_percent'] ?? '0'));
        $form['quantity']         = trim((string) ($_POST['quantity'] ?? ''));

        // Validate every field on the server
        if ($form['product_name'] === '') {
            $errors['product_name'] = 'Please enter a product name.';
        } elseif (mb_strlen($form['product_name']) > 150) {
            $errors['product_name'] = 'Product name cannot exceed 150 characters.';
        }

        if ($form['category'] === '' || !in_array($form['category'], $categories, true)) {
            $errors['category'] = 'Please select a valid clothing category.';
        }

        if ($form['size'] === '' || !in_array($form['size'], $sizes, true)) {
            $errors['size'] = 'Please select a valid size.';
        }

        if ($form['color'] === '') {
            $errors['color'] = 'Please enter a color (e.g., Black, Navy Blue).';
        } elseif (mb_strlen($form['color']) > 50) {
            $errors['color'] = 'Color name cannot exceed 50 characters.';
        }

        if ($form['purchase_price'] === '' || !is_numeric($form['purchase_price'])) {
            $errors['purchase_price'] = 'Please enter a valid purchase price.';
        } elseif ((float) $form['purchase_price'] < 0 || (float) $form['purchase_price'] > 99999999.99) {
            $errors['purchase_price'] = 'Purchase price must be between 0.00 and 99,999,999.99.';
        }

        if ($form['selling_price'] === '' || !is_numeric($form['selling_price'])) {
            $errors['selling_price'] = 'Please enter a valid selling price.';
        } elseif ((float) $form['selling_price'] < 0 || (float) $form['selling_price'] > 99999999.99) {
            $errors['selling_price'] = 'Selling price must be between 0.00 and 99,999,999.99.';
        }

        $discount_int = ($form['discount_percent'] === '') ? 0 : filter_var($form['discount_percent'], FILTER_VALIDATE_INT);
        if ($discount_int === false || $discount_int < 0 || $discount_int > 90) {
            $errors['discount_percent'] = 'Discount must be a whole percentage between 0 and 90.';
        }

        $quantity_int = filter_var($form['quantity'], FILTER_VALIDATE_INT);
        if ($form['quantity'] === '' || $quantity_int === false || $quantity_int < 0) {
            $errors['quantity'] = 'Quantity must be a whole number of 0 or more.';
        }

        // Update MySQL + multi-image gallery inside a transaction when validation passes
        if (empty($errors) && $general_error === '') {
            $upload         = handleProductImageUpload('product_image');
            $gallery_upload = ($upload['error'] === '') ? handleMultipleProductImageUploads('gallery_images', 5) : ['paths' => [], 'error' => ''];

            if ($upload['error'] !== '') {
                $errors['product_image'] = $upload['error'];
            } elseif ($gallery_upload['error'] !== '') {
                deleteProductImage($upload['path']);
                $errors['gallery_images'] = $gallery_upload['error'];
            } else {
                $old_image_path = isset($product['image_path']) ? (string) $product['image_path'] : null;
                $remove_image   = isset($_POST['remove_image']) && $_POST['remove_image'] === '1';
                $new_image_path = $old_image_path;
                $new_gallery    = $gallery_upload['paths'];

                if ($upload['path'] !== null) {
                    $new_image_path = $upload['path'];
                } elseif ($remove_image) {
                    $new_image_path = null;
                }

                $remove_gallery_ids = [];
                if (isset($_POST['remove_gallery_ids']) && is_array($_POST['remove_gallery_ids'])) {
                    foreach ($_POST['remove_gallery_ids'] as $rid) {
                        $rid_int = filter_var($rid, FILTER_VALIDATE_INT);
                        if ($rid_int !== false && $rid_int > 0) {
                            $remove_gallery_ids[] = (int) $rid_int;
                        }
                    }
                }

                if (!($conn instanceof mysqli)) {
                    deleteProductImage($upload['path']);
                    foreach ($new_gallery as $ng) {
                        deleteProductImage($ng);
                    }
                    $general_error = 'Store service is temporarily unavailable. Please try again in a moment.';
                } else {
                    try {
                        $conn->begin_transaction();

                        $purchase_price_val = round((float) $form['purchase_price'], 2);
                        $selling_price_val  = round((float) $form['selling_price'], 2);
                        $discount_val       = (int) $discount_int;
                        $quantity_val       = (int) $quantity_int;

                        $update_sql = "
                            UPDATE products
                            SET product_name     = ?,
                                category         = ?,
                                size             = ?,
                                color            = ?,
                                purchase_price   = ?,
                                selling_price    = ?,
                                discount_percent = ?,
                                quantity         = ?,
                                image_path       = ?
                            WHERE id = ?
                        ";
                        $stmt = $conn->prepare($update_sql);
                        $stmt->bind_param(
                            'ssssddiisi',
                            $form['product_name'],
                            $form['category'],
                            $form['size'],
                            $form['color'],
                            $purchase_price_val,
                            $selling_price_val,
                            $discount_val,
                            $quantity_val,
                            $new_image_path,
                            $product_id
                        );
                        $stmt->execute();
                        $stmt->close();

                        // Remove selected gallery photos cleanly
                        $removed_paths = [];
                        if (count($remove_gallery_ids) > 0) {
                            $del_gal = $conn->prepare('DELETE FROM product_images WHERE id = ? AND product_id = ?');
                            foreach ($existing_gallery as $eg) {
                                if (in_array((int) $eg['id'], $remove_gallery_ids, true)) {
                                    $eg_id = (int) $eg['id'];
                                    $del_gal->bind_param('ii', $eg_id, $product_id);
                                    $del_gal->execute();
                                    $removed_paths[] = (string) $eg['image_path'];
                                }
                            }
                            $del_gal->close();
                        }

                        // Insert newly uploaded gallery photos
                        if (count($new_gallery) > 0) {
                            $max_stmt = $conn->prepare('SELECT COALESCE(MAX(sort_order), 0) AS mx FROM product_images WHERE product_id = ?');
                            $max_stmt->bind_param('i', $product_id);
                            $max_stmt->execute();
                            $next_order = (int) $max_stmt->get_result()->fetch_assoc()['mx'] + 1;
                            $max_stmt->close();

                            $ins_gal = $conn->prepare('INSERT INTO product_images (product_id, image_path, sort_order) VALUES (?, ?, ?)');
                            foreach ($new_gallery as $ng) {
                                $ins_gal->bind_param('isi', $product_id, $ng, $next_order);
                                $ins_gal->execute();
                                $next_order++;
                            }
                            $ins_gal->close();
                        }

                        $conn->commit();

                        // Clean up old replaced/removed files from disk
                        if ($old_image_path !== null && $old_image_path !== '' && $old_image_path !== $new_image_path) {
                            deleteProductImage($old_image_path);
                        }
                        foreach ($removed_paths as $rp) {
                            deleteProductImage($rp);
                        }

                        $_SESSION['flash_success'] = sprintf(
                            'Product "%s" (ID #%d) was updated successfully.',
                            $form['product_name'],
                            $product_id
                        );
                        header('Location: products.php');
                        exit;
                    } catch (mysqli_sql_exception $e) {
                        try {
                            $conn->rollback();
                        } catch (Throwable $ignored) {
                        }
                        deleteProductImage($upload['path']);
                        foreach ($new_gallery as $ng) {
                            deleteProductImage($ng);
                        }
                        $general_error = 'Could not save product changes right now. Please try again.';
                    }
                }
            }
        }
    }
}

include __DIR__ . '/includes/header.php';
include __DIR__ . '/includes/sidebar.php';
?>

<main id="main-content" class="app-main flex-grow-1 p-3 p-md-4">
    <div class="container-fluid px-0">
        <!-- Page Heading -->
        <div class="d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-2 mb-4">
            <div>
                <h1 class="h3 fw-bold mb-1">
                    <?php if (!$not_found && $product): ?>
                        Edit Product #<?= (int) $product['id'] ?>
                    <?php else: ?>
                        Edit Product
                    <?php endif; ?>
                </h1>
                <p class="text-muted mb-0">Update product information, pricing, or available stock quantity.</p>
            </div>
            <a href="products.php" class="btn btn-outline-secondary">
                <i class="bi bi-arrow-left me-1" aria-hidden="true"></i>
                Back to Products List
            </a>
        </div>

        <div class="row">
            <div class="col-12 col-xl-9">
                <?php if ($general_error !== ''): ?>
                    <div class="alert alert-danger" role="alert">
                        <i class="bi bi-exclamation-octagon-fill me-2" aria-hidden="true"></i>
                        <?= htmlspecialchars($general_error, ENT_QUOTES, 'UTF-8') ?>
                    </div>
                <?php endif; ?>

                <?php if ($not_found): ?>
                    <div class="card shadow-sm border-0">
                        <div class="card-body text-center py-5">
                            <i class="bi bi-search fs-1 text-secondary d-block mb-2" aria-hidden="true"></i>
                            <h2 class="h5 fw-bold mb-2">Product Not Found</h2>
                            <p class="text-muted mb-4">
                                The requested product could not be found in your catalog.
                            </p>
                            <a href="products.php" class="btn btn-primary">Return to Products List</a>
                        </div>
                    </div>
                <?php elseif ($product !== null): ?>
                    <?php if (!empty($errors)): ?>
                        <div class="alert alert-danger" role="alert">
                            <strong>Please fix the highlighted fields below before saving your changes.</strong>
                        </div>
                    <?php endif; ?>

                    <div class="card shadow-sm border-0">
                        <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                            <h2 class="h6 fw-bold mb-0">Product Details</h2>
                            <span class="text-muted small">
                                Added <?= htmlspecialchars(date('d M Y', strtotime((string) $product['created_at'])), ENT_QUOTES, 'UTF-8') ?>
                            </span>
                        </div>
                        <div class="card-body p-4">
                            <form method="POST" action="edit_product.php?id=<?= (int) $product['id'] ?>" enctype="multipart/form-data" novalidate>
                                <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($_SESSION['csrf_token'], ENT_QUOTES, 'UTF-8') ?>">
                                <input type="hidden" name="id" value="<?= (int) $product['id'] ?>">

                                <div class="row g-3">
                                    <!-- Product Name -->
                                    <div class="col-12 col-md-8">
                                        <label for="product_name" class="form-label fw-semibold">
                                            Product Name <span class="text-danger" aria-hidden="true">*</span>
                                        </label>
                                        <input
                                            type="text"
                                            id="product_name"
                                            name="product_name"
                                            maxlength="150"
                                            required
                                            class="form-control<?= isset($errors['product_name']) ? ' is-invalid' : '' ?>"
                                            value="<?= htmlspecialchars($form['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                            aria-invalid="<?= isset($errors['product_name']) ? 'true' : 'false' ?>"
                                            <?= isset($errors['product_name']) ? 'aria-describedby="product_name_error"' : '' ?>
                                        >
                                        <?php if (isset($errors['product_name'])): ?>
                                            <div id="product_name_error" class="invalid-feedback">
                                                <?= htmlspecialchars($errors['product_name'], ENT_QUOTES, 'UTF-8') ?>
                                            </div>
                                        <?php endif; ?>
                                    </div>

                                    <!-- Category -->
                                    <div class="col-12 col-md-4">
                                        <label for="category" class="form-label fw-semibold">
                                            Category <span class="text-danger" aria-hidden="true">*</span>
                                        </label>
                                        <select
                                            id="category"
                                            name="category"
                                            required
                                            class="form-select<?= isset($errors['category']) ? ' is-invalid' : '' ?>"
                                            aria-invalid="<?= isset($errors['category']) ? 'true' : 'false' ?>"
                                            <?= isset($errors['category']) ? 'aria-describedby="category_error"' : '' ?>
                                        >
                                            <option value="">Choose category&hellip;</option>
                                            <?php foreach ($categories as $cat): ?>
                                                <option
                                                    value="<?= htmlspecialchars($cat, ENT_QUOTES, 'UTF-8') ?>"
                                                    <?= $form['category'] === $cat ? 'selected' : '' ?>
                                                >
                                                    <?= htmlspecialchars($cat, ENT_QUOTES, 'UTF-8') ?>
                                                </option>
                                            <?php endforeach; ?>
                                        </select>
                                        <?php if (isset($errors['category'])): ?>
                                            <div id="category_error" class="invalid-feedback">
                                                <?= htmlspecialchars($errors['category'], ENT_QUOTES, 'UTF-8') ?>
                                            </div>
                                        <?php endif; ?>
                                    </div>

                                    <!-- Size -->
                                    <div class="col-12 col-md-6">
                                        <label for="size" class="form-label fw-semibold">
                                            Size <span class="text-danger" aria-hidden="true">*</span>
                                        </label>
                                        <select
                                            id="size"
                                            name="size"
                                            required
                                            class="form-select<?= isset($errors['size']) ? ' is-invalid' : '' ?>"
                                            aria-invalid="<?= isset($errors['size']) ? 'true' : 'false' ?>"
                                            <?= isset($errors['size']) ? 'aria-describedby="size_error"' : '' ?>
                                        >
                                            <option value="">Choose size&hellip;</option>
                                            <?php foreach ($sizes as $sz): ?>
                                                <option
                                                    value="<?= htmlspecialchars($sz, ENT_QUOTES, 'UTF-8') ?>"
                                                    <?= $form['size'] === $sz ? 'selected' : '' ?>
                                                >
                                                    <?= htmlspecialchars($sz, ENT_QUOTES, 'UTF-8') ?>
                                                </option>
                                            <?php endforeach; ?>
                                        </select>
                                        <?php if (isset($errors['size'])): ?>
                                            <div id="size_error" class="invalid-feedback">
                                                <?= htmlspecialchars($errors['size'], ENT_QUOTES, 'UTF-8') ?>
                                            </div>
                                        <?php endif; ?>
                                    </div>

                                    <!-- Color -->
                                    <div class="col-12 col-md-6">
                                        <label for="color" class="form-label fw-semibold">
                                            Color <span class="text-danger" aria-hidden="true">*</span>
                                        </label>
                                        <input
                                            type="text"
                                            id="color"
                                            name="color"
                                            maxlength="50"
                                            required
                                            class="form-control<?= isset($errors['color']) ? ' is-invalid' : '' ?>"
                                            value="<?= htmlspecialchars($form['color'], ENT_QUOTES, 'UTF-8') ?>"
                                            aria-invalid="<?= isset($errors['color']) ? 'true' : 'false' ?>"
                                            <?= isset($errors['color']) ? 'aria-describedby="color_error"' : '' ?>
                                        >
                                        <?php if (isset($errors['color'])): ?>
                                            <div id="color_error" class="invalid-feedback">
                                                <?= htmlspecialchars($errors['color'], ENT_QUOTES, 'UTF-8') ?>
                                            </div>
                                        <?php endif; ?>
                                    </div>

                                    <!-- Purchase Price -->
                                    <div class="col-12 col-sm-6 col-md-3">
                                        <label for="purchase_price" class="form-label fw-semibold">
                                            Purchase Price (Rs.) <span class="text-danger" aria-hidden="true">*</span>
                                        </label>
                                        <input
                                            type="number"
                                            id="purchase_price"
                                            name="purchase_price"
                                            min="0"
                                            max="99999999.99"
                                            step="1"
                                            inputmode="numeric"
                                            required
                                            class="form-control<?= isset($errors['purchase_price']) ? ' is-invalid' : '' ?>"
                                            value="<?= htmlspecialchars($form['purchase_price'], ENT_QUOTES, 'UTF-8') ?>"
                                            aria-invalid="<?= isset($errors['purchase_price']) ? 'true' : 'false' ?>"
                                            <?= isset($errors['purchase_price']) ? 'aria-describedby="purchase_price_error"' : '' ?>
                                        >
                                        <?php if (isset($errors['purchase_price'])): ?>
                                            <div id="purchase_price_error" class="invalid-feedback">
                                                <?= htmlspecialchars($errors['purchase_price'], ENT_QUOTES, 'UTF-8') ?>
                                            </div>
                                        <?php endif; ?>
                                    </div>

                                    <!-- Selling Price -->
                                    <div class="col-12 col-sm-6 col-md-3">
                                        <label for="selling_price" class="form-label fw-semibold">
                                            Selling Price (Rs.) <span class="text-danger" aria-hidden="true">*</span>
                                        </label>
                                        <input
                                            type="number"
                                            id="selling_price"
                                            name="selling_price"
                                            min="0"
                                            max="99999999.99"
                                            step="1"
                                            inputmode="numeric"
                                            required
                                            class="form-control<?= isset($errors['selling_price']) ? ' is-invalid' : '' ?>"
                                            value="<?= htmlspecialchars($form['selling_price'], ENT_QUOTES, 'UTF-8') ?>"
                                            aria-invalid="<?= isset($errors['selling_price']) ? 'true' : 'false' ?>"
                                            <?= isset($errors['selling_price']) ? 'aria-describedby="selling_price_error"' : '' ?>
                                        >
                                        <?php if (isset($errors['selling_price'])): ?>
                                            <div id="selling_price_error" class="invalid-feedback">
                                                <?= htmlspecialchars($errors['selling_price'], ENT_QUOTES, 'UTF-8') ?>
                                            </div>
                                        <?php endif; ?>
                                    </div>

                                    <!-- Discount / Off % -->
                                    <div class="col-12 col-sm-6 col-md-3">
                                        <label for="discount_percent" class="form-label fw-semibold">
                                            Discount / Off (%)
                                        </label>
                                        <input
                                            type="number"
                                            id="discount_percent"
                                            name="discount_percent"
                                            min="0"
                                            max="90"
                                            step="1"
                                            inputmode="numeric"
                                            class="form-control<?= isset($errors['discount_percent']) ? ' is-invalid' : '' ?>"
                                            value="<?= htmlspecialchars($form['discount_percent'], ENT_QUOTES, 'UTF-8') ?>"
                                            aria-invalid="<?= isset($errors['discount_percent']) ? 'true' : 'false' ?>"
                                            <?= isset($errors['discount_percent']) ? 'aria-describedby="discount_error"' : '' ?>
                                        >
                                        <?php if (isset($errors['discount_percent'])): ?>
                                            <div id="discount_error" class="invalid-feedback">
                                                <?= htmlspecialchars($errors['discount_percent'], ENT_QUOTES, 'UTF-8') ?>
                                            </div>
                                        <?php endif; ?>
                                    </div>

                                    <!-- Quantity -->
                                    <div class="col-12 col-sm-6 col-md-3">
                                        <label for="quantity" class="form-label fw-semibold">
                                            Stock Quantity <span class="text-danger" aria-hidden="true">*</span>
                                        </label>
                                        <input
                                            type="number"
                                            id="quantity"
                                            name="quantity"
                                            min="0"
                                            step="1"
                                            inputmode="numeric"
                                            required
                                            class="form-control<?= isset($errors['quantity']) ? ' is-invalid' : '' ?>"
                                            value="<?= htmlspecialchars($form['quantity'], ENT_QUOTES, 'UTF-8') ?>"
                                            aria-invalid="<?= isset($errors['quantity']) ? 'true' : 'false' ?>"
                                            <?= isset($errors['quantity']) ? 'aria-describedby="quantity_error"' : '' ?>
                                        >
                                        <?php if (isset($errors['quantity'])): ?>
                                            <div id="quantity_error" class="invalid-feedback">
                                                <?= htmlspecialchars($errors['quantity'], ENT_QUOTES, 'UTF-8') ?>
                                            </div>
                                        <?php endif; ?>
                                    </div>

                                    <!-- Primary Product Photo Upload / Replace / Remove -->
                                    <div class="col-12">
                                        <label for="product_image" class="form-label fw-semibold">
                                            Main Product Photo <span class="text-muted fw-normal">(Optional)</span>
                                        </label>
                                        <div id="product_image_hint" class="form-text mt-0 mb-2">
                                            Upload a new JPG, PNG, or WebP photo (max 2 MB) to replace the cover image.
                                        </div>

                                        <?php $has_existing_img = productImageExists($product['image_path'] ?? null); ?>
                                        <div class="d-flex flex-column flex-sm-row align-items-sm-center gap-3">
                                            <div class="upload-preview-box" id="image-preview-wrap"<?= $has_existing_img ? '' : ' hidden' ?>>
                                                <img
                                                    id="image-preview-img"
                                                    src="<?= $has_existing_img ? htmlspecialchars((string) $product['image_path'], ENT_QUOTES, 'UTF-8') : '' ?>"
                                                    alt="<?= htmlspecialchars($form['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                                    class="upload-preview-img"
                                                >
                                            </div>

                                            <div class="flex-grow-1">
                                                <input
                                                    type="file"
                                                    id="product_image"
                                                    name="product_image"
                                                    accept="image/jpeg,image/png,image/webp"
                                                    class="form-control<?= isset($errors['product_image']) ? ' is-invalid' : '' ?>"
                                                    aria-invalid="<?= isset($errors['product_image']) ? 'true' : 'false' ?>"
                                                    aria-describedby="product_image_hint<?= isset($errors['product_image']) ? ' product_image_error' : '' ?>"
                                                    data-preview-target="image-preview-img"
                                                    data-preview-wrap="image-preview-wrap"
                                                >
                                                <?php if (isset($errors['product_image'])): ?>
                                                    <div id="product_image_error" class="invalid-feedback">
                                                        <?= htmlspecialchars($errors['product_image'], ENT_QUOTES, 'UTF-8') ?>
                                                    </div>
                                                <?php endif; ?>

                                                <?php if ($has_existing_img): ?>
                                                    <div class="form-check mt-2">
                                                        <input class="form-check-input" type="checkbox" id="remove_image" name="remove_image" value="1">
                                                        <label class="form-check-label small text-danger" for="remove_image">
                                                            Remove current cover photo
                                                        </label>
                                                    </div>
                                                <?php endif; ?>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Multi-Image Gallery Management -->
                                    <div class="col-12">
                                        <label for="gallery_images" class="form-label fw-semibold">
                                            Additional Gallery Photos <span class="text-muted fw-normal">(Add up to 5 more)</span>
                                        </label>
                                        <div id="gallery_images_hint" class="form-text mt-0 mb-2">
                                            Extra photos shown in the multi-image viewer on the customer product page.
                                        </div>

                                        <?php if (count($existing_gallery) > 0): ?>
                                            <div class="d-flex flex-wrap gap-3 mb-3">
                                                <?php foreach ($existing_gallery as $eg): ?>
                                                    <?php if (productImageExists($eg['image_path'] ?? null)): ?>
                                                        <div class="border rounded-3 p-2 bg-light text-center" style="width: 110px;">
                                                            <img
                                                                src="<?= htmlspecialchars((string) $eg['image_path'], ENT_QUOTES, 'UTF-8') ?>"
                                                                alt="Gallery photo"
                                                                class="rounded mb-1"
                                                                style="width: 88px; height: 68px; object-fit: cover;"
                                                            >
                                                            <div class="form-check form-check-inline m-0">
                                                                <input
                                                                    class="form-check-input"
                                                                    type="checkbox"
                                                                    id="rem_gal_<?= (int) $eg['id'] ?>"
                                                                    name="remove_gallery_ids[]"
                                                                    value="<?= (int) $eg['id'] ?>"
                                                                >
                                                                <label class="form-check-label small text-danger" for="rem_gal_<?= (int) $eg['id'] ?>">Remove</label>
                                                            </div>
                                                        </div>
                                                    <?php endif; ?>
                                                <?php endforeach; ?>
                                            </div>
                                        <?php endif; ?>

                                        <input
                                            type="file"
                                            id="gallery_images"
                                            name="gallery_images[]"
                                            multiple
                                            accept="image/jpeg,image/png,image/webp"
                                            class="form-control<?= isset($errors['gallery_images']) ? ' is-invalid' : '' ?>"
                                            aria-invalid="<?= isset($errors['gallery_images']) ? 'true' : 'false' ?>"
                                            aria-describedby="gallery_images_hint<?= isset($errors['gallery_images']) ? ' gallery_images_error' : '' ?>"
                                            data-multi-preview="gallery-preview-grid"
                                        >
                                        <?php if (isset($errors['gallery_images'])): ?>
                                            <div id="gallery_images_error" class="invalid-feedback">
                                                <?= htmlspecialchars($errors['gallery_images'], ENT_QUOTES, 'UTF-8') ?>
                                            </div>
                                        <?php endif; ?>
                                        <div id="gallery-preview-grid" class="d-flex flex-wrap gap-2 mt-2" hidden></div>
                                    </div>
                                </div>

                                <hr class="my-4">

                                <div class="d-flex flex-wrap gap-2">
                                    <button type="submit" class="btn btn-primary px-4">
                                        <i class="bi bi-check-lg me-1" aria-hidden="true"></i>
                                        Save Changes
                                    </button>
                                    <a href="products.php" class="btn btn-outline-secondary">Cancel</a>
                                </div>
                            </form>
                        </div>
                    </div>
                <?php endif; ?>
            </div>
        </div>
    </div>
</main>

<?php include __DIR__ . '/includes/footer.php'; ?>
