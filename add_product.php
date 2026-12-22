<?php
/**
 * Step 4: Add Product Page
 * Allows shopkeepers to add a new clothing item into the `products` table
 * with server-side validation and MySQLi prepared statements.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';
require_once __DIR__ . '/includes/upload_helper.php';

$page_title  = 'Add Product — Clothing Stock Manager';
$active_page = 'add_product';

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

// Read and clear any one-time success message saved before redirecting (PRG pattern)
$success_message = '';
if (!empty($_SESSION['flash_success'])) {
    $success_message = (string) $_SESSION['flash_success'];
    unset($_SESSION['flash_success']);
}

// Default (sticky) form values so valid inputs are preserved if validation fails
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

$errors = [];
$general_error = $db_error;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // 1. Verify CSRF token to protect against cross-site form submissions
    $submitted_token = (string) ($_POST['csrf_token'] ?? '');
    if (!hash_equals($_SESSION['csrf_token'], $submitted_token)) {
        $general_error = 'Your session expired. Please refresh the page and try again.';
    } else {
        // 2. Collect and trim user input
        $form['product_name']   = trim((string) ($_POST['product_name'] ?? ''));
        $form['category']       = trim((string) ($_POST['category'] ?? ''));
        $form['size']           = trim((string) ($_POST['size'] ?? ''));
        $form['color']          = trim((string) ($_POST['color'] ?? ''));
        $form['purchase_price']   = trim((string) ($_POST['purchase_price'] ?? ''));
        $form['selling_price']    = trim((string) ($_POST['selling_price'] ?? ''));
        $form['discount_percent'] = trim((string) ($_POST['discount_percent'] ?? '0'));
        $form['quantity']         = trim((string) ($_POST['quantity'] ?? ''));

        // 3. Validate each field on the server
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

        // 4. Validate primary + multiple gallery photos and save inside a transaction
        if (empty($errors) && $general_error === '') {
            $upload         = handleProductImageUpload('product_image');
            $gallery_upload = ($upload['error'] === '') ? handleMultipleProductImageUploads('gallery_images', 5) : ['paths' => [], 'error' => ''];

            if ($upload['error'] !== '') {
                $errors['product_image'] = $upload['error'];
            } elseif ($gallery_upload['error'] !== '') {
                deleteProductImage($upload['path']);
                $errors['gallery_images'] = $gallery_upload['error'];
            } else {
                $uploaded_image_path = $upload['path'];
                $gallery_paths       = $gallery_upload['paths'];

                // If shopkeeper only selected gallery photos without a primary photo, promote the first one
                if ($uploaded_image_path === null && count($gallery_paths) > 0) {
                    $uploaded_image_path = array_shift($gallery_paths);
                }

                if (!($conn instanceof mysqli)) {
                    deleteProductImage($uploaded_image_path);
                    foreach ($gallery_paths as $gp) {
                        deleteProductImage($gp);
                    }
                    $general_error = 'Store service is temporarily unavailable. Please try again in a moment.';
                } else {
                    try {
                        $conn->begin_transaction();

                        $purchase_price_val = round((float) $form['purchase_price'], 2);
                        $selling_price_val  = round((float) $form['selling_price'], 2);
                        $discount_val       = (int) $discount_int;
                        $quantity_val       = (int) $quantity_int;

                        $sql = "
                            INSERT INTO products
                                (product_name, category, size, color, purchase_price, selling_price, discount_percent, quantity, image_path)
                            VALUES
                                (?, ?, ?, ?, ?, ?, ?, ?, ?)
                        ";
                        $stmt = $conn->prepare($sql);
                        $stmt->bind_param(
                            'ssssddiis',
                            $form['product_name'],
                            $form['category'],
                            $form['size'],
                            $form['color'],
                            $purchase_price_val,
                            $selling_price_val,
                            $discount_val,
                            $quantity_val,
                            $uploaded_image_path
                        );
                        $stmt->execute();
                        $inserted_id = (int) $stmt->insert_id;
                        $stmt->close();

                        if (count($gallery_paths) > 0) {
                            $g_stmt = $conn->prepare('INSERT INTO product_images (product_id, image_path, sort_order) VALUES (?, ?, ?)');
                            $order  = 1;
                            foreach ($gallery_paths as $gp) {
                                $g_stmt->bind_param('isi', $inserted_id, $gp, $order);
                                $g_stmt->execute();
                                $order++;
                            }
                            $g_stmt->close();
                        }

                        $conn->commit();

                        $_SESSION['flash_success'] = sprintf(
                            'Product "%s" (%s, %s) was saved successfully (ID #%d).',
                            $form['product_name'],
                            $form['size'],
                            $form['color'],
                            $inserted_id
                        );
                        header('Location: add_product.php');
                        exit;
                    } catch (mysqli_sql_exception $e) {
                        try {
                            $conn->rollback();
                        } catch (Throwable $ignored) {
                        }
                        deleteProductImage($uploaded_image_path);
                        foreach ($gallery_paths as $gp) {
                            deleteProductImage($gp);
                        }
                        $general_error = 'Could not save the product right now. Please try again.';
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
                <h1 class="h3 fw-bold mb-1">Add New Clothing Product</h1>
                <p class="text-muted mb-0">Enter the product details below to add a new item to shop stock.</p>
            </div>
            <a href="index.php" class="btn btn-outline-secondary">
                <i class="bi bi-arrow-left me-1" aria-hidden="true"></i>
                Back to Dashboard
            </a>
        </div>

        <div class="row">
            <div class="col-12 col-xl-9">
                <?php if ($success_message !== ''): ?>
                    <div class="alert alert-success alert-dismissible fade show" role="status">
                        <i class="bi bi-check-circle-fill me-2" aria-hidden="true"></i>
                        <?= htmlspecialchars($success_message, ENT_QUOTES, 'UTF-8') ?>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close message"></button>
                    </div>
                <?php endif; ?>

                <?php if ($general_error !== ''): ?>
                    <div class="alert alert-danger" role="alert">
                        <i class="bi bi-exclamation-octagon-fill me-2" aria-hidden="true"></i>
                        <?= htmlspecialchars($general_error, ENT_QUOTES, 'UTF-8') ?>
                    </div>
                <?php endif; ?>

                <?php if (!empty($errors)): ?>
                    <div class="alert alert-danger" role="alert">
                        <strong>Please fix the highlighted fields below before saving.</strong>
                    </div>
                <?php endif; ?>

                <div class="card shadow-sm border-0">
                    <div class="card-header bg-white py-3">
                        <h2 class="h6 fw-bold mb-0">Product Details</h2>
                    </div>
                    <div class="card-body p-4">
                        <form method="POST" action="add_product.php" enctype="multipart/form-data" novalidate>
                            <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($_SESSION['csrf_token'], ENT_QUOTES, 'UTF-8') ?>">

                            <div class="row g-3">
                                <!-- Product Name -->
                                <div class="col-12 col-md-8">
                                    <label for="product_name" class="form-label fw-semibold">
                                        Product Name <span class="text-danger" aria-hidden="true">*</span>
                                    </label>
                                    <div id="product_name_hint" class="form-text mt-0 mb-1">
                                        Example: Crimson Zardozi Bridal Lehenga or Premium Boski Shalwar Kameez
                                    </div>
                                    <input
                                        type="text"
                                        id="product_name"
                                        name="product_name"
                                        maxlength="150"
                                        required
                                        class="form-control<?= isset($errors['product_name']) ? ' is-invalid' : '' ?>"
                                        value="<?= htmlspecialchars($form['product_name'], ENT_QUOTES, 'UTF-8') ?>"
                                        aria-invalid="<?= isset($errors['product_name']) ? 'true' : 'false' ?>"
                                        aria-describedby="product_name_hint<?= isset($errors['product_name']) ? ' product_name_error' : '' ?>"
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
                                    <div id="category_hint" class="form-text mt-0 mb-1">
                                        Clothing type &middot; <a href="categories.php">Manage categories</a>
                                    </div>
                                    <select
                                        id="category"
                                        name="category"
                                        required
                                        class="form-select<?= isset($errors['category']) ? ' is-invalid' : '' ?>"
                                        aria-invalid="<?= isset($errors['category']) ? 'true' : 'false' ?>"
                                        aria-describedby="category_hint<?= isset($errors['category']) ? ' category_error' : '' ?>"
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
                                        placeholder="e.g., Black, Navy Blue, Olive"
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
                                    <div id="purchase_price_hint" class="form-text mt-0 mb-1">Supplier cost in PKR</div>
                                    <input
                                        type="number"
                                        id="purchase_price"
                                        name="purchase_price"
                                        min="0"
                                        max="99999999.99"
                                        step="1"
                                        inputmode="numeric"
                                        required
                                        placeholder="e.g., 3500"
                                        class="form-control<?= isset($errors['purchase_price']) ? ' is-invalid' : '' ?>"
                                        value="<?= htmlspecialchars($form['purchase_price'], ENT_QUOTES, 'UTF-8') ?>"
                                        aria-invalid="<?= isset($errors['purchase_price']) ? 'true' : 'false' ?>"
                                        aria-describedby="purchase_price_hint<?= isset($errors['purchase_price']) ? ' purchase_price_error' : '' ?>"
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
                                    <div id="selling_price_hint" class="form-text mt-0 mb-1">Retail price in PKR</div>
                                    <input
                                        type="number"
                                        id="selling_price"
                                        name="selling_price"
                                        min="0"
                                        max="99999999.99"
                                        step="1"
                                        inputmode="numeric"
                                        required
                                        placeholder="e.g., 5500"
                                        class="form-control<?= isset($errors['selling_price']) ? ' is-invalid' : '' ?>"
                                        value="<?= htmlspecialchars($form['selling_price'], ENT_QUOTES, 'UTF-8') ?>"
                                        aria-invalid="<?= isset($errors['selling_price']) ? 'true' : 'false' ?>"
                                        aria-describedby="selling_price_hint<?= isset($errors['selling_price']) ? ' selling_price_error' : '' ?>"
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
                                    <div id="discount_hint" class="form-text mt-0 mb-1">0 to 90% OFF badge</div>
                                    <input
                                        type="number"
                                        id="discount_percent"
                                        name="discount_percent"
                                        min="0"
                                        max="90"
                                        step="1"
                                        inputmode="numeric"
                                        placeholder="0"
                                        class="form-control<?= isset($errors['discount_percent']) ? ' is-invalid' : '' ?>"
                                        value="<?= htmlspecialchars($form['discount_percent'], ENT_QUOTES, 'UTF-8') ?>"
                                        aria-invalid="<?= isset($errors['discount_percent']) ? 'true' : 'false' ?>"
                                        aria-describedby="discount_hint<?= isset($errors['discount_percent']) ? ' discount_error' : '' ?>"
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
                                    <div id="quantity_hint" class="form-text mt-0 mb-1">Whole units available</div>
                                    <input
                                        type="number"
                                        id="quantity"
                                        name="quantity"
                                        min="0"
                                        step="1"
                                        inputmode="numeric"
                                        required
                                        placeholder="0"
                                        class="form-control<?= isset($errors['quantity']) ? ' is-invalid' : '' ?>"
                                        value="<?= htmlspecialchars($form['quantity'], ENT_QUOTES, 'UTF-8') ?>"
                                        aria-invalid="<?= isset($errors['quantity']) ? 'true' : 'false' ?>"
                                        aria-describedby="quantity_hint<?= isset($errors['quantity']) ? ' quantity_error' : '' ?>"
                                    >
                                    <?php if (isset($errors['quantity'])): ?>
                                        <div id="quantity_error" class="invalid-feedback">
                                            <?= htmlspecialchars($errors['quantity'], ENT_QUOTES, 'UTF-8') ?>
                                        </div>
                                    <?php endif; ?>
                                </div>

                                <!-- Primary Product Photo Upload -->
                                <div class="col-12 col-md-6">
                                    <label for="product_image" class="form-label fw-semibold">
                                        Main Product Photo <span class="text-muted fw-normal">(Optional)</span>
                                    </label>
                                    <div id="product_image_hint" class="form-text mt-0 mb-2">
                                        Cover photo shown on catalog cards (JPG/PNG/WebP, max 2 MB)
                                    </div>
                                    <div class="d-flex flex-column flex-sm-row align-items-sm-center gap-3">
                                        <div class="upload-preview-box" id="image-preview-wrap" hidden>
                                            <img id="image-preview-img" src="" alt="Selected product photo preview" class="upload-preview-img">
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
                                        </div>
                                    </div>
                                </div>

                                <!-- Multi-Image Additional Gallery Upload -->
                                <div class="col-12 col-md-6">
                                    <label for="gallery_images" class="form-label fw-semibold">
                                        Additional Gallery Photos <span class="text-muted fw-normal">(Up to 5 images)</span>
                                    </label>
                                    <div id="gallery_images_hint" class="form-text mt-0 mb-2">
                                        Select multiple angles, embroidery close-ups, or dupatta shots (max 2 MB each)
                                    </div>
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
                                    <i class="bi bi-plus-circle me-1" aria-hidden="true"></i>
                                    Save Product
                                </button>
                                <button type="reset" class="btn btn-outline-secondary">Clear Form</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>

<?php include __DIR__ . '/includes/footer.php'; ?>
