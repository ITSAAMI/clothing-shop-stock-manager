<?php
/**
 * Public Demo Access & Lead-Capture Gate — Syed & Sons
 * Collects prospective buyer / visitor details into MySQL (`demo_leads`)
 * before unlocking direct access to the live Storefront Demo (`store.php`)
 * and WhatsApp contact with Syed Amir Hayat Kakakhel.
 */

require_once __DIR__ . '/includes/auth.php';
require_once __DIR__ . '/config/db.php';

startSecureSession();

if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}

// Auto-create `demo_leads` table if it does not exist yet (works seamlessly on local & InfinityFree)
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
        // Handled cleanly on submission below
    }
}

$allowed_plans = [
    'Special Offer — Best Software in $300 / PKR 85,000 for All',
    'Standard Complete License — $350 / PKR 98,000',
    'Custom Branded Store & Hosting Setup',
];

$form = [
    'full_name'       => '',
    'business_name'   => '',
    'whatsapp_phone'  => '',
    'city'            => '',
    'email'           => '',
    'interested_plan' => $allowed_plans[0],
];
$errors = [];

$source_ref = preg_replace('/[^a-zA-Z0-9_-]/', '', (string) ($_GET['ref'] ?? ($_POST['source'] ?? 'github')));
if ($source_ref === '') {
    $source_ref = 'direct';
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $submitted_token = (string) ($_POST['csrf_token'] ?? '');
    if (!hash_equals((string) $_SESSION['csrf_token'], $submitted_token)) {
        $errors[] = 'Your session expired. Please refresh and submit again.';
    } else {
        $form['full_name']       = trim((string) ($_POST['full_name'] ?? ''));
        $form['business_name']   = trim((string) ($_POST['business_name'] ?? ''));
        $form['whatsapp_phone']  = trim((string) ($_POST['whatsapp_phone'] ?? ''));
        $form['city']            = trim((string) ($_POST['city'] ?? ''));
        $form['email']           = trim((string) ($_POST['email'] ?? ''));
        $plan_in                 = trim((string) ($_POST['interested_plan'] ?? $allowed_plans[0]));
        $form['interested_plan'] = in_array($plan_in, $allowed_plans, true) ? $plan_in : $allowed_plans[0];

        if ($form['full_name'] === '' || mb_strlen($form['full_name']) < 2) {
            $errors[] = 'Please enter your full name.';
        }
        if ($form['business_name'] === '' || mb_strlen($form['business_name']) < 2) {
            $errors[] = 'Please enter your shop or business name.';
        }
        $phone_digits = preg_replace('/\D+/', '', $form['whatsapp_phone']);
        if ($form['whatsapp_phone'] === '' || strlen((string) $phone_digits) < 7 || strlen((string) $phone_digits) > 16) {
            $errors[] = 'Please enter a valid WhatsApp or phone number (7–16 digits).';
        }
        if ($form['city'] === '' || mb_strlen($form['city']) < 2) {
            $errors[] = 'Please enter your city / country.';
        }
        if ($form['email'] !== '' && filter_var($form['email'], FILTER_VALIDATE_EMAIL) === false) {
            $errors[] = 'Please enter a valid email address (or leave it blank).';
        }

        if (empty($errors)) {
            if (!($conn instanceof mysqli)) {
                $errors[] = 'Demo registration service is temporarily unavailable. Please try again shortly.';
            } else {
                try {
                    $stmt = $conn->prepare('
                        INSERT INTO demo_leads (full_name, business_name, whatsapp_phone, city, email, interested_plan, source)
                        VALUES (?, ?, ?, ?, ?, ?, ?)
                    ');
                    $stmt->bind_param(
                        'sssssss',
                        $form['full_name'],
                        $form['business_name'],
                        $form['whatsapp_phone'],
                        $form['city'],
                        $form['email'],
                        $form['interested_plan'],
                        $source_ref
                    );
                    $stmt->execute();
                    $stmt->close();

                    $_SESSION['demo_unlocked'] = true;
                    $_SESSION['demo_visitor']  = [
                        'full_name'       => $form['full_name'],
                        'business_name'   => $form['business_name'],
                        'whatsapp_phone'  => $form['whatsapp_phone'],
                        'city'            => $form['city'],
                        'interested_plan' => $form['interested_plan'],
                    ];

                    header('Location: demo.php?unlocked=1');
                    exit;
                } catch (mysqli_sql_exception $e) {
                    $errors[] = 'Could not save your details right now. Please try again.';
                }
            }
        }
    }
}

$is_unlocked  = !empty($_SESSION['demo_unlocked']) && isset($_GET['unlocked']);
$visitor      = $_SESSION['demo_visitor'] ?? null;
$wa_inquiry   = 'Assalam-o-Alaikum Syed Amir Hayat Kakakhel! I just registered for the Syed & Sons Clothing Software Demo.';
if (is_array($visitor)) {
    $wa_inquiry = "Assalam-o-Alaikum Syed Amir Hayat Kakakhel!\n"
        . "I just unlocked the Syed & Sons Clothing Software Live Demo.\n"
        . "Name: " . ($visitor['full_name'] ?? '') . "\n"
        . "Shop/Business: " . ($visitor['business_name'] ?? '') . "\n"
        . "City: " . ($visitor['city'] ?? '') . "\n"
        . "Package: " . ($visitor['interested_plan'] ?? '') . "\n"
        . "Please share the Admin Dashboard tour and details for the $300 Special Offer.";
}
$wa_href = 'https://wa.me/923119899940?text=' . rawurlencode($wa_inquiry);
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Request Live Demo — Syed &amp; Sons Clothing Shop Software</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
        crossorigin="anonymous"
    >
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css?v=3">
    <style>
        body.demo-gate-body {
            background: linear-gradient(135deg, #0b1736 0%, #162a5c 48%, #1e3a8a 100%);
            min-height: 100vh;
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
        }
        .demo-hero-panel {
            background: rgba(255, 255, 255, 0.06);
            border: 1px solid rgba(255, 255, 255, 0.14);
            border-radius: 20px;
            color: #ffffff;
            backdrop-filter: blur(8px);
        }
        .demo-price-ribbon {
            background: linear-gradient(135deg, #dc2626 0%, #b91c1c 100%);
            border: 1px solid rgba(253, 224, 71, 0.45);
            border-radius: 16px;
            padding: 16px 20px;
        }
        .demo-form-card {
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 24px 60px rgba(3, 10, 32, 0.35);
            border: 0;
        }
        .demo-check-item {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            font-size: 0.92rem;
            color: rgba(255, 255, 255, 0.9);
            margin-bottom: 10px;
        }
        .demo-check-item i {
            color: #fde047;
            margin-top: 2px;
        }
    </style>
</head>
<body class="demo-gate-body d-flex flex-column justify-content-center py-4 py-lg-5 px-3">
    <div class="container" style="max-width: 1080px;">
        <div class="row g-4 align-items-center">
            <!-- Left Column: Product Value, Pricing ($350 -> $300 Offer) & Developer Info -->
            <div class="col-lg-6">
                <div class="demo-hero-panel p-4 p-lg-5">
                    <div class="d-inline-flex align-items-center gap-2 px-3 py-1 rounded-pill mb-3" style="background: rgba(253, 224, 71, 0.16); color: #fde047; font-size: 0.78rem; font-weight: 700; letter-spacing: 0.04em;">
                        <i class="bi bi-stars" aria-hidden="true"></i>
                        LIVE INTERACTIVE SOFTWARE DEMO
                    </div>

                    <h1 class="h2 fw-bold mb-2">
                        Syed &amp; Sons &mdash; Clothing Shop Stock Manager &amp; E-Commerce Store
                    </h1>
                    <p class="mb-4" style="color: rgba(255, 255, 255, 0.78); font-size: 0.95rem;">
                        A complete PHP &amp; MySQL retail suite built for boutiques, bridal studios, and clothing shops: 24/7 customer storefront, real-time stock control, PKR profit analytics, and printable receipts.
                    </p>

                    <!-- Simple & Clear Pricing Box -->
                    <div class="demo-price-ribbon mb-4">
                        <div class="d-flex flex-wrap align-items-baseline justify-content-between gap-2 mb-1">
                            <span class="badge text-bg-warning text-dark fw-bold">SPECIAL LAUNCH OFFER</span>
                            <span class="small text-white-50">One-Time License &middot; No Monthly Fee</span>
                        </div>
                        <div class="d-flex flex-wrap align-items-baseline gap-2 mt-2">
                            <span class="display-6 fw-bold text-warning mb-0">$300</span>
                            <span class="fs-5 fw-bold text-white">/ PKR 85,000</span>
                            <span class="small text-white-50 text-decoration-line-through ms-1">$350 / PKR 98,000</span>
                        </div>
                        <div class="mt-2">
                            <span class="badge bg-white text-danger fw-bold">Best Software in $300 (Rs. 85,000) for All</span>
                        </div>
                        <div class="small mt-2" style="color: rgba(255, 255, 255, 0.92);">
                            Standard price <strong>$350 (PKR 98,000)</strong> &mdash; get full software, storefront, admin dashboard, setup support &amp; English/Urdu manuals for just <strong>$300 (PKR 85,000)</strong>.
                        </div>
                    </div>

                    <div class="mb-4">
                        <div class="demo-check-item">
                            <i class="bi bi-check-circle-fill" aria-hidden="true"></i>
                            <span><strong>250+ Product Multi-Image Catalog</strong> with Bridal, Formal &amp; Pret collections + <code>% OFF</code> sale badges</span>
                        </div>
                        <div class="demo-check-item">
                            <i class="bi bi-check-circle-fill" aria-hidden="true"></i>
                            <span><strong>Real-Time Stock IN/OUT &amp; Low-Stock Alerts</strong> with zero negative-stock errors</span>
                        </div>
                        <div class="demo-check-item">
                            <i class="bi bi-check-circle-fill" aria-hidden="true"></i>
                            <span><strong>Live Sales, Net Profit Analytics &amp; Printable Receipts</strong> + Excel CSV exports</span>
                        </div>
                        <div class="demo-check-item">
                            <i class="bi bi-check-circle-fill" aria-hidden="true"></i>
                            <span><strong>Direct WhatsApp Orders &amp; Hardened Security</strong> (bcrypt, lockout, headers)</span>
                        </div>
                    </div>

                    <!-- Developer Card -->
                    <div class="d-flex align-items-center gap-3 pt-3 border-top" style="border-color: rgba(255,255,255,0.16) !important;">
                        <img
                            src="assets/images/developer_amir.png?v=2"
                            alt="Syed Amir Hayat Kakakhel — System Designer and Software Engineer"
                            width="52"
                            height="52"
                            class="rounded-circle object-fit-cover border border-2 border-warning"
                            style="object-position: top center;"
                        >
                        <div class="min-w-0">
                            <div class="fw-bold text-white">Syed Amir Hayat Kakakhel</div>
                            <div class="small" style="color: rgba(255,255,255,0.75);">System Designer &amp; Software Engineer &middot; Nowshera, Pakistan</div>
                            <a href="https://wa.me/923119899940" target="_blank" rel="noopener noreferrer" class="small text-warning text-decoration-none fw-semibold d-inline-block mb-2">
                                <i class="bi bi-whatsapp me-1" aria-hidden="true"></i>WhatsApp: 0311-9899940
                            </a>
                            <div class="d-flex flex-wrap gap-2" style="font-size: 0.82rem;">
                                <a href="https://syedamir.com/" target="_blank" rel="noopener noreferrer" class="text-white-50 text-decoration-none" title="Portfolio"><i class="bi bi-globe2"></i> Web</a>
                                <a href="https://linkedin.com/in/itsaami" target="_blank" rel="noopener noreferrer" class="text-white-50 text-decoration-none" title="LinkedIn"><i class="bi bi-linkedin"></i> LinkedIn</a>
                                <a href="https://github.com/ITSAAMI" target="_blank" rel="noopener noreferrer" class="text-white-50 text-decoration-none" title="GitHub"><i class="bi bi-github"></i> GitHub</a>
                                <a href="https://www.kaggle.com/itsaami" target="_blank" rel="noopener noreferrer" class="text-white-50 text-decoration-none" title="Kaggle"><i class="bi bi-bar-chart-fill"></i> Kaggle</a>
                                <a href="https://www.youtube.com/@itsaami" target="_blank" rel="noopener noreferrer" class="text-white-50 text-decoration-none" title="YouTube"><i class="bi bi-youtube"></i> YouTube</a>
                                <a href="https://instagram.com/syed__aami" target="_blank" rel="noopener noreferrer" class="text-white-50 text-decoration-none" title="Instagram"><i class="bi bi-instagram"></i> IG</a>
                                <a href="https://facebook.com/itsaami" target="_blank" rel="noopener noreferrer" class="text-white-50 text-decoration-none" title="Facebook"><i class="bi bi-facebook"></i> FB</a>
                                <a href="https://x.com/its_aami" target="_blank" rel="noopener noreferrer" class="text-white-50 text-decoration-none" title="X"><i class="bi bi-twitter-x"></i> X</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Column: Lead-Capture Gate Form OR Unlocked Demo Access -->
            <div class="col-lg-6">
                <div class="demo-form-card p-4 p-lg-5">
                    <?php if ($is_unlocked): ?>
                        <div class="text-center py-2">
                            <div class="d-inline-flex align-items-center justify-content-center rounded-circle bg-success-subtle text-success mb-3" style="width: 68px; height: 68px;">
                                <i class="bi bi-unlock-fill fs-2" aria-hidden="true"></i>
                            </div>
                            <h2 class="h4 fw-bold text-dark mb-2">
                                Welcome<?= is_array($visitor) && !empty($visitor['full_name']) ? ', ' . htmlspecialchars((string) $visitor['full_name'], ENT_QUOTES, 'UTF-8') : '' ?>! Demo Unlocked
                            </h2>
                            <p class="text-muted small mb-4">
                                Thank you for sharing your details. Click below to explore the full live <strong>Syed &amp; Sons</strong> Storefront Demo right now, or message us on WhatsApp for a guided Admin Dashboard tour &amp; the <strong>$300</strong> launch offer.
                            </p>

                            <div class="d-grid gap-3 mb-4">
                                <a href="store.php" class="btn btn-primary btn-lg fw-bold py-3">
                                    <i class="bi bi-shop-window me-2" aria-hidden="true"></i>Launch Live Storefront Demo
                                    <i class="bi bi-arrow-right ms-2" aria-hidden="true"></i>
                                </a>
                                <a href="<?= htmlspecialchars($wa_href, ENT_QUOTES, 'UTF-8') ?>" target="_blank" rel="noopener noreferrer" class="btn btn-success btn-lg fw-semibold py-2">
                                    <i class="bi bi-whatsapp me-2" aria-hidden="true"></i>Request Admin Demo &amp; $300 Offer on WhatsApp
                                </a>
                            </div>

                            <div class="p-3 rounded-3 bg-light border text-start small">
                                <div class="fw-bold text-dark mb-1">
                                    <i class="bi bi-info-circle text-primary me-1" aria-hidden="true"></i>What you can test inside the Live Demo:
                                </div>
                                <ul class="mb-0 ps-3 text-muted">
                                    <li>Browse <strong>256 products</strong> across <strong>19 categories</strong> with live search &amp; filters</li>
                                    <li>Click any Bridal or Pret dress to test the <strong>multi-image gallery</strong> &amp; <code>% OFF</code> pricing</li>
                                    <li>Test the mobile-friendly <strong>11.11 Urdu Sale banner</strong> &amp; 1-click WhatsApp order flow</li>
                                </ul>
                            </div>

                            <div class="mt-3">
                                <a href="demo.php" class="small text-muted text-decoration-none">Register another business inquiry</a>
                            </div>
                        </div>
                    <?php else: ?>
                        <div class="mb-4">
                            <span class="badge bg-primary-subtle text-primary fw-semibold mb-2">STEP 1 OF 2 &middot; INSTANT ACCESS</span>
                            <h2 class="h4 fw-bold text-dark mb-1">Enter Your Details to Open Live Demo</h2>
                            <p class="text-muted small mb-0">
                                Fill in this quick 15-second form so we know who is testing our software, and your live demo unlocks immediately.
                            </p>
                        </div>

                        <?php if (!empty($errors)): ?>
                            <div class="alert alert-danger py-2 px-3 small" role="alert">
                                <ul class="mb-0 ps-3">
                                    <?php foreach ($errors as $err): ?>
                                        <li><?= htmlspecialchars($err, ENT_QUOTES, 'UTF-8') ?></li>
                                    <?php endforeach; ?>
                                </ul>
                            </div>
                        <?php endif; ?>

                        <form method="POST" action="demo.php?ref=<?= urlencode($source_ref) ?>" novalidate>
                            <input type="hidden" name="csrf_token" value="<?= htmlspecialchars((string) $_SESSION['csrf_token'], ENT_QUOTES, 'UTF-8') ?>">
                            <input type="hidden" name="source" value="<?= htmlspecialchars($source_ref, ENT_QUOTES, 'UTF-8') ?>">

                            <div class="mb-3">
                                <label for="full_name" class="form-label small fw-semibold">Full Name <span class="text-danger">*</span></label>
                                <input
                                    type="text"
                                    class="form-control"
                                    id="full_name"
                                    name="full_name"
                                    placeholder="e.g. Muhammad Usman"
                                    value="<?= htmlspecialchars($form['full_name'], ENT_QUOTES, 'UTF-8') ?>"
                                    required
                                    maxlength="120"
                                >
                            </div>

                            <div class="mb-3">
                                <label for="business_name" class="form-label small fw-semibold">Shop / Business Name <span class="text-danger">*</span></label>
                                <input
                                    type="text"
                                    class="form-control"
                                    id="business_name"
                                    name="business_name"
                                    placeholder="e.g. Al-Noor Boutique &amp; Fabrics"
                                    value="<?= htmlspecialchars($form['business_name'], ENT_QUOTES, 'UTF-8') ?>"
                                    required
                                    maxlength="150"
                                >
                            </div>

                            <div class="row g-3 mb-3">
                                <div class="col-sm-6">
                                    <label for="whatsapp_phone" class="form-label small fw-semibold">WhatsApp / Phone <span class="text-danger">*</span></label>
                                    <input
                                        type="tel"
                                        class="form-control"
                                        id="whatsapp_phone"
                                        name="whatsapp_phone"
                                        placeholder="e.g. 0300-1234567"
                                        value="<?= htmlspecialchars($form['whatsapp_phone'], ENT_QUOTES, 'UTF-8') ?>"
                                        required
                                        maxlength="40"
                                    >
                                </div>
                                <div class="col-sm-6">
                                    <label for="city" class="form-label small fw-semibold">City / Country <span class="text-danger">*</span></label>
                                    <input
                                        type="text"
                                        class="form-control"
                                        id="city"
                                        name="city"
                                        placeholder="e.g. Peshawar, Pakistan"
                                        value="<?= htmlspecialchars($form['city'], ENT_QUOTES, 'UTF-8') ?>"
                                        required
                                        maxlength="100"
                                    >
                                </div>
                            </div>

                            <div class="mb-3">
                                <label for="email" class="form-label small fw-semibold">Email Address <span class="text-muted fw-normal">(Optional)</span></label>
                                <input
                                    type="email"
                                    class="form-control"
                                    id="email"
                                    name="email"
                                    placeholder="you@example.com"
                                    value="<?= htmlspecialchars($form['email'], ENT_QUOTES, 'UTF-8') ?>"
                                    maxlength="160"
                                >
                            </div>

                            <div class="mb-4">
                                <label for="interested_plan" class="form-label small fw-semibold">Interested Package</label>
                                <select class="form-select" id="interested_plan" name="interested_plan">
                                    <?php foreach ($allowed_plans as $plan_opt): ?>
                                        <option value="<?= htmlspecialchars($plan_opt, ENT_QUOTES, 'UTF-8') ?>"<?= $form['interested_plan'] === $plan_opt ? ' selected' : '' ?>>
                                            <?= htmlspecialchars($plan_opt, ENT_QUOTES, 'UTF-8') ?>
                                        </option>
                                    <?php endforeach; ?>
                                </select>
                            </div>

                            <div class="d-grid">
                                <button type="submit" class="btn btn-primary btn-lg fw-bold py-3">
                                    <i class="bi bi-unlock me-2" aria-hidden="true"></i>Unlock Live Demo Now
                                </button>
                            </div>

                            <p class="text-center text-muted mt-3 mb-0" style="font-size: 0.78rem;">
                                <i class="bi bi-shield-check text-success me-1" aria-hidden="true"></i>
                                Your information is kept private and only used to assist with your demo &amp; software inquiry.
                            </p>
                        </form>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
