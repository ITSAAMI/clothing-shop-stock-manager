<?php
/**
 * Step 16: Secure Shopkeeper Sign-Out Handler
 * Accepts POST requests with a valid CSRF token, destroys the session cleanly,
 * and redirects to the login screen with a confirmation notice.
 */

require_once __DIR__ . '/includes/auth.php';

startSecureSession();

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: ' . (isShopkeeperLoggedIn() ? 'index.php' : 'login.php'));
    exit;
}

$submitted_token = (string) ($_POST['csrf_token'] ?? '');
if (empty($_SESSION['csrf_token']) || !hash_equals($_SESSION['csrf_token'], $submitted_token)) {
    header('Location: index.php');
    exit;
}

logoutShopkeeperSession();

header('Location: login.php?signed_out=1');
exit;
