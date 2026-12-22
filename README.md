# Clothing Shop Stock Management System

A clean, beginner-friendly full-stack **Clothing Shop Stock Management System** built with **Core PHP (MySQLi prepared statements)**, **MySQL**, **HTML5**, **CSS3**, **Bootstrap 5**, and **JavaScript** for **XAMPP**.

Built incrementally across **Phase 1 (Core Product CRUD)**, **Phase 2 (Stock Management)**, and **Phase 3 (Retail UI/UX, Product Photos & Sales Analytics)** so shopkeepers can track garments, dynamic categories, product images, sizes, colors, purchase/selling prices, real-time stock additions & reductions, customer sales & profit analytics, printable receipts, configurable low-stock alerts, and full inventory history.

---

## Features

### Phase 1 — Core Product Catalog & Dashboard
- **Live Inventory Dashboard (`index.php`):** Real-time KPI summary cards (Total Products, Available Units, Low Stock Items, Total Stock Value), Stock Health breakdown, recently added clothing items, and live low-stock warning banner.
- **Add Product (`add_product.php`):** Responsive Bootstrap 5 form with server-side validation, sticky form inputs, CSRF protection, PRG redirect, and MySQLi prepared `INSERT`.
- **View & Search Products (`products.php`):** Responsive Bootstrap 5 table with parameterized `LIKE` search across product name, category, color, and size, icon + color stock status indicators, and quick row actions (`+ Stock`, `- Stock`, `Edit`, `Delete`).
- **Edit Product (`edit_product.php`):** Loads the selected product by ID, validates edits on the server, and updates MySQL securely with `UPDATE ... WHERE id = ?`.
- **Delete Product (`delete_product.php`):** Bootstrap 5 confirmation modal with `POST`-only CSRF-verified deletion and safe cascading cleanup.

### Phase 2 — Stock Management
- **Add Stock (`add_stock.php`):** Add incoming inventory units to existing products inside an atomic **MySQL database transaction** (`SELECT ... FOR UPDATE`, `UPDATE products`, and `INSERT INTO stock_transactions` with type `IN`), displaying recent additions with timestamps.
- **Reduce Stock (`reduce_stock.php`):** Deduct outgoing/sold stock with three layers of negative-stock protection (live transactional balance check, SQL `WHERE id = ? AND quantity >= ?` guard, and `INT UNSIGNED` schema constraint), logging every reduction with type `OUT`.
- **Low Stock Alerts (`low_stock.php`):** Configurable minimum stock threshold persisted in MySQL `settings`, dedicated restock alerts table with one-click **+ Restock** links, live Dashboard warning banner, and `table-warning` / `table-danger` row highlights in `products.php`.
- **Product Categories (`categories.php`):** Dynamic `product_categories` table with Add, Edit (atomically renames category across all assigned products), and safe Delete (blocks deleting any category currently in use). Loaded live in both `add_product.php` and `edit_product.php`.
- **Inventory History (`stock_history.php`):** Complete chronological log of all `IN` and `OUT` stock transactions with dynamic MySQLi prepared-statement filters by **Product** and **Transaction Type**, plus live summary totals.

### Phase 3 — Retail UI/UX Upgrade, Visual Catalog & Sales Analytics
- **Modern Retail Design System (`assets/css/style.css`, `includes/header.php`, `includes/footer.php`):** Clean white surfaces, royal cobalt & crimson retail accents, global header search bar with live low-stock notification bell badge, clickable Shop Categories tiles, frosted workflow panel, and deep-navy footer with scroll-to-top.
- **Product Image Uploads & Visual Cards (`includes/upload_helper.php`, `products.php`, `index.php`):** Secure JPG/PNG/WebP photo upload (real MIME/image validation, 2 MB limit, random filenames, Apache execution block in `uploads/.htaccess`, automatic old-file cleanup), instant upload preview, Table/Card view switcher in `products.php`, and visual product cards on the Dashboard.
- **Sales Recording, Profit Analytics & Printable Receipts (`sales.php`, `sale_receipt.php`):** Record customer sales inside a single atomic MySQL transaction that locks the product, verifies stock, deducts `products.quantity`, snapshots purchase/selling price & net profit into `sales`, and logs a synchronized `OUT` movement in `stock_transactions`. Includes All Time / Today / Last 7 Days / Last 30 Days filters, Revenue/Profit/Margin KPI cards, live sale total calculator, Top Selling Clothing Items ranking, and print-ready receipts (`@media print`).
- **Public Customer Storefront (`store.php`) & Sample Catalog (`database/seed_sample_data.sql`):** Dedicated customer-facing storefront without admin controls or cost prices — featuring a royal-cobalt & crimson hero banner with live featured arrival, spotlight collections, category browse tiles, live search, size/category/price/availability filters, real-time stock badges, and a Quick View modal. Includes 8 studio-photographed placeholder clothing items (`uploads/products/sample_*.jpg`) and clean shopkeeper-focused language across the admin panel.
- **Shopkeeper Login & Session Authentication (`includes/auth.php`, `login.php`, `logout.php`, `change_password.php`):** Protects all shopkeeper management pages behind secure PHP session authentication (`users` table with bcrypt `password_hash()` / `password_verify()`, `HttpOnly` + `SameSite=Lax` cookies, `session_regenerate_id(true)` on login, open-redirect protection, CSRF-protected `POST` sign-out, and an Account Security password change page) while keeping `store.php` publicly accessible to customers.
- **Printable & CSV Inventory/Sales Reports (`reports.php`, `export_csv.php`):** Executive valuation by category, period sales/profit summaries, low-stock supplier restock checklists, one-click print formatting (`@media print`), and 3 spreadsheet-ready UTF-8 CSV exports (Inventory Valuation, Sales & Profit, and Low Stock Restock List) with Excel/Sheets formula-injection neutralization.

---

## Technology Stack

| Layer | Technology |
| :--- | :--- |
| Backend | Core PHP 8+ (MySQLi with prepared statements & InnoDB transactions) |
| Database | MySQL / MariaDB (`utf8mb4`, `InnoDB`) |
| Frontend | HTML5, CSS3, Bootstrap 5.3, Bootstrap Icons, Vanilla JavaScript |
| Local Server | XAMPP (Apache + MySQL) |

---

## Project Structure

```text
clothing-shop-stock-manager/
├── assets/
│   ├── css/
│   │   └── style.css          # Phase 3 retail design system, visual cards & print receipt styles
│   └── js/
│       └── main.js            # Delete modals, image previews, live sale calculator & print handler
├── config/
│   └── db.php                 # Reusable MySQLi connection + shared DB helpers
├── database/
│   ├── database.sql           # Complete schema (products, stock_transactions, settings, product_categories, sales, users)
│   └── seed_sample_data.sql   # Optional idempotent placeholder products, photos, stock logs & sample sales
├── includes/
│   ├── auth.php               # Reusable shopkeeper session authentication & redirect guard
│   ├── header.php             # Reusable HTML head, top bar, signed-in controls & global search header
│   ├── sidebar.php            # Reusable desktop sidebar + mobile offcanvas navigation
│   ├── footer.php             # Reusable deep-navy footer & scripts
│   └── upload_helper.php      # Secure image upload validation & cleanup helper
├── uploads/
│   ├── .htaccess              # Disables script execution inside uploads/
│   └── products/              # Stored clothing product photos (including sample studio images)
├── add_product.php            # Phase 1: Create new clothing product (with optional photo upload)
├── add_stock.php              # Phase 2: Record incoming stock (IN)
├── categories.php             # Phase 2: Manage dynamic product categories
├── change_password.php        # Phase 3: Shopkeeper account security / password update page
├── delete_product.php         # Phase 1: Secure POST delete handler (cascades + removes photo)
├── edit_product.php           # Phase 1: Edit an existing product (with photo replace/remove)
├── export_csv.php             # Phase 3: Auth-protected CSV exporter (Inventory, Sales, Low Stock)
├── index.php                  # Live inventory dashboard & low-stock warning banner (auth protected)
├── login.php                  # Phase 3: Shopkeeper sign-in page (bcrypt password_verify)
├── logout.php                 # Phase 3: Secure POST-only CSRF-verified sign-out handler
├── low_stock.php              # Phase 2: Configurable low-stock alerts & restock view
├── products.php               # View, search & manage clothing products (Table & Cards views)
├── reduce_stock.php           # Phase 2: Record outgoing stock (OUT) with negative-stock guard
├── reports.php                # Phase 3: Printable valuation/sales reports & CSV download center
├── sales.php                  # Phase 3: Record customer sales & revenue/profit analytics
├── sale_receipt.php           # Phase 3: Printable customer sales receipt
├── stock_history.php          # Phase 2: Filterable inventory transaction history
├── store.php                  # Phase 3: Public customer-facing clothing storefront (no login required)
├── test_connection.php        # MySQLi connection verification page
├── .gitignore
└── README.md
```

---

## Database Schema

Database name: **`clothing_shop_db`** (`utf8mb4_unicode_ci`, `InnoDB`)

1. **`products`** — Clothing inventory catalog (`id`, `product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `quantity`, `image_path`, `created_at`).
2. **`stock_transactions`** — Atomic stock movement ledger (`id`, `product_id` FK → `products.id ON DELETE CASCADE`, `transaction_type ENUM('IN','OUT')`, `quantity`, `description`, `created_at`).
3. **`settings`** — Configurable key-value store (`setting_key`, `setting_value`, `updated_at`), storing `low_stock_threshold` (default `5`).
4. **`product_categories`** — Manageable clothing categories (`id`, `name UNIQUE`, `created_at`), seeded with standard apparel categories.
5. **`sales`** — Customer sales & profit ledger (`id`, `product_id` FK → `products.id ON DELETE CASCADE`, `customer_name`, `quantity_sold`, `unit_purchase_price`, `unit_selling_price`, `total_amount`, `total_profit`, `notes`, `sold_at`), snapshotting prices at sale time so later product price edits never alter historical reports.
6. **`users`** — Shopkeeper authentication accounts (`id`, `username UNIQUE`, `full_name`, `password_hash`, `role`, `created_at`), seeded with default account **`admin`** / **`admin123`** (change via **Account Security** after signing in).

---

## Local Setup Instructions (XAMPP)

1. **Install & Start XAMPP:** Open **XAMPP Control Panel** and start **Apache** and **MySQL**.
2. **Clone into `htdocs`:**
   ```bash
   git clone https://github.com/ITSAAMI/clothing-shop-stock-manager.git
   ```
3. **Import the Database:**
   - Open `http://localhost/phpmyadmin/`.
   - Click **Import**, choose `database/database.sql`, and click **Import**.
   - This safely creates `clothing_shop_db` and all 6 tables (`products`, `stock_transactions`, `settings`, `product_categories`, `sales`, `users`).
   - *(Optional)* Import `database/seed_sample_data.sql` to populate 8 sample clothing products with studio photos, initial stock logs, and sample sales.
4. **Check Credentials:** Verify `config/db.php` matches your XAMPP MySQL settings (default: `localhost`, user `root`, empty password `''`).
5. **Verify & Open:**
   - Public Customer Storefront: `http://localhost/<folder-name>/store.php`
   - Shopkeeper Login & Dashboard: `http://localhost/<folder-name>/login.php` (Default: **`admin`** / **`admin123`**)

---

## Security & Data Integrity Practices

- **SQL Injection Prevention:** Every query (`SELECT`, `INSERT`, `UPDATE`, `DELETE`) uses MySQLi prepared statements with bound parameters.
- **Database Transactions:** Stock additions, stock reductions, customer sales (stock deduction + sale snapshot + `OUT` ledger entry), category renames, and category deletions run inside InnoDB transactions (`begin_transaction`, `FOR UPDATE`, `commit`, `rollback`) to keep related tables consistent.
- **Negative-Stock Prevention:** Enforced at three layers—transactional PHP check, conditional SQL `WHERE quantity >= ?`, and `INT UNSIGNED` schema constraint.
- **Session Authentication & Password Security:** Shopkeeper pages enforce `requireShopkeeperAuth()` (`HttpOnly` + `SameSite=Lax` cookies, `session_regenerate_id(true)` on login, bcrypt `password_hash()` / `password_verify()`, whitelisted `next` redirect validation, and CSRF-verified `POST` logout) while keeping `store.php` publicly viewable without cost/profit data.
- **CSRF, XSS & CSV Injection Protection:** Every mutating `POST` form verifies a session CSRF token via `hash_equals()`, PHP output is escaped with `htmlspecialchars()`, JavaScript populates modals with `textContent`, and CSV exports neutralize leading formula characters (`=`, `+`, `-`, `@`) before streaming UTF-8 downloads.
- **PRG Pattern:** Form submissions redirect after processing to prevent duplicate records on browser refresh.

---

## Step-by-Step Development Timeline

### Phase 1 — Core Product Management
1. **Step 1:** Project folder architecture, MySQL database setup (`clothing_shop_db`), reusable MySQLi connection (`config/db.php`), and connection test page (`test_connection.php`).
2. **Step 2:** Clothing shop database design and `products` table creation (`database/database.sql`).
3. **Step 3:** Responsive Bootstrap 5 layout (`header.php`, `sidebar.php`, `footer.php`, `style.css`) and live Dashboard (`index.php`).
4. **Step 4:** Add Product page (`add_product.php`) with validation, CSRF token, PRG pattern, and MySQLi `INSERT`.
5. **Step 5:** View Products page (`products.php`) with responsive table, search (`LIKE` prepared statement), and stock status indicators.
6. **Step 6:** Edit Product page (`edit_product.php`) with record retrieval, pre-filled validation, and secure MySQLi `UPDATE`.
7. **Step 7:** Delete Product functionality (`delete_product.php`, `assets/js/main.js`) with Bootstrap 5 confirmation modal, `POST`-only CSRF protection, and flash feedback.

### Phase 2 — Stock Management
8. **Step 8:** Add Stock (`add_stock.php`) with transactional inventory updates and `stock_transactions` (`IN`) logging.
9. **Step 9:** Reduce Stock (`reduce_stock.php`) with live available-stock validation, negative-stock prevention, and `OUT` history logging.
10. **Step 10:** Low Stock Alerts (`low_stock.php`) with MySQL `settings` threshold, Dashboard warning banner, and `products.php` row highlighting.
11. **Step 11:** Product Categories (`categories.php`) with `product_categories` table, dynamic product form dropdowns, atomic category rename sync, and in-use delete protection.
12. **Step 12:** Inventory History (`stock_history.php`) displaying all stock transactions with dynamic product and transaction-type filtering.

### Phase 3 — Retail UI/UX, Visual Catalog & Sales Analytics
13. **Step 13:** Modern retail design system, white global-search header with live alert badge, hero banner, spotlight action cards, clickable category tiles, and deep-navy footer.
14. **Step 14:** Secure product image uploads (`uploads/products/`, `upload_helper.php`), instant upload previews, Table/Cards catalog switcher, and visual product cards.
15. **Step 15:** Sales recording & profit/revenue analytics (`sales.php`), `sales` table with price snapshotting, automatic atomic stock deduction + `OUT` history logging, period filters, Top Selling items, and printable customer receipts (`sale_receipt.php`).
16. **Step 16:** Shopkeeper login & session authentication (`users` table, `includes/auth.php`, `login.php`, `logout.php`, `change_password.php`), protecting all shopkeeper management routes while keeping the public customer storefront (`store.php`) open.
17. **Step 17:** Printable & CSV inventory/sales reports (`reports.php`, `export_csv.php`) with category valuation summaries, supplier restock checklists, UTF-8 CSV exports, formula-injection neutralization, and clean print layout.
