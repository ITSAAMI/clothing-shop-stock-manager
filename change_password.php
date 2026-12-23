<?php
/**
 * Step 16: Change Shopkeeper Password Page
 * Allows the signed-in shopkeeper to update their password securely using
 * `password_verify()` on the current password and `password_hash()` on the new one.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';

$page_title  = 'Account Security — Syed & Sons';
$active_page = 'change_password';
$shopkeeper  = getCurrentShopkeeper();

$success_message = '';
if (!empty($_SESSION['flash_success'])) {
    $success_message = (string) $_SESSION['flash_success'];
    unset($_SESSION['flash_success']);
}

$errors        = [];
$general_error = $db_error;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $submitted_token = (string) ($_POST['csrf_token'] ?? '');
    if (!hash_equals($_SESSION['csrf_token'], $submitted_token)) {
        $general_error = 'Your session expired. Please refresh the page and try again.';
    } else {
        $current_password = (string) ($_POST['current_password'] ?? '');
        $new_password     = (string) ($_POST['new_password'] ?? '');
        $confirm_password = (string) ($_POST['confirm_password'] ?? '');

        if ($current_password === '') {
            $errors['current_password'] = 'Please enter your current password.';
        }

        if ($new_password === '') {
            $errors['new_password'] = 'Please enter a new password.';
        } elseif (strlen($new_password) < 8) {
            $errors['new_password'] = 'New password must be at least 8 characters long.';
        } elseif (strlen($new_password) > 128) {
            $errors['new_password'] = 'New password cannot exceed 128 characters.';
        }

        if ($confirm_password === '' || $new_password !== $confirm_password) {
            $errors['confirm_password'] = 'Confirm password must match your new password.';
        }

        if (empty($errors) && $general_error === '') {
            if (!($conn instanceof mysqli)) {
                $general_error = 'Store service is temporarily unavailable. Please try again in a moment.';
            } else {
                try {
                    $user_id = (int) $shopkeeper['id'];
                    $stmt = $conn->prepare('SELECT password_hash FROM users WHERE id = ? LIMIT 1');
                    $stmt->bind_param('i', $user_id);
                    $stmt->execute();
                    $row = $stmt->get_result()->fetch_assoc();
                    $stmt->close();

                    if (!$row || !password_verify($current_password, (string) $row['password_hash'])) {
                        $errors['current_password'] = 'Current password is incorrect.';
                    } elseif ($current_password === $new_password) {
                        $errors['new_password'] = 'Please choose a different password than your current one.';
                    } else {
                        $new_hash = password_hash($new_password, PASSWORD_DEFAULT);
                        $upd = $conn->prepare('UPDATE users SET password_hash = ? WHERE id = ?');
                        $upd->bind_param('si', $new_hash, $user_id);
                        $upd->execute();
                        $upd->close();

                        session_regenerate_id(true);
                        $_SESSION['flash_success'] = 'Your shopkeeper password was updated successfully.';
                        header('Location: change_password.php');
                        exit;
                    }
                } catch (mysqli_sql_exception $e) {
                    $general_error = 'Could not update password right now. Please try again.';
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
        <div class="d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-2 mb-4">
            <div>
                <h1 class="h3 fw-bold mb-1">Account Security</h1>
                <p class="text-muted mb-0">
                    Signed in as <strong><?= htmlspecialchars($shopkeeper['full_name'], ENT_QUOTES, 'UTF-8') ?></strong>
                    (@<?= htmlspecialchars($shopkeeper['username'], ENT_QUOTES, 'UTF-8') ?>).
                </p>
            </div>
            <a href="index.php" class="btn btn-outline-secondary">
                <i class="bi bi-arrow-left me-1" aria-hidden="true"></i>Back to Dashboard
            </a>
        </div>

        <div class="row">
            <div class="col-12 col-lg-7 col-xl-6">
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

                <div class="card">
                    <div class="card-header bg-white py-3">
                        <h2 class="h6 fw-bold mb-0">Change Password</h2>
                    </div>
                    <div class="card-body p-4">
                        <form method="POST" action="change_password.php" novalidate>
                            <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($_SESSION['csrf_token'], ENT_QUOTES, 'UTF-8') ?>">

                            <div class="mb-3">
                                <label for="current_password" class="form-label fw-semibold">
                                    Current Password <span class="text-danger" aria-hidden="true">*</span>
                                </label>
                                <input
                                    type="password"
                                    id="current_password"
                                    name="current_password"
                                    autocomplete="current-password"
                                    required
                                    class="form-control<?= isset($errors['current_password']) ? ' is-invalid' : '' ?>"
                                    aria-invalid="<?= isset($errors['current_password']) ? 'true' : 'false' ?>"
                                    <?= isset($errors['current_password']) ? 'aria-describedby="current_password_error"' : '' ?>
                                >
                                <?php if (isset($errors['current_password'])): ?>
                                    <div id="current_password_error" class="invalid-feedback">
                                        <?= htmlspecialchars($errors['current_password'], ENT_QUOTES, 'UTF-8') ?>
                                    </div>
                                <?php endif; ?>
                            </div>

                            <div class="mb-3">
                                <label for="new_password" class="form-label fw-semibold">
                                    New Password <span class="text-danger" aria-hidden="true">*</span>
                                </label>
                                <div id="new_password_hint" class="form-text mt-0 mb-1">
                                    Use at least 8 characters.
                                </div>
                                <input
                                    type="password"
                                    id="new_password"
                                    name="new_password"
                                    autocomplete="new-password"
                                    minlength="8"
                                    required
                                    class="form-control<?= isset($errors['new_password']) ? ' is-invalid' : '' ?>"
                                    aria-invalid="<?= isset($errors['new_password']) ? 'true' : 'false' ?>"
                                    aria-describedby="new_password_hint<?= isset($errors['new_password']) ? ' new_password_error' : '' ?>"
                                >
                                <?php if (isset($errors['new_password'])): ?>
                                    <div id="new_password_error" class="invalid-feedback">
                                        <?= htmlspecialchars($errors['new_password'], ENT_QUOTES, 'UTF-8') ?>
                                    </div>
                                <?php endif; ?>
                            </div>

                            <div class="mb-4">
                                <label for="confirm_password" class="form-label fw-semibold">
                                    Confirm New Password <span class="text-danger" aria-hidden="true">*</span>
                                </label>
                                <input
                                    type="password"
                                    id="confirm_password"
                                    name="confirm_password"
                                    autocomplete="new-password"
                                    required
                                    class="form-control<?= isset($errors['confirm_password']) ? ' is-invalid' : '' ?>"
                                    aria-invalid="<?= isset($errors['confirm_password']) ? 'true' : 'false' ?>"
                                    <?= isset($errors['confirm_password']) ? 'aria-describedby="confirm_password_error"' : '' ?>
                                >
                                <?php if (isset($errors['confirm_password'])): ?>
                                    <div id="confirm_password_error" class="invalid-feedback">
                                        <?= htmlspecialchars($errors['confirm_password'], ENT_QUOTES, 'UTF-8') ?>
                                    </div>
                                <?php endif; ?>
                            </div>

                            <button type="submit" class="btn btn-primary px-4">
                                <i class="bi bi-shield-check me-1" aria-hidden="true"></i>
                                Update Password
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>

<?php include __DIR__ . '/includes/footer.php'; ?>
