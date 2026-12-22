<?php
/**
 * Step 15: Printable Customer Sale Receipt
 * Loads a recorded sale by ID using a MySQLi prepared statement and displays
 * a clean print-ready receipt.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';

$page_title  = 'Sale Receipt — StyleStock';
$active_page = 'sales';

$sale_id     = filter_var($_GET['id'] ?? '', FILTER_VALIDATE_INT);
$sale        = null;
$query_error = $db_error;

if ($sale_id !== false && $sale_id > 0 && $conn instanceof mysqli) {
    try {
        $stmt = $conn->prepare("
            SELECT
                s.id,
                s.customer_name,
                s.quantity_sold,
                s.unit_selling_price,
                s.total_amount,
                s.notes,
                s.sold_at,
                p.product_name,
                p.category,
                p.size,
                p.color
            FROM sales s
            INNER JOIN products p ON p.id = s.product_id
            WHERE s.id = ?
        ");
        $stmt->bind_param('i', $sale_id);
        $stmt->execute();
        $sale = $stmt->get_result()->fetch_assoc();
        $stmt->close();
    } catch (mysqli_sql_exception $e) {
        $query_error = 'Could not load sale receipt: ' . $e->getMessage();
    }
}

include __DIR__ . '/includes/header.php';
include __DIR__ . '/includes/sidebar.php';
?>

<main id="main-content" class="app-main flex-grow-1 p-3 p-md-4">
    <div class="container-fluid px-0">
        <div class="d-flex justify-content-between align-items-center gap-2 mb-4 d-print-none">
            <a href="sales.php" class="btn btn-outline-secondary">
                <i class="bi bi-arrow-left me-1" aria-hidden="true"></i>Back to Sales
            </a>
            <?php if ($sale): ?>
                <button type="button" id="printReceiptBtn" class="btn btn-primary">
                    <i class="bi bi-printer me-1" aria-hidden="true"></i>Print Receipt
                </button>
            <?php endif; ?>
        </div>

        <?php if ($query_error !== ''): ?>
            <div class="alert alert-danger" role="alert">
                <?= htmlspecialchars($query_error, ENT_QUOTES, 'UTF-8') ?>
            </div>
        <?php elseif (!$sale): ?>
            <div class="card">
                <div class="card-body text-center py-5">
                    <h1 class="h5 fw-bold mb-2">Receipt Not Found</h1>
                    <p class="text-muted mb-3">The requested sale receipt ID does not exist.</p>
                    <a href="sales.php" class="btn btn-primary">Return to Sales</a>
                </div>
            </div>
        <?php else: ?>
            <div class="row justify-content-center">
                <div class="col-12 col-md-8 col-lg-6">
                    <article class="card receipt-card p-4 p-md-5">
                        <div class="d-flex justify-content-between align-items-start border-bottom pb-3 mb-4">
                            <div>
                                <h1 class="h4 fw-bold mb-1">
                                    <span class="text-primary">Style</span><span class="text-danger">Stock</span>
                                </h1>
                                <p class="small text-muted mb-0">StyleStock Pakistan &middot; Liberty Market, Lahore</p>
                                <p class="small text-muted mb-0">+92 300 4128910 &middot; sales@stylestock.pk</p>
                            </div>
                            <div class="text-end">
                                <span class="badge text-bg-primary mb-1">Receipt #<?= (int) $sale['id'] ?></span>
                                <div class="small text-muted">
                                    <?= htmlspecialchars(date('d M Y, h:i A', strtotime((string) $sale['sold_at'])), ENT_QUOTES, 'UTF-8') ?>
                                </div>
                            </div>
                        </div>

                        <dl class="row small mb-4">
                            <dt class="col-sm-4 text-muted">Customer</dt>
                            <dd class="col-sm-8 fw-semibold"><?= htmlspecialchars($sale['customer_name'], ENT_QUOTES, 'UTF-8') ?></dd>

                            <?php if ($sale['notes'] !== ''): ?>
                                <dt class="col-sm-4 text-muted">Notes</dt>
                                <dd class="col-sm-8"><?= htmlspecialchars($sale['notes'], ENT_QUOTES, 'UTF-8') ?></dd>
                            <?php endif; ?>
                        </dl>

                        <table class="table table-bordered align-middle mb-4">
                            <thead class="table-light">
                                <tr>
                                    <th scope="col">Item</th>
                                    <th scope="col" class="text-end">Qty</th>
                                    <th scope="col" class="text-end">Unit Price</th>
                                    <th scope="col" class="text-end">Subtotal</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>
                                        <div class="fw-semibold"><?= htmlspecialchars($sale['product_name'], ENT_QUOTES, 'UTF-8') ?></div>
                                        <div class="small text-muted">
                                            <?= htmlspecialchars($sale['category'] . ' · ' . $sale['size'] . ' · ' . $sale['color'], ENT_QUOTES, 'UTF-8') ?>
                                        </div>
                                    </td>
                                    <td class="text-end stat-value"><?= number_format((int) $sale['quantity_sold']) ?></td>
                                    <td class="text-end stat-value"><?= htmlspecialchars(formatPKR((float) $sale['unit_selling_price']), ENT_QUOTES, 'UTF-8') ?></td>
                                    <td class="text-end fw-bold stat-value"><?= htmlspecialchars(formatPKR((float) $sale['total_amount']), ENT_QUOTES, 'UTF-8') ?></td>
                                </tr>
                            </tbody>
                            <tfoot>
                                <tr class="table-light">
                                    <th colspan="3" class="text-end">Total Paid (PKR)</th>
                                    <th class="text-end fs-5 text-primary stat-value">
                                        <?= htmlspecialchars(formatPKR((float) $sale['total_amount']), ENT_QUOTES, 'UTF-8') ?>
                                    </th>
                                </tr>
                            </tfoot>
                        </table>

                        <p class="text-center small text-muted mb-0">
                            Thank you for shopping with StyleStock Pakistan! 7-day easy exchange with receipt.
                        </p>
                    </article>
                </div>
            </div>
        <?php endif; ?>
    </div>
</main>

<?php include __DIR__ . '/includes/footer.php'; ?>
