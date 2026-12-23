<?php
/**
 * Step 16: Shopkeeper Login Page
 * Verifies shopkeeper credentials against the `users` table using MySQLi prepared
 * statements and PHP `password_verify()`, regenerating the session ID on sign-in.
 */

require_once __DIR__ . '/includes/auth.php';
require_once __DIR__ . '/config/db.php';

startSecureSession();

$next_url = getSafeNextUrl($_POST['next'] ?? ($_GET['next'] ?? 'index.php'));

// Redirect already-authenticated shopkeepers straight to their dashboard
if (isShopkeeperLoggedIn()) {
    header('Location: ' . $next_url);
    exit;
}

$notice_message = '';
if (isset($_GET['signed_out']) && $_GET['signed_out'] === '1') {
    $notice_message = 'You have been signed out safely.';
} elseif (!empty($_SESSION['auth_notice'])) {
    $notice_message = (string) $_SESSION['auth_notice'];
    unset($_SESSION['auth_notice']);
}

$username      = '';
$error_message = '';

// Brute-force login cooldown (5 failed attempts -> 2-minute lock)
$max_attempts   = 5;
$lockout_secs   = 120;
$failed_count   = (int) ($_SESSION['login_fail_count'] ?? 0);
$locked_until   = (int) ($_SESSION['login_locked_until'] ?? 0);

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $submitted_token = (string) ($_POST['csrf_token'] ?? '');
    if (!hash_equals($_SESSION['csrf_token'], $submitted_token)) {
        $error_message = 'Your session expired. Please refresh the page and try again.';
    } elseif ($locked_until > time()) {
        $wait_secs     = $locked_until - time();
        $error_message = "Too many failed sign-in attempts. Please wait {$wait_secs} seconds before trying again.";
    } else {
        $username = trim((string) ($_POST['username'] ?? ''));
        $password = (string) ($_POST['password'] ?? '');

        if ($username === '' || $password === '') {
            $error_message = 'Please enter both your username and password.';
        } elseif (!($conn instanceof mysqli)) {
            $error_message = 'Store service is temporarily unavailable. Please try again in a moment.';
        } else {
            try {
                $stmt = $conn->prepare(
                    'SELECT id, username, full_name, password_hash, role FROM users WHERE username = ? LIMIT 1'
                );
                $stmt->bind_param('s', $username);
                $stmt->execute();
                $user = $stmt->get_result()->fetch_assoc();
                $stmt->close();

                if ($user && password_verify($password, (string) $user['password_hash'])) {
                    unset($_SESSION['login_fail_count'], $_SESSION['login_locked_until']);
                    loginShopkeeperSession($user);
                    header('Location: ' . $next_url);
                    exit;
                }

                $failed_count++;
                $_SESSION['login_fail_count'] = $failed_count;
                if ($failed_count >= $max_attempts) {
                    $_SESSION['login_locked_until'] = time() + $lockout_secs;
                    $_SESSION['login_fail_count']   = 0;
                    $error_message = 'Too many failed sign-in attempts. Login is temporarily locked for 2 minutes.';
                } else {
                    $remaining     = $max_attempts - $failed_count;
                    $error_message = "Invalid username or password. ({$remaining} attempt" . ($remaining === 1 ? '' : 's') . ' remaining)';
                }
            } catch (mysqli_sql_exception $e) {
                $error_message = 'Could not sign in right now. Please try again shortly.';
            }
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopkeeper Sign In — Syed &amp; Sons</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link
        href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap"
        rel="stylesheet"
    >
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
        crossorigin="anonymous"
    >
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
        rel="stylesheet"
    >
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="d-flex flex-column min-vh-100">
    <!-- Top Bar with Public Storefront Return Link -->
    <div class="top-utility-bar py-2 px-3">
        <div class="container d-flex justify-content-between align-items-center">
            <a class="brand-wordmark" href="store.php">
                <span class="brand-icon-box" style="width: 34px; height: 34px; font-size: 1rem;" aria-hidden="true">
                    <i class="bi bi-bag-check-fill"></i>
                </span>
                <span class="brand-title-main fs-6">
                    Syed <span class="brand-title-accent">&amp; Sons</span>
                </span>
            </a>
            <a href="store.php" class="top-utility-link">
                <i class="bi bi-arrow-left me-1" aria-hidden="true"></i>Back to Public Storefront
            </a>
        </div>
    </div>

    <main class="flex-grow-1 d-flex align-items-center justify-content-center p-3 p-md-4">
        <div class="auth-card-wrapper w-100">
            <div class="card border-0 shadow-sm overflow-hidden">
                <div class="auth-card-banner p-4 text-white">
                    <span class="hero-eyebrow mb-2">
                        <i class="bi bi-shield-lock" aria-hidden="true"></i>
                        Shopkeeper Access
                    </span>
                    <h1 class="h4 fw-bold mb-1">Sign In to Syed &amp; Sons</h1>
                    <p class="small mb-0 opacity-75">
                        Manage your clothing inventory, stock levels, and daily sales.
                    </p>
                </div>

                <div class="card-body p-4 p-md-5">
                    <?php if ($notice_message !== ''): ?>
                        <div class="alert alert-success" role="status">
                            <i class="bi bi-check-circle-fill me-2" aria-hidden="true"></i>
                            <?= htmlspecialchars($notice_message, ENT_QUOTES, 'UTF-8') ?>
                        </div>
                    <?php endif; ?>

                    <?php if ($error_message !== ''): ?>
                        <div class="alert alert-danger" role="alert">
                            <i class="bi bi-exclamation-octagon-fill me-2" aria-hidden="true"></i>
                            <?= htmlspecialchars($error_message, ENT_QUOTES, 'UTF-8') ?>
                        </div>
                    <?php endif; ?>

                    <form method="POST" action="login.php" novalidate>
                        <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($_SESSION['csrf_token'], ENT_QUOTES, 'UTF-8') ?>">
                        <input type="hidden" name="next" value="<?= htmlspecialchars($next_url, ENT_QUOTES, 'UTF-8') ?>">

                        <div class="mb-3">
                            <label for="username" class="form-label fw-semibold">Username</label>
                            <input
                                type="text"
                                id="username"
                                name="username"
                                class="form-control"
                                autocomplete="username"
                                autocapitalize="none"
                                spellcheck="false"
                                required
                                autofocus
                                placeholder="Enter your username"
                                value="<?= htmlspecialchars($username, ENT_QUOTES, 'UTF-8') ?>"
                            >
                        </div>

                        <div class="mb-4">
                            <label for="password" class="form-label fw-semibold">Password</label>
                            <div class="input-group">
                                <input
                                    type="password"
                                    id="password"
                                    name="password"
                                    class="form-control"
                                    autocomplete="current-password"
                                    required
                                    placeholder="Enter your password"
                                >
                                <button
                                    type="button"
                                    class="btn btn-outline-secondary"
                                    data-toggle-password="password"
                                    aria-label="Show password"
                                    aria-pressed="false"
                                >
                                    <i class="bi bi-eye" aria-hidden="true"></i>
                                </button>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary w-100 py-2">
                            <i class="bi bi-box-arrow-in-right me-1" aria-hidden="true"></i>
                            Sign In to Dashboard
                        </button>
                    </form>

                    <div class="text-center mt-4 pt-3 border-top">
                        <a href="store.php" class="small text-decoration-none d-inline-block mb-3">
                            <i class="bi bi-shop me-1" aria-hidden="true"></i>
                            Browse the Public Clothing Storefront
                        </a>
                        <div class="d-flex align-items-center justify-content-center gap-2 pt-2 border-top text-start">
                            <img
                                src="assets/images/developer_amir.png?v=2"
                                alt="Syed Amir Hayat Kakakhel"
                                width="36"
                                height="36"
                                class="rounded-circle border"
                                style="object-fit: cover; object-position: center 12%; background: #e2e8f0;"
                            >
                            <div class="small lh-sm">
                                <div class="fw-bold text-dark">Syed Amir Hayat Kakakhel</div>
                                <div class="text-muted" style="font-size: 0.74rem;">System Designer &amp; Software Engineer &middot; <a href="https://wa.me/923119899940" target="_blank" rel="noopener noreferrer" class="text-success text-decoration-none fw-semibold">0311-9899940</a></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"
    ></script>
    <script src="assets/js/main.js"></script>
</body>
</html>
