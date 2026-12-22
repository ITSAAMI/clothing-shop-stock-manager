<?php
/**
 * Step 12: Inventory History Page
 * Displays all stock additions ('IN') and reductions ('OUT') recorded in `stock_transactions`,
 * with dynamic MySQLi prepared-statement filtering by product and transaction type.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';

$page_title  = 'Inventory History — Clothing Stock Manager';
$active_page = 'stock_history';

// Read and validate optional GET filter parameters
$raw_product_id = trim((string) ($_GET['product_id'] ?? ''));
$filter_product_id = ($raw_product_id !== '' && filter_var($raw_product_id, FILTER_VALIDATE_INT) !== false && (int) $raw_product_id > 0)
    ? (int) $raw_product_id
    : 0;

$raw_type = strtoupper(trim((string) ($_GET['type'] ?? '')));
$filter_type = in_array($raw_type, ['IN', 'OUT'], true) ? $raw_type : '';

$has_filters = ($filter_product_id > 0 || $filter_type !== '');

$products     = [];
$transactions = [];
$query_error  = $db_error;

$total_in  = 0;
$total_out = 0;

if ($conn instanceof mysqli) {
    try {
        // 1. Load products for the filter dropdown
        $prod_stmt = $conn->prepare(
            'SELECT id, product_name, size, color FROM products ORDER BY product_name ASC, size ASC'
        );
        $prod_stmt->execute();
        $products = $prod_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $prod_stmt->close();

        // 2. Build dynamic WHERE conditions safely with prepared statement placeholders
        $conditions = [];
        $bind_types = '';
        $bind_params = [];

        if ($filter_product_id > 0) {
            $conditions[]  = 'st.product_id = ?';
            $bind_types   .= 'i';
            $bind_params[] = $filter_product_id;
        }

        if ($filter_type !== '') {
            $conditions[]  = 'st.transaction_type = ?';
            $bind_types   .= 's';
            $bind_params[] = $filter_type;
        }

        $where_sql = count($conditions) > 0 ? 'WHERE ' . implode(' AND ', $conditions) : '';

        $sql = "
            SELECT
                st.id,
                st.product_id,
                st.transaction_type,
                st.quantity,
                st.description,
                st.created_at,
                p.product_name,
                p.category,
                p.size,
                p.color,
                p.quantity AS current_stock
            FROM stock_transactions st
            INNER JOIN products p ON p.id = st.product_id
            {$where_sql}
            ORDER BY st.created_at DESC, st.id DESC
        ";

        $stmt = $conn->prepare($sql);
        if ($bind_types !== '') {
            $stmt->bind_param($bind_types, ...$bind_params);
        }
        $stmt->execute();
        $transactions = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $stmt->close();

        // 3. Calculate summary totals for the filtered results
        foreach ($transactions as $tx) {
            if ($tx['transaction_type'] === 'IN') {
                $total_in += (int) $tx['quantity'];
            } else {
                $total_out += (int) $tx['quantity'];
            }
        }
    } catch (mysqli_sql_exception $e) {
        $query_error = 'Could not load inventory history: ' . $e->getMessage();
    }
}

include __DIR__ . '/includes/header.php';
include __DIR__ . '/includes/sidebar.php';
?>

<main id="main-content" class="app-main flex-grow-1 p-3 p-md-4">
    <div class="container-fluid px-0">
        <!-- Page Heading -->
        <div class="d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-2 mb-4">
            <div>
                <h1 class="h3 fw-bold mb-1">Inventory History</h1>
                <p class="text-muted mb-0">Complete log of every stock addition and reduction with timestamps.</p>
            </div>
            <div class="d-flex flex-wrap gap-2">
                <a href="add_stock.php" class="btn btn-success btn-sm">
                    <i class="bi bi-box-arrow-in-down me-1" aria-hidden="true"></i>Add Stock
                </a>
                <a href="reduce_stock.php" class="btn btn-warning btn-sm fw-semibold">
                    <i class="bi bi-box-arrow-up me-1" aria-hidden="true"></i>Reduce Stock
                </a>
            </div>
        </div>

        <?php if ($query_error !== ''): ?>
            <div class="alert alert-danger" role="alert">
                <i class="bi bi-exclamation-octagon-fill me-2" aria-hidden="true"></i>
                <?= htmlspecialchars($query_error, ENT_QUOTES, 'UTF-8') ?>
            </div>
        <?php endif; ?>

        <!-- Filter Bar -->
        <div class="card shadow-sm border-0 mb-4">
            <div class="card-body">
                <search>
                    <form method="GET" action="stock_history.php" class="row g-3 align-items-end">
                        <div class="col-12 col-md-5 col-lg-5">
                            <label for="product_id" class="form-label fw-semibold mb-1">Filter by Product</label>
                            <select id="product_id" name="product_id" class="form-select">
                                <option value="">All Products</option>
                                <?php foreach ($products as $p): ?>
                                    <option
                                        value="<?= (int) $p['id'] ?>"
                                        <?= (int) $p['id'] === $filter_product_id ? 'selected' : '' ?>
                                    >
                                        <?= htmlspecialchars($p['product_name'] . ' — ' . $p['size'] . ', ' . $p['color'], ENT_QUOTES, 'UTF-8') ?>
                                    </option>
                                <?php endforeach; ?>
                            </select>
                        </div>

                        <div class="col-12 col-md-4 col-lg-3">
                            <label for="type" class="form-label fw-semibold mb-1">Transaction Type</label>
                            <select id="type" name="type" class="form-select">
                                <option value="">All Types (IN &amp; OUT)</option>
                                <option value="IN" <?= $filter_type === 'IN' ? 'selected' : '' ?>>Stock Added (IN)</option>
                                <option value="OUT" <?= $filter_type === 'OUT' ? 'selected' : '' ?>>Stock Reduced (OUT)</option>
                            </select>
                        </div>

                        <div class="col-12 col-md-3 col-lg-auto d-flex gap-2">
                            <button type="submit" class="btn btn-primary px-4">
                                <i class="bi bi-funnel me-1" aria-hidden="true"></i>
                                Filter
                            </button>
                            <?php if ($has_filters): ?>
                                <a href="stock_history.php" class="btn btn-outline-secondary">Reset</a>
                            <?php endif; ?>
                        </div>
                    </form>
                </search>
            </div>
        </div>

        <!-- Filtered Summary Cards -->
        <section class="row g-3 mb-4" aria-label="Filtered transaction totals">
            <div class="col-12 col-md-4">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="stat-icon bg-primary-subtle text-primary">
                            <i class="bi bi-list-check" aria-hidden="true"></i>
                        </div>
                        <div>
                            <p class="text-muted small fw-semibold mb-1">Matching Transactions</p>
                            <p class="h4 fw-bold stat-value mb-0"><?= number_format(count($transactions)) ?></p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-4">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="stat-icon bg-success-subtle text-success">
                            <i class="bi bi-arrow-down-left-circle-fill" aria-hidden="true"></i>
                        </div>
                        <div>
                            <p class="text-muted small fw-semibold mb-1">Total Stock Added (IN)</p>
                            <p class="h4 fw-bold text-success stat-value mb-0">+<?= number_format($total_in) ?></p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-4">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="stat-icon bg-danger-subtle text-danger">
                            <i class="bi bi-arrow-up-right-circle-fill" aria-hidden="true"></i>
                        </div>
                        <div>
                            <p class="text-muted small fw-semibold mb-1">Total Stock Reduced (OUT)</p>
                            <p class="h4 fw-bold text-danger stat-value mb-0">&minus;<?= number_format($total_out) ?></p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Stock Transactions Table -->
        <div class="card shadow-sm border-0">
            <div class="card-header bg-white py-3 d-flex flex-wrap justify-content-between align-items-center gap-2">
                <h2 class="h6 fw-bold mb-0">
                    <?= $has_filters ? 'Filtered Stock Transactions' : 'All Stock Transactions' ?>
                </h2>
                <span class="badge text-bg-light border stat-value">
                    <?= number_format(count($transactions)) ?> record<?= count($transactions) === 1 ? '' : 's' ?>
                </span>
            </div>

            <div class="card-body p-0">
                <?php if (count($transactions) === 0): ?>
                    <div class="text-center py-5 px-3">
                        <i class="bi bi-clock-history fs-1 text-secondary d-block mb-2" aria-hidden="true"></i>
                        <?php if ($has_filters): ?>
                            <h3 class="h6 fw-semibold mb-1">No transactions match these filters</h3>
                            <p class="text-muted small mb-3">
                                Try choosing a different product or transaction type, or reset the filter.
                            </p>
                            <a href="stock_history.php" class="btn btn-outline-primary btn-sm">Show All History</a>
                        <?php else: ?>
                            <h3 class="h6 fw-semibold mb-1">No inventory transactions recorded yet</h3>
                            <p class="text-muted small mb-3">
                                Every stock addition or reduction you perform will be logged here automatically.
                            </p>
                            <div class="d-inline-flex gap-2">
                                <a href="add_stock.php" class="btn btn-success btn-sm">Add Stock</a>
                                <a href="reduce_stock.php" class="btn btn-warning btn-sm fw-semibold">Reduce Stock</a>
                            </div>
                        <?php endif; ?>
                    </div>
                <?php else: ?>
                    <div
                        class="table-responsive"
                        tabindex="0"
                        role="region"
                        aria-labelledby="history-table-caption"
                    >
                        <table class="table table-hover align-middle mb-0">
                            <caption id="history-table-caption" class="visually-hidden">
                                Inventory stock transaction history showing type, quantity, notes, and timestamps
                            </caption>
                            <thead class="table-light">
                                <tr>
                                    <th scope="col">#</th>
                                    <th scope="col">Date &amp; Time</th>
                                    <th scope="col">Product</th>
                                    <th scope="col">Category</th>
                                    <th scope="col">Type</th>
                                    <th scope="col" class="text-end">Quantity</th>
                                    <th scope="col">Description</th>
                                    <th scope="col" class="text-end">Current Stock</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach ($transactions as $tx): ?>
                                    <?php
                                        $is_in = ($tx['transaction_type'] === 'IN');
                                        $formatted_date = !empty($tx['created_at'])
                                            ? date('d M Y, h:i A', strtotime((string) $tx['created_at']))
                                            : '—';
                                    ?>
                                    <tr>
                                        <td class="text-muted stat-value"><?= (int) $tx['id'] ?></td>
                                        <td class="small text-muted text-nowrap">
                                            <?= htmlspecialchars($formatted_date, ENT_QUOTES, 'UTF-8') ?>
                                        </td>
                                        <th scope="row" class="fw-semibold">
                                            <div><?= htmlspecialchars($tx['product_name'], ENT_QUOTES, 'UTF-8') ?></div>
                                            <div class="small text-muted fw-normal">
                                                <?= htmlspecialchars($tx['size'] . ' · ' . $tx['color'], ENT_QUOTES, 'UTF-8') ?>
                                            </div>
                                        </th>
                                        <td><?= htmlspecialchars($tx['category'], ENT_QUOTES, 'UTF-8') ?></td>
                                        <td>
                                            <?php if ($is_in): ?>
                                                <span class="badge text-bg-success d-inline-flex align-items-center gap-1">
                                                    <i class="bi bi-arrow-down-left-circle-fill" aria-hidden="true"></i>
                                                    <span>Stock In</span>
                                                </span>
                                            <?php else: ?>
                                                <span class="badge text-bg-danger d-inline-flex align-items-center gap-1">
                                                    <i class="bi bi-arrow-up-right-circle-fill" aria-hidden="true"></i>
                                                    <span>Stock Out</span>
                                                </span>
                                            <?php endif; ?>
                                        </td>
                                        <td class="text-end fw-bold stat-value <?= $is_in ? 'text-success' : 'text-danger' ?>">
                                            <?= $is_in ? '+' : '&minus;' ?><?= number_format((int) $tx['quantity']) ?>
                                        </td>
                                        <td class="small text-muted">
                                            <?= htmlspecialchars($tx['description'], ENT_QUOTES, 'UTF-8') ?>
                                        </td>
                                        <td class="text-end fw-semibold stat-value">
                                            <?= number_format((int) $tx['current_stock']) ?>
                                        </td>
                                    </tr>
                                <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                <?php endif; ?>
            </div>
        </div>
    </div>
</main>

<?php include __DIR__ . '/includes/footer.php'; ?>
