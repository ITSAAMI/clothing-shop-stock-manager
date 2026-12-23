<?php
/**
 * Step 16: Reusable Shopkeeper Session Authentication Helper
 * Protects all shopkeeper management pages while keeping the public storefront (`store.php`) open.
 * Uses secure session cookies, session ID regeneration on login, and open-redirect protection.
 */

/**
 * Starts the PHP session safely with HttpOnly and SameSite=Lax cookie settings,
 * and ensures a CSRF token exists for the active session.
 */
function startSecureSession(): void
{
    if (session_status() === PHP_SESSION_NONE) {
        ini_set('session.use_strict_mode', '1');
        ini_set('session.use_only_cookies', '1');
        $is_https = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off')
            || ((int) ($_SERVER['SERVER_PORT'] ?? 80) === 443)
            || (strtolower((string) ($_SERVER['HTTP_X_FORWARDED_PROTO'] ?? '')) === 'https');

        session_set_cookie_params([
            'lifetime' => 0,
            'path'     => '/',
            'domain'   => '',
            'secure'   => $is_https,
            'httponly' => true,
            'samesite' => 'Lax',
        ]);
        session_start();
    }

    if (empty($_SESSION['csrf_token'])) {
        $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
    }
}

/**
 * Returns true if a shopkeeper is currently signed in.
 */
function isShopkeeperLoggedIn(): bool
{
    startSecureSession();
    if (empty($_SESSION['shopkeeper_id']) || empty($_SESSION['shopkeeper_username'])) {
        return false;
    }

    // Auto-lock idle shopkeeper sessions after 30 minutes of inactivity
    $idle_limit = 1800;
    $now        = time();
    if (!empty($_SESSION['last_activity']) && ($now - (int) $_SESSION['last_activity']) > $idle_limit) {
        logoutShopkeeperSession();
        startSecureSession();
        $_SESSION['auth_notice'] = 'Your session timed out after 30 minutes of inactivity. Please sign in again.';
        return false;
    }
    $_SESSION['last_activity'] = $now;
    return true;
}

/**
 * Returns the currently logged-in shopkeeper details, or null if logged out.
 */
function getCurrentShopkeeper(): ?array
{
    if (!isShopkeeperLoggedIn()) {
        return null;
    }

    return [
        'id'        => (int) $_SESSION['shopkeeper_id'],
        'username'  => (string) $_SESSION['shopkeeper_username'],
        'full_name' => (string) ($_SESSION['shopkeeper_name'] ?? 'Shop Owner'),
        'role'      => (string) ($_SESSION['shopkeeper_role'] ?? 'shopkeeper'),
    ];
}

/**
 * Validates a post-login redirect target against an explicit whitelist of local shopkeeper pages.
 * Prevents open-redirect attacks to external sites.
 */
function getSafeNextUrl(?string $rawNext): string
{
    if ($rawNext === null) {
        return 'index.php';
    }

    $next = trim($rawNext);
    if (
        $next === ''
        || str_contains($next, '://')
        || str_starts_with($next, '//')
        || str_starts_with($next, '\\')
        || str_contains($next, "\r")
        || str_contains($next, "\n")
    ) {
        return 'index.php';
    }

    $allowed_pages = [
        'index.php',
        'products.php',
        'add_product.php',
        'edit_product.php',
        'add_stock.php',
        'reduce_stock.php',
        'low_stock.php',
        'categories.php',
        'stock_history.php',
        'sales.php',
        'sale_receipt.php',
        'reports.php',
        'demo_leads.php',
        'change_password.php',
    ];

    $parts = explode('?', $next, 2);
    $page  = ltrim($parts[0], '/');

    if (!in_array($page, $allowed_pages, true)) {
        return 'index.php';
    }

    return isset($parts[1]) && $parts[1] !== '' ? $page . '?' . $parts[1] : $page;
}

/**
 * Enforces shopkeeper authentication on protected pages.
 * Redirects unauthenticated visitors cleanly to login.php.
 */
function requireShopkeeperAuth(): void
{
    startSecureSession();

    if (isShopkeeperLoggedIn()) {
        return;
    }

    $redirect = 'login.php';
    if (($_SERVER['REQUEST_METHOD'] ?? 'GET') === 'GET') {
        $script = basename((string) ($_SERVER['PHP_SELF'] ?? 'index.php'));
        $qs     = (string) ($_SERVER['QUERY_STRING'] ?? '');
        $target = $qs !== '' ? $script . '?' . $qs : $script;
        $safe   = getSafeNextUrl($target);
        if ($safe !== 'index.php') {
            $redirect .= '?next=' . urlencode($safe);
        }
    }

    header('Location: ' . $redirect);
    exit;
}

/**
 * Establishes a freshly regenerated authenticated shopkeeper session.
 */
function loginShopkeeperSession(array $user): void
{
    startSecureSession();
    // Regenerate session ID on login to prevent session fixation attacks
    session_regenerate_id(true);

    $_SESSION['shopkeeper_id']       = (int) $user['id'];
    $_SESSION['shopkeeper_username'] = (string) $user['username'];
    $_SESSION['shopkeeper_name']     = (string) $user['full_name'];
    $_SESSION['shopkeeper_role']     = (string) ($user['role'] ?? 'shopkeeper');
    $_SESSION['last_activity']       = time();
    $_SESSION['csrf_token']          = bin2hex(random_bytes(32));
}

/**
 * Completely destroys the current shopkeeper session and expires its cookie.
 */
function logoutShopkeeperSession(): void
{
    startSecureSession();
    $_SESSION = [];

    if (ini_get('session.use_cookies')) {
        $params = session_get_cookie_params();
        setcookie(
            session_name(),
            '',
            [
                'expires'  => time() - 42000,
                'path'     => $params['path'] ?: '/',
                'domain'   => $params['domain'] ?: '',
                'secure'   => (bool) $params['secure'],
                'httponly' => (bool) $params['httponly'],
                'samesite' => $params['samesite'] ?: 'Lax',
            ]
        );
    }

    session_destroy();
}
