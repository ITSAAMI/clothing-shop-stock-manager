<?php
/**
 * Step 1: Database Connection Test Page
 * Verifies that PHP can connect to MySQL using config/db.php
 * and run a real MySQLi prepared statement.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';

$is_connected = false;
$db_info = null;

if ($conn instanceof mysqli) {
    try {
        // Run a real prepared statement to verify the active database and server version
        $stmt = $conn->prepare('SELECT DATABASE() AS db_name, VERSION() AS server_version');
        $stmt->execute();
        $result = $stmt->get_result();
        $db_info = $result->fetch_assoc();
        $stmt->close();

        if ($db_info && !empty($db_info['db_name'])) {
            $is_connected = true;
        }
    } catch (mysqli_sql_exception $e) {
        $db_error = $e->getMessage();
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Step 1: Database Connection Test</title>
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
        crossorigin="anonymous"
    >
</head>
<body class="bg-light">
    <main class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                <div class="card shadow-sm">
                    <div class="card-header bg-dark text-white">
                        <h1 class="h5 mb-0">Clothing Shop Stock Manager &mdash; Connection Test</h1>
                    </div>
                    <div class="card-body">
                        <?php if ($is_connected): ?>
                            <div class="alert alert-success mb-4" role="alert">
                                <strong>Success!</strong> Connected to MySQL using PHP MySQLi.
                            </div>

                            <dl class="row mb-0">
                                <dt class="col-sm-5">Database Name</dt>
                                <dd class="col-sm-7"><code><?= htmlspecialchars($db_info['db_name'], ENT_QUOTES, 'UTF-8') ?></code></dd>

                                <dt class="col-sm-5">MySQL Server Version</dt>
                                <dd class="col-sm-7"><?= htmlspecialchars($db_info['server_version'], ENT_QUOTES, 'UTF-8') ?></dd>

                                <dt class="col-sm-5">Host</dt>
                                <dd class="col-sm-7"><?= htmlspecialchars($conn->host_info, ENT_QUOTES, 'UTF-8') ?></dd>

                                <dt class="col-sm-5">Character Set</dt>
                                <dd class="col-sm-7 mb-0"><?= htmlspecialchars($conn->character_set_name(), ENT_QUOTES, 'UTF-8') ?></dd>
                            </dl>
                        <?php else: ?>
                            <div class="alert alert-danger" role="alert">
                                <strong>Connection Failed!</strong> Could not connect to <code>clothing_shop_db</code>.
                            </div>

                            <p class="mb-2"><strong>Error Details:</strong></p>
                            <pre class="bg-body-secondary p-3 rounded small mb-3"><?= htmlspecialchars($db_error !== '' ? $db_error : 'Unknown database connection error.', ENT_QUOTES, 'UTF-8') ?></pre>

                            <p class="small text-muted mb-0">
                                Check that <strong>MySQL</strong> is running in XAMPP Control Panel and that you have imported
                                <code>database/database.sql</code> in phpMyAdmin.
                            </p>
                        <?php endif; ?>
                    </div>
                </div>
            </div>
        </div>
    </main>
</body>
</html>
