<?php
/**
 * Reusable Secure Product Image Upload & Cleanup Helper (Step 14)
 * Validates real image content, enforces size & type limits, generates random
 * filenames, and safely removes old images on replace or product deletion.
 */

const PRODUCT_UPLOAD_WEB_PREFIX = 'uploads/products/';
const PRODUCT_UPLOAD_MAX_BYTES  = 2097152; // 2 MB

/**
 * Returns the absolute filesystem path to the product uploads folder.
 */
function getProductUploadDir(): string
{
    return dirname(__DIR__) . DIRECTORY_SEPARATOR . 'uploads' . DIRECTORY_SEPARATOR . 'products';
}

/**
 * Checks whether a stored relative image path is safe and exists on disk.
 */
function productImageExists(?string $relativePath): bool
{
    if ($relativePath === null || $relativePath === '') {
        return false;
    }

    if (!str_starts_with($relativePath, PRODUCT_UPLOAD_WEB_PREFIX) || str_contains($relativePath, '..')) {
        return false;
    }

    $safeFile = basename($relativePath);
    if ($safeFile === '' || $safeFile === '.' || $safeFile === '..') {
        return false;
    }

    $fullPath = getProductUploadDir() . DIRECTORY_SEPARATOR . $safeFile;
    return is_file($fullPath);
}

/**
 * Deletes a previously uploaded user product image safely from disk.
 * Shared starter catalog photos (`sample_*`) are preserved so other sample items never break.
 */
function deleteProductImage(?string $relativePath): void
{
    if (!productImageExists($relativePath)) {
        return;
    }

    $safeFile = basename((string) $relativePath);
    if (str_starts_with($safeFile, 'sample_')) {
        return;
    }

    $fullPath = getProductUploadDir() . DIRECTORY_SEPARATOR . $safeFile;
    @unlink($fullPath);
}

/**
 * Validates and moves an uploaded clothing photo from $_FILES[$fieldName].
 * Returns ['path' => ?string, 'error' => string].
 * When no file was uploaded, returns ['path' => null, 'error' => ''].
 */
function handleProductImageUpload(string $fieldName = 'product_image'): array
{
    if (!isset($_FILES[$fieldName]) || !is_array($_FILES[$fieldName])) {
        return ['path' => null, 'error' => ''];
    }

    $file  = $_FILES[$fieldName];
    $error = (int) ($file['error'] ?? UPLOAD_ERR_NO_FILE);

    if ($error === UPLOAD_ERR_NO_FILE) {
        return ['path' => null, 'error' => ''];
    }

    if ($error === UPLOAD_ERR_INI_SIZE || $error === UPLOAD_ERR_FORM_SIZE) {
        return ['path' => null, 'error' => 'Image file is too large. Maximum allowed size is 2 MB.'];
    }

    if ($error !== UPLOAD_ERR_OK) {
        return ['path' => null, 'error' => 'Image upload failed (error code ' . $error . '). Please try again.'];
    }

    $tmpPath = (string) ($file['tmp_name'] ?? '');
    if ($tmpPath === '' || !is_uploaded_file($tmpPath)) {
        return ['path' => null, 'error' => 'Invalid file upload request.'];
    }

    $size = (int) ($file['size'] ?? 0);
    if ($size <= 0 || $size > PRODUCT_UPLOAD_MAX_BYTES) {
        return ['path' => null, 'error' => 'Image must be between 1 byte and 2 MB.'];
    }

    // Verify the file is a genuine raster image (never trust user-supplied extension or browser MIME)
    $imageInfo = @getimagesize($tmpPath);
    if ($imageInfo === false || empty($imageInfo['mime'])) {
        return ['path' => null, 'error' => 'Uploaded file is not a valid image. Please upload JPG, PNG, or WebP.'];
    }

    $detectedMime = strtolower((string) $imageInfo['mime']);

    // Cross-check with finfo if available on this PHP installation
    if (class_exists('finfo')) {
        $finfo = new finfo(FILEINFO_MIME_TYPE);
        $finfoMime = strtolower((string) $finfo->file($tmpPath));
        if ($finfoMime !== '' && $finfoMime !== $detectedMime) {
            return ['path' => null, 'error' => 'Image file content does not match a supported image format.'];
        }
    }

    $allowedMap = [
        'image/jpeg' => 'jpg',
        'image/png'  => 'png',
        'image/webp' => 'webp',
    ];

    if (!isset($allowedMap[$detectedMime])) {
        return ['path' => null, 'error' => 'Only JPG, PNG, and WebP images are allowed.'];
    }

    $uploadDir = getProductUploadDir();
    if (!is_dir($uploadDir) && !mkdir($uploadDir, 0755, true)) {
        return ['path' => null, 'error' => 'Could not create the product uploads directory.'];
    }

    // Generate an unpredictable safe filename so original filenames can never cause path/script issues
    $filename   = 'prod_' . bin2hex(random_bytes(12)) . '.' . $allowedMap[$detectedMime];
    $targetPath = $uploadDir . DIRECTORY_SEPARATOR . $filename;

    if (!move_uploaded_file($tmpPath, $targetPath)) {
        return ['path' => null, 'error' => 'Could not save the uploaded image to disk.'];
    }

    return [
        'path'  => PRODUCT_UPLOAD_WEB_PREFIX . $filename,
        'error' => '',
    ];
}

/**
 * Validates and saves multiple uploaded gallery images from `<input type="file" name="gallery_images[]" multiple>`.
 * Returns ['paths' => string[], 'error' => string]. Rolls back all saved files if any single file fails validation.
 */
function handleMultipleProductImageUploads(string $fieldName = 'gallery_images', int $maxFiles = 5): array
{
    if (!isset($_FILES[$fieldName]) || !is_array($_FILES[$fieldName]) || !isset($_FILES[$fieldName]['name']) || !is_array($_FILES[$fieldName]['name'])) {
        return ['paths' => [], 'error' => ''];
    }

    $files       = $_FILES[$fieldName];
    $count       = count($files['name']);
    $saved_paths = [];
    $non_empty   = 0;

    for ($i = 0; $i < $count; $i++) {
        $err = (int) ($files['error'][$i] ?? UPLOAD_ERR_NO_FILE);
        if ($err === UPLOAD_ERR_NO_FILE) {
            continue;
        }
        $non_empty++;
        if ($non_empty > $maxFiles) {
            foreach ($saved_paths as $sp) {
                deleteProductImage($sp);
            }
            return ['paths' => [], 'error' => "You can upload at most {$maxFiles} gallery images at once."];
        }

        // Reuse the single-file validation pipeline by populating a temporary key in $_FILES
        $singleKey = '__gallery_tmp_' . $i;
        $_FILES[$singleKey] = [
            'name'     => $files['name'][$i] ?? '',
            'type'     => $files['type'][$i] ?? '',
            'tmp_name' => $files['tmp_name'][$i] ?? '',
            'error'    => $err,
            'size'     => $files['size'][$i] ?? 0,
        ];
        $res = handleProductImageUpload($singleKey);
        unset($_FILES[$singleKey]);

        if ($res['error'] !== '') {
            foreach ($saved_paths as $sp) {
                deleteProductImage($sp);
            }
            return ['paths' => [], 'error' => 'Gallery photo #' . $non_empty . ': ' . $res['error']];
        }

        if ($res['path'] !== null) {
            $saved_paths[] = $res['path'];
        }
    }

    return ['paths' => $saved_paths, 'error' => ''];
}

/**
 * Loads all valid images for a single product (primary image first, followed by extra `product_images` rows).
 * Returns an array of ['id' => int|null, 'image_path' => string, 'is_primary' => bool].
 */
function getProductGallery(?mysqli $conn, int $productId, ?string $primaryImage = null): array
{
    $gallery = [];
    $seen    = [];

    if (productImageExists($primaryImage)) {
        $gallery[] = [
            'id'         => null,
            'image_path' => (string) $primaryImage,
            'is_primary' => true,
        ];
        $seen[(string) $primaryImage] = true;
    }

    if ($conn instanceof mysqli && $productId > 0) {
        try {
            $stmt = $conn->prepare('SELECT id, image_path FROM product_images WHERE product_id = ? ORDER BY sort_order ASC, id ASC');
            $stmt->bind_param('i', $productId);
            $stmt->execute();
            $rows = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
            $stmt->close();

            foreach ($rows as $r) {
                $path = (string) ($r['image_path'] ?? '');
                if (productImageExists($path) && !isset($seen[$path])) {
                    $gallery[] = [
                        'id'         => (int) $r['id'],
                        'image_path' => $path,
                        'is_primary' => false,
                    ];
                    $seen[$path] = true;
                }
            }
        } catch (mysqli_sql_exception $e) {
            // Gracefully return primary image if product_images table is unavailable
        }
    }

    return $gallery;
}

/**
 * Returns a map of [product_id => extra_gallery_count] in a single query to avoid N+1 queries on catalog pages.
 */
function getProductGalleryCounts(?mysqli $conn): array
{
    $counts = [];
    if (!($conn instanceof mysqli)) {
        return $counts;
    }

    try {
        $stmt = $conn->prepare('SELECT product_id, COUNT(*) AS cnt FROM product_images GROUP BY product_id');
        $stmt->execute();
        $rows = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $stmt->close();

        foreach ($rows as $r) {
            $counts[(int) $r['product_id']] = (int) $r['cnt'];
        }
    } catch (mysqli_sql_exception $e) {
        // Fallback to empty map cleanly
    }

    return $counts;
}
