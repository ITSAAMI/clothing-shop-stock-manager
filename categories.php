<?php
/**
 * Step 11: Product Categories Page
 * Allows shopkeepers to add, edit (rename across products atomically),
 * and delete unused clothing categories stored in `product_categories`.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';

$page_title  = 'Product Categories — Clothing Stock Manager';
$active_page = 'categories';

// Create CSRF token if needed
if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}

// Read and clear one-time flash messages
$success_message = '';
if (!empty($_SESSION['flash_success'])) {
    $success_message = (string) $_SESSION['flash_success'];
    unset($_SESSION['flash_success']);
}

$error_message = '';
if (!empty($_SESSION['flash_error'])) {
    $error_message = (string) $_SESSION['flash_error'];
    unset($_SESSION['flash_error']);
}

$general_error = $db_error;
$field_error   = '';

// Check if editing an existing category (?edit_id=...)
$edit_id   = filter_var($_GET['edit_id'] ?? '', FILTER_VALIDATE_INT);
$edit_cat  = null;
$cat_input = '';

if ($edit_id !== false && $edit_id > 0 && $conn instanceof mysqli) {
    try {
        $stmt = $conn->prepare('SELECT id, name FROM product_categories WHERE id = ?');
        $stmt->bind_param('i', $edit_id);
        $stmt->execute();
        $edit_cat = $stmt->get_result()->fetch_assoc();
        $stmt->close();

        if ($edit_cat) {
            $cat_input = (string) $edit_cat['name'];
        } else {
            $error_message = sprintf('Category #%d was not found.', $edit_id);
            $edit_id = false;
        }
    } catch (mysqli_sql_exception $e) {
        $general_error = 'Could not load category: ' . $e->getMessage();
    }
}

// 1. Handle Add, Edit, or Delete POST actions
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $submitted_token = (string) ($_POST['csrf_token'] ?? '');
    if (!hash_equals($_SESSION['csrf_token'], $submitted_token)) {
        $general_error = 'Your session expired. Please refresh the page and try again.';
    } elseif (!($conn instanceof mysqli)) {
        $general_error = 'Store service is temporarily unavailable. Please try again in a moment.';
    } else {
        $action = trim((string) ($_POST['action'] ?? ''));

        // --- ADD CATEGORY ---
        if ($action === 'add') {
            $cat_input = trim((string) ($_POST['name'] ?? ''));
            if ($cat_input === '') {
                $field_error = 'Please enter a category name.';
            } elseif (mb_strlen($cat_input) > 80) {
                $field_error = 'Category name cannot exceed 80 characters.';
            } else {
                try {
                    $ins = $conn->prepare('INSERT INTO product_categories (name) VALUES (?)');
                    $ins->bind_param('s', $cat_input);
                    $ins->execute();
                    $ins->close();

                    $_SESSION['flash_success'] = sprintf('Category "%s" was added successfully.', $cat_input);
                    header('Location: categories.php');
                    exit;
                } catch (mysqli_sql_exception $e) {
                    if ((int) $e->getCode() === 1062) {
                        $field_error = sprintf('A category named "%s" already exists.', $cat_input);
                    } else {
                        $general_error = 'Could not add category: ' . $e->getMessage();
                    }
                }
            }
        }

        // --- EDIT / RENAME CATEGORY ---
        elseif ($action === 'edit') {
            $target_id = filter_var($_POST['id'] ?? '', FILTER_VALIDATE_INT);
            $cat_input = trim((string) ($_POST['name'] ?? ''));

            if ($target_id === false || $target_id <= 0) {
                $general_error = 'Invalid category ID provided for editing.';
            } elseif ($cat_input === '') {
                $field_error = 'Please enter a category name.';
                $edit_cat = ['id' => $target_id, 'name' => ''];
            } elseif (mb_strlen($cat_input) > 80) {
                $field_error = 'Category name cannot exceed 80 characters.';
                $edit_cat = ['id' => $target_id, 'name' => $cat_input];
            } else {
                try {
                    $conn->begin_transaction();

                    // Lock the category row to get its old name safely
                    $lock = $conn->prepare('SELECT id, name FROM product_categories WHERE id = ? FOR UPDATE');
                    $lock->bind_param('i', $target_id);
                    $lock->execute();
                    $existing = $lock->get_result()->fetch_assoc();
                    $lock->close();

                    if (!$existing) {
                        $conn->rollback();
                        $_SESSION['flash_error'] = sprintf('Category #%d no longer exists.', $target_id);
                        header('Location: categories.php');
                        exit;
                    }

                    $old_name = (string) $existing['name'];

                    // Update category name
                    $upd_cat = $conn->prepare('UPDATE product_categories SET name = ? WHERE id = ?');
                    $upd_cat->bind_param('si', $cat_input, $target_id);
                    $upd_cat->execute();
                    $upd_cat->close();

                    // Keep all existing products in sync with the renamed category
                    $updated_products = 0;
                    if ($old_name !== $cat_input) {
                        $upd_prod = $conn->prepare('UPDATE products SET category = ? WHERE category = ?');
                        $upd_prod->bind_param('ss', $cat_input, $old_name);
                        $upd_prod->execute();
                        $updated_products = $upd_prod->affected_rows;
                        $upd_prod->close();
                    }

                    $conn->commit();

                    $msg = sprintf('Category renamed from "%s" to "%s".', $old_name, $cat_input);
                    if ($updated_products > 0) {
                        $msg .= sprintf(' Updated %d product%s automatically.', $updated_products, $updated_products === 1 ? '' : 's');
                    }
                    $_SESSION['flash_success'] = $msg;
                    header('Location: categories.php');
                    exit;
                } catch (mysqli_sql_exception $e) {
                    try {
                        $conn->rollback();
                    } catch (Throwable $ignored) {
                    }
                    if ((int) $e->getCode() === 1062) {
                        $field_error = sprintf('Another category named "%s" already exists.', $cat_input);
                        $edit_cat = ['id' => $target_id, 'name' => $cat_input];
                    } else {
                        $general_error = 'Could not update category: ' . $e->getMessage();
                    }
                }
            }
        }

        // --- DELETE CATEGORY (ONLY IF UNUSED) ---
        elseif ($action === 'delete') {
            $target_id = filter_var($_POST['id'] ?? '', FILTER_VALIDATE_INT);
            if ($target_id === false || $target_id <= 0) {
                $_SESSION['flash_error'] = 'Invalid category ID provided for deletion.';
                header('Location: categories.php');
                exit;
            }

            try {
                $conn->begin_transaction();

                $lock = $conn->prepare('SELECT id, name FROM product_categories WHERE id = ? FOR UPDATE');
                $lock->bind_param('i', $target_id);
                $lock->execute();
                $existing = $lock->get_result()->fetch_assoc();
                $lock->close();

                if (!$existing) {
                    $conn->rollback();
                    $_SESSION['flash_error'] = sprintf('Category #%d was not found or has already been deleted.', $target_id);
                    header('Location: categories.php');
                    exit;
                }

                $cat_name = (string) $existing['name'];

                // Check whether any product currently uses this category
                $usage_stmt = $conn->prepare('SELECT COUNT(*) AS usage_count FROM products WHERE category = ? FOR UPDATE');
                $usage_stmt->bind_param('s', $cat_name);
                $usage_stmt->execute();
                $usage_count = (int) $usage_stmt->get_result()->fetch_assoc()['usage_count'];
                $usage_stmt->close();

                if ($usage_count > 0) {
                    $conn->rollback();
                    $_SESSION['flash_error'] = sprintf(
                        'Cannot delete "%s" because %d product%s currently assigned to it. Reassign or edit those products first.',
                        $cat_name,
                        $usage_count,
                        $usage_count === 1 ? ' is' : 's are'
                    );
                    header('Location: categories.php');
                    exit;
                }

                $del = $conn->prepare('DELETE FROM product_categories WHERE id = ?');
                $del->bind_param('i', $target_id);
                $del->execute();
                $del->close();

                $conn->commit();

                $_SESSION['flash_success'] = sprintf('Category "%s" was deleted successfully.', $cat_name);
                header('Location: categories.php');
                exit;
            } catch (mysqli_sql_exception $e) {
                try {
                    $conn->rollback();
                } catch (Throwable $ignored) {
                }
                $_SESSION['flash_error'] = 'Could not delete category: ' . $e->getMessage();
                header('Location: categories.php');
                exit;
            }
        }
    }
}

// 2. Fetch all categories with live product counts
$category_rows = [];
if ($conn instanceof mysqli) {
    try {
        $list_stmt = $conn->prepare("
            SELECT
                c.id,
                c.name,
                c.created_at,
                COUNT(p.id) AS product_count
            FROM product_categories c
            LEFT JOIN products p ON p.category = c.name
            GROUP BY c.id, c.name, c.created_at
            ORDER BY c.name ASC
        ");
        $list_stmt->execute();
        $category_rows = $list_stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $list_stmt->close();
    } catch (mysqli_sql_exception $e) {
        if ($general_error === '') {
            $general_error = 'Could not load categories: ' . $e->getMessage();
        }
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
                <h1 class="h3 fw-bold mb-1">Product Categories</h1>
                <p class="text-muted mb-0">Add, rename, and organize clothing categories shown in your product forms.</p>
            </div>
            <a href="add_product.php" class="btn btn-outline-primary">
                <i class="bi bi-plus-circle me-1" aria-hidden="true"></i>
                Add Product
            </a>
        </div>

        <?php if ($success_message !== ''): ?>
            <div class="alert alert-success alert-dismissible fade show" role="status">
                <i class="bi bi-check-circle-fill me-2" aria-hidden="true"></i>
                <?= htmlspecialchars($success_message, ENT_QUOTES, 'UTF-8') ?>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close message"></button>
            </div>
        <?php endif; ?>

        <?php if ($error_message !== ''): ?>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="bi bi-exclamation-octagon-fill me-2" aria-hidden="true"></i>
                <?= htmlspecialchars($error_message, ENT_QUOTES, 'UTF-8') ?>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close error message"></button>
            </div>
        <?php endif; ?>

        <?php if ($general_error !== ''): ?>
            <div class="alert alert-danger" role="alert">
                <i class="bi bi-exclamation-octagon-fill me-2" aria-hidden="true"></i>
                <?= htmlspecialchars($general_error, ENT_QUOTES, 'UTF-8') ?>
            </div>
        <?php endif; ?>

        <div class="row g-4">
            <!-- Add / Edit Category Form Card -->
            <div class="col-12 col-lg-4">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-white py-3">
                        <h2 class="h6 fw-bold mb-0">
                            <?= $edit_cat ? 'Edit Category' : 'Add New Category' ?>
                        </h2>
                    </div>
                    <div class="card-body p-4">
                        <form method="POST" action="categories.php<?= $edit_cat ? '?edit_id=' . (int) $edit_cat['id'] : '' ?>" novalidate>
                            <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($_SESSION['csrf_token'], ENT_QUOTES, 'UTF-8') ?>">
                            <input type="hidden" name="action" value="<?= $edit_cat ? 'edit' : 'add' ?>">
                            <?php if ($edit_cat): ?>
                                <input type="hidden" name="id" value="<?= (int) $edit_cat['id'] ?>">
                            <?php endif; ?>

                            <div class="mb-3">
                                <label for="category_name" class="form-label fw-semibold">
                                    Category Name <span class="text-danger" aria-hidden="true">*</span>
                                </label>
                                <div id="category_name_hint" class="form-text mt-0 mb-1">
                                    Example: Sweatshirts, Outerwear, Knitwear, Footwear
                                </div>
                                <input
                                    type="text"
                                    id="category_name"
                                    name="name"
                                    maxlength="80"
                                    required
                                    class="form-control<?= $field_error !== '' ? ' is-invalid' : '' ?>"
                                    value="<?= htmlspecialchars($cat_input, ENT_QUOTES, 'UTF-8') ?>"
                                    aria-invalid="<?= $field_error !== '' ? 'true' : 'false' ?>"
                                    aria-describedby="category_name_hint<?= $field_error !== '' ? ' category_name_error' : '' ?>"
                                >
                                <?php if ($field_error !== ''): ?>
                                    <div id="category_name_error" class="invalid-feedback">
                                        <?= htmlspecialchars($field_error, ENT_QUOTES, 'UTF-8') ?>
                                    </div>
                                <?php endif; ?>
                            </div>

                            <div class="d-flex flex-wrap gap-2">
                                <button type="submit" class="btn btn-primary flex-grow-1">
                                    <i class="bi <?= $edit_cat ? 'bi-check-lg' : 'bi-plus-circle' ?> me-1" aria-hidden="true"></i>
                                    <?= $edit_cat ? 'Save Category' : 'Add Category' ?>
                                </button>
                                <?php if ($edit_cat): ?>
                                    <a href="categories.php" class="btn btn-outline-secondary">Cancel</a>
                                <?php endif; ?>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <!-- Categories Table Card -->
            <div class="col-12 col-lg-8">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                        <h2 class="h6 fw-bold mb-0">All Categories</h2>
                        <span class="badge text-bg-light border stat-value">
                            <?= number_format(count($category_rows)) ?> total
                        </span>
                    </div>

                    <div class="card-body p-0">
                        <?php if (count($category_rows) === 0): ?>
                            <div class="text-center py-5 px-3">
                                <i class="bi bi-tags fs-1 text-secondary d-block mb-2" aria-hidden="true"></i>
                                <h3 class="h6 fw-semibold mb-1">No categories yet</h3>
                                <p class="text-muted small mb-0">Create your first clothing category using the form on the left.</p>
                            </div>
                        <?php else: ?>
                            <div
                                class="table-responsive"
                                tabindex="0"
                                role="region"
                                aria-labelledby="categories-table-caption"
                            >
                                <table class="table table-hover align-middle mb-0">
                                    <caption id="categories-table-caption" class="visually-hidden">
                                        Clothing product categories with product counts and edit or delete actions
                                    </caption>
                                    <thead class="table-light">
                                        <tr>
                                            <th scope="col">Category Name</th>
                                            <th scope="col" class="text-end">Products Using It</th>
                                            <th scope="col">Created</th>
                                            <th scope="col" class="text-end">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <?php foreach ($category_rows as $row): ?>
                                            <?php
                                                $in_use = ((int) $row['product_count']) > 0;
                                                $created_label = !empty($row['created_at'])
                                                    ? date('d M Y', strtotime((string) $row['created_at']))
                                                    : '—';
                                            ?>
                                            <tr>
                                                <th scope="row" class="fw-semibold">
                                                    <?= htmlspecialchars($row['name'], ENT_QUOTES, 'UTF-8') ?>
                                                </th>
                                                <td class="text-end">
                                                    <span class="badge <?= $in_use ? 'text-bg-primary' : 'text-bg-light border text-muted' ?> stat-value">
                                                        <?= number_format((int) $row['product_count']) ?>
                                                        product<?= (int) $row['product_count'] === 1 ? '' : 's' ?>
                                                    </span>
                                                </td>
                                                <td class="text-muted small text-nowrap">
                                                    <?= htmlspecialchars($created_label, ENT_QUOTES, 'UTF-8') ?>
                                                </td>
                                                <td class="text-end text-nowrap">
                                                    <div class="d-inline-flex gap-1">
                                                        <a
                                                            href="categories.php?edit_id=<?= (int) $row['id'] ?>"
                                                            class="btn btn-sm btn-outline-primary"
                                                            aria-label="Edit category <?= htmlspecialchars($row['name'], ENT_QUOTES, 'UTF-8') ?>"
                                                        >
                                                            <i class="bi bi-pencil-square me-1" aria-hidden="true"></i>Edit
                                                        </a>
                                                        <?php if ($in_use): ?>
                                                            <button
                                                                type="button"
                                                                class="btn btn-sm btn-outline-secondary"
                                                                disabled
                                                                title="Cannot delete while products use this category"
                                                                aria-label="Cannot delete <?= htmlspecialchars($row['name'], ENT_QUOTES, 'UTF-8') ?>, currently in use"
                                                            >
                                                                <i class="bi bi-lock me-1" aria-hidden="true"></i>In Use
                                                            </button>
                                                        <?php else: ?>
                                                            <button
                                                                type="button"
                                                                class="btn btn-sm btn-outline-danger"
                                                                data-bs-toggle="modal"
                                                                data-bs-target="#deleteCategoryModal"
                                                                data-category-id="<?= (int) $row['id'] ?>"
                                                                data-category-name="<?= htmlspecialchars($row['name'], ENT_QUOTES, 'UTF-8') ?>"
                                                                aria-label="Delete category <?= htmlspecialchars($row['name'], ENT_QUOTES, 'UTF-8') ?>"
                                                            >
                                                                <i class="bi bi-trash me-1" aria-hidden="true"></i>Delete
                                                            </button>
                                                        <?php endif; ?>
                                                    </div>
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
        </div>
    </div>

    <!-- Delete Category Confirmation Modal (Bootstrap 5) -->
    <div
        class="modal fade"
        id="deleteCategoryModal"
        tabindex="-1"
        aria-labelledby="deleteCategoryModalLabel"
        aria-hidden="true"
    >
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h2 class="modal-title h5 fw-bold text-danger mb-0" id="deleteCategoryModalLabel">
                        <i class="bi bi-exclamation-triangle-fill me-2" aria-hidden="true"></i>
                        Confirm Delete Category
                    </h2>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close dialog"></button>
                </div>
                <div class="modal-body">
                    <p class="mb-2">
                        Are you sure you want to delete the category
                        <strong id="delete-category-name">this category</strong>?
                    </p>
                    <p class="text-muted small mb-0">Only unused categories can be deleted.</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" id="delete-category-cancel-btn" data-bs-dismiss="modal">
                        Cancel
                    </button>
                    <form method="POST" action="categories.php" class="d-inline">
                        <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($_SESSION['csrf_token'], ENT_QUOTES, 'UTF-8') ?>">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="id" id="delete-category-id" value="">
                        <button type="submit" class="btn btn-danger">
                            <i class="bi bi-trash me-1" aria-hidden="true"></i>
                            Yes, Delete Category
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</main>

<?php include __DIR__ . '/includes/footer.php'; ?>
