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
 * Deletes a previously uploaded product image safely from disk.
 */
function deleteProductImage(?string $relativePath): void
{
    if (!productImageExists($relativePath)) {
        return;
    }

    $safeFile = basename((string) $relativePath);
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
