<?php
/**
 * Demo Leads Inbox — Syed & Sons Admin Panel
 * Auth-protected shopkeeper page displaying all visitors who submitted their
 * contact information on `demo.php` before unlocking the live demo.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';

$page_title  = 'Demo Leads — Syed & Sons Clothing Manager';
$active_page = 'demo_leads';

if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}

// Ensure demo_leads table exists
if ($conn instanceof mysqli) {
    try {
        $conn->query("
            CREATE TABLE IF NOT EXISTS demo_leads (
                id INT UNSIGNED NOT NULL AUTO_INCREMENT,
                full_name VARCHAR(120) NOT NULL,
                business_name VARCHAR(150) NOT NULL,
                whatsapp_phone VARCHAR(40) NOT NULL,
                city VARCHAR(100) NOT NULL,
                email VARCHAR(160) NOT NULL DEFAULT '',
                interested_plan VARCHAR(100) NOT NULL DEFAULT 'Special Offer ($300 for All)',
                source VARCHAR(60) NOT NULL DEFAULT 'github',
                created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                PRIMARY KEY (id),
                INDEX idx_demo_leads_created (created_at)
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
        ");
    } catch (mysqli_sql_exception $e) {
        // Handled below
    }
}

// CSV Export (Auth-protected & formula-injection safe)
if (isset($_GET['export']) && $_GET['export'] === 'csv' && ($conn instanceof mysqli)) {
    $safeCell = static function (string $val): string {
        if ($val !== '' && in_array($val[0], ['=', '+', '-', '@', "\t", "\r"], true)) {
            return "'" . $val;
        }
        return $val;
    };

    header('Content-Type: text/csv; charset=utf-8');
    header('Content-Disposition: attachment; filename="syed-sons-demo-leads-' . date('Y-m-d') . '.csv"');
    $out = fopen('php://output', 'w');
    if ($out !== false) {
        fwrite($out, "\xEF\xBB\xBF");
        fputcsv($out, ['ID', 'Full Name', 'Shop / Business', 'WhatsApp / Phone', 'City', 'Email', 'Interested Plan', 'Source', 'Submitted At']);
        $res = $conn->query('SELECT id, full_name, business_name, whatsapp_phone, city, email, interested_plan, source, created_at FROM demo_leads ORDER BY id DESC');
        while ($row = $res->fetch_assoc()) {
            fputcsv($out, [
                (int) $row['id'],
                $safeCell((string) $row['full_name']),
                $safeCell((string) $row['business_name']),
                $safeCell((string) $row['whatsapp_phone']),
                $safeCell((string) $row['city']),
                $safeCell((string) $row['email']),
                $safeCell((string) $row['interested_plan']),
                $safeCell((string) $row['source']),
                (string) $row['created_at'],
            ]);
        }
        fclose($out);
    }
    exit;
}

// Delete a single lead (POST + CSRF verified)
$flash_success = '';
$flash_error   = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST' && ($_POST['action'] ?? '') === 'delete_lead') {
    $token = (string) ($_POST['csrf_token'] ?? '');
    $delId = (int) ($_POST['lead_id'] ?? 0);
    if (!hash_equals((string) $_SESSION['csrf_token'], $token)) {
        $flash_error = 'Invalid security token. Please try again.';
    } elseif ($delId > 0 && ($conn instanceof mysqli)) {
        try {
            $stmt = $conn->prepare('DELETE FROM demo_leads WHERE id = ?');
            $stmt->bind_param('i', $delId);
            $stmt->execute();
            $stmt->close();
            $flash_success = 'Demo lead removed.';
        } catch (mysqli_sql_exception $e) {
            $flash_error = 'Unable to delete the selected lead.';
        }
    }
}

$leads       = [];
$total_leads = 0;
$today_leads = 0;
$offer_leads = 0;

if ($conn instanceof mysqli) {
    try {
        $res = $conn->query('SELECT id, full_name, business_name, whatsapp_phone, city, email, interested_plan, source, created_at FROM demo_leads ORDER BY id DESC LIMIT 300');
        $leads = $res->fetch_all(MYSQLI_ASSOC);
        $total_leads = count($leads);
        $today_prefix = date('Y-m-d');
        foreach ($leads as $ld) {
            if (str_starts_with((string) $ld['created_at'], $today_prefix)) {
                $today_leads++;
            }
            if (str_contains((string) $ld['interested_plan'], '$300')) {
                $offer_leads++;
            }
        }
    } catch (mysqli_sql_exception $e) {
        $flash_error = 'Could not load demo leads from the database.';
    }
}

require_once __DIR__ . '/includes/header.php';
require_once __DIR__ . '/includes/sidebar.php';
?>

<main class="flex-grow-1 p-3 p-lg-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
        <div>
            <h1 class="h4 fw-bold mb-1">
                <i class="bi bi-person-lines-fill text-primary me-2" aria-hidden="true"></i>Demo Access Leads
            </h1>
            <p class="text-muted small mb-0">
                Visitors who submitted their contact details on <a href="demo.php" target="_blank" rel="noopener noreferrer">demo.php</a> before viewing the live demo.
            </p>
        </div>
        <div class="d-flex gap-2">
            <a href="demo.php" target="_blank" rel="noopener noreferrer" class="btn btn-outline-primary btn-sm">
                <i class="bi bi-box-arrow-up-right me-1" aria-hidden="true"></i>Open Demo Form
            </a>
            <a href="demo_leads.php?export=csv" class="btn btn-success btn-sm">
                <i class="bi bi-file-earmark-spreadsheet me-1" aria-hidden="true"></i>Export CSV
            </a>
        </div>
    </div>

    <?php if ($flash_success !== ''): ?>
        <div class="alert alert-success alert-dismissible fade show py-2 small" role="alert">
            <?= htmlspecialchars($flash_success, ENT_QUOTES, 'UTF-8') ?>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    <?php endif; ?>
    <?php if ($flash_error !== ''): ?>
        <div class="alert alert-danger py-2 small" role="alert">
            <?= htmlspecialchars($flash_error, ENT_QUOTES, 'UTF-8') ?>
        </div>
    <?php endif; ?>

    <!-- KPI Summary Row -->
    <div class="row g-3 mb-4">
        <div class="col-md-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body">
                    <div class="text-muted small fw-semibold">Total Demo Requests</div>
                    <div class="h3 fw-bold text-primary mb-0 stat-value"><?= $total_leads ?></div>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body">
                    <div class="text-muted small fw-semibold">New Today</div>
                    <div class="h3 fw-bold text-success mb-0 stat-value"><?= $today_leads ?></div>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body">
                    <div class="text-muted small fw-semibold">$300 Special Offer Inquiries</div>
                    <div class="h3 fw-bold text-danger mb-0 stat-value"><?= $offer_leads ?></div>
                </div>
            </div>
        </div>
    </div>

    <div class="card border-0 shadow-sm">
        <div class="card-body p-0">
            <?php if (empty($leads)): ?>
                <div class="p-5 text-center text-muted">
                    <i class="bi bi-inbox fs-1 d-block mb-2 opacity-50" aria-hidden="true"></i>
                    <p class="mb-1 fw-semibold">No demo leads captured yet.</p>
                    <p class="small mb-0">Share your Demo Access link (<code>demo.php</code>) on GitHub and WhatsApp to start collecting buyer details.</p>
                </div>
            <?php else: ?>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th scope="col">#</th>
                                <th scope="col">Visitor &amp; Business</th>
                                <th scope="col">WhatsApp / Phone</th>
                                <th scope="col">City</th>
                                <th scope="col">Interested Package</th>
                                <th scope="col">Submitted</th>
                                <th scope="col" class="text-end">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($leads as $ld): ?>
                                <?php
                                $clean_wa = preg_replace('/\D+/', '', (string) $ld['whatsapp_phone']);
                                if (str_starts_with((string) $clean_wa, '0') && strlen((string) $clean_wa) === 11) {
                                    $clean_wa = '92' . substr((string) $clean_wa, 1);
                                }
                                $reply_msg = 'Assalam-o-Alaikum ' . (string) $ld['full_name'] . '! Thank you for testing the Syed & Sons Clothing Shop Software Demo for ' . (string) $ld['business_name'] . '. Let me know if you want a live Admin Panel walkthrough or our $300 Special Offer!';
                                $wa_reply_url = 'https://wa.me/' . $clean_wa . '?text=' . rawurlencode($reply_msg);
                                ?>
                                <tr>
                                    <td class="text-muted small stat-value"><?= (int) $ld['id'] ?></td>
                                    <td>
                                        <div class="fw-semibold text-dark"><?= htmlspecialchars((string) $ld['full_name'], ENT_QUOTES, 'UTF-8') ?></div>
                                        <div class="small text-muted">
                                            <i class="bi bi-shop me-1" aria-hidden="true"></i><?= htmlspecialchars((string) $ld['business_name'], ENT_QUOTES, 'UTF-8') ?>
                                            <?php if ($ld['email'] !== ''): ?>
                                                &middot; <?= htmlspecialchars((string) $ld['email'], ENT_QUOTES, 'UTF-8') ?>
                                            <?php endif; ?>
                                        </div>
                                    </td>
                                    <td class="text-nowrap">
                                        <span class="fw-medium"><?= htmlspecialchars((string) $ld['whatsapp_phone'], ENT_QUOTES, 'UTF-8') ?></span>
                                    </td>
                                    <td><?= htmlspecialchars((string) $ld['city'], ENT_QUOTES, 'UTF-8') ?></td>
                                    <td>
                                        <span class="badge bg-primary-subtle text-primary fw-normal">
                                            <?= htmlspecialchars((string) $ld['interested_plan'], ENT_QUOTES, 'UTF-8') ?>
                                        </span>
                                    </td>
                                    <td class="small text-muted text-nowrap">
                                        <?= htmlspecialchars(date('d M Y, h:i A', strtotime((string) $ld['created_at'])), ENT_QUOTES, 'UTF-8') ?>
                                    </td>
                                    <td class="text-end text-nowrap">
                                        <a href="<?= htmlspecialchars($wa_reply_url, ENT_QUOTES, 'UTF-8') ?>" target="_blank" rel="noopener noreferrer" class="btn btn-sm btn-outline-success me-1" title="Message on WhatsApp">
                                            <i class="bi bi-whatsapp" aria-hidden="true"></i>
                                        </a>
                                        <form method="POST" action="demo_leads.php" class="d-inline" onsubmit="return confirm('Delete this lead?');">
                                            <input type="hidden" name="csrf_token" value="<?= htmlspecialchars((string) $_SESSION['csrf_token'], ENT_QUOTES, 'UTF-8') ?>">
                                            <input type="hidden" name="action" value="delete_lead">
                                            <input type="hidden" name="lead_id" value="<?= (int) $ld['id'] ?>">
                                            <button type="submit" class="btn btn-sm btn-outline-danger" title="Delete lead">
                                                <i class="bi bi-trash" aria-hidden="true"></i>
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            <?php endif; ?>
        </div>
    </div>
</main>

<?php require_once __DIR__ . '/includes/footer.php'; ?>
