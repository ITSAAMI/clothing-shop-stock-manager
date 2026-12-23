# Clothing Shop Stock Management System (Syed & Sons)

A clean, beginner-friendly full-stack **Clothing Shop Stock Management System & Customer Storefront** built for the **Pakistan retail market (PKR / `Rs.`)** using **Core PHP (MySQLi prepared statements)**, **MySQL**, **HTML5**, **CSS3**, **Bootstrap 5**, and **JavaScript** for **XAMPP**.

Built incrementally across **Phase 1 (Core Product CRUD)**, **Phase 2 (Stock Management)**, and **Phase 3 (Pakistan Retail UI/UX, Bridal & Multi-Image Catalog, Sales Analytics & Clean Storefront)** so shopkeepers can track garments, dynamic categories, multi-photo galleries, per-product `% OFF` discounts, sizes, colors, purchase/selling prices in PKR (`Rs.`), real-time stock additions & reductions, customer sales & profit analytics, printable receipts, configurable low-stock alerts, CSV reports, and a clean customer storefront with an 11.11 Urdu promotional banner.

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

### Phase 3 — Pakistan Retail UI/UX, Visual Multi-Image Catalog & Sales Analytics
- **Streamlined Retail Design System & Navigation (`assets/css/style.css`, `includes/header.php`, `includes/sidebar.php`, `includes/footer.php`):** Single-row sticky shopkeeper navbar with global search, live low-stock bell badge, and clean 244px sidebar with rounded active indicators, standard non-AI Bootstrap Icons, photo-backed category tiles, and deep-navy footer with scroll-to-top.
- **Multi-Image Product Galleries & Per-Product Discounts (`includes/upload_helper.php`, `add_product.php`, `edit_product.php`, `products.php`, `product.php`):** Secure JPG/PNG/WebP main image + up to 5 extra gallery photos (`product_images` table, real MIME/image validation, 2 MB limit, random filenames, Apache execution block in `uploads/.htaccess`, per-photo remove checkboxes, shared sample photo protection), per-product `discount_percent` (`0–90% OFF`) with live PKR (`Rs.`) net-price & savings calculation, `Unstitched` size support, Table/Cards view switcher, and a dedicated public product detail page (`product.php`) with an interactive `#pdpGallery` thumbnail viewer and WhatsApp ordering (`0311-9899940`).
- **Pakistan PKR Market & 35+ Sample Catalog (`database/seed_sample_data.sql`, `config/db.php`):** Full Pakistani Rupee (`Rs.`) currency formatting via `formatPKR()` across all admin, storefront, receipt, and CSV pages. Pre-seeded with **35 authentic Pakistani clothing items** — including **8 Female Bridal Dresses** (Barat, Walima, Mehndi, Nikah), **Formal Wear**, **Lawn & Pret**, **Shalwar Kameez**, and **Sherwani & Waistcoats** — backed by **27 verified studio/bridal JPEG photos** and **48 gallery image rows**.
- **Clean Public Storefront & Red/Yellow Blinking 11.11 Urdu Offer Banner (`store.php`, `assets/images/sale_11_11_banner.svg`):** Lightweight, uncluttered public storefront with a single sticky navbar, a vivid **Red & Yellow blinking 11.11 Urdu ticker & hero sale banner** styled with iPhone-style Urdu typography (`SF Arabic`, `Geeza Pro`, `Noto Nastaliq Urdu`) and a custom vector SVG graphic, 6 photo-backed category tiles, a slide-over **Filters drawer** (`#storeFilterDrawer` for keyword, category, size, color, PKR budget, and sale/stock filters), auto-submit sorting, and **12-items-per-page pagination** — without exposing shopkeeper cost or profit data.
- **Sales Recording, Profit Analytics & Printable Receipts (`sales.php`, `sale_receipt.php`):** Record customer sales in PKR inside a single atomic MySQL transaction that locks the product, verifies stock, deducts `products.quantity`, snapshots purchase/selling price & net profit into `sales`, and logs a synchronized `OUT` movement in `stock_transactions`. Includes All Time / Today / Last 7 Days / Last 30 Days filters, Revenue/Profit/Margin KPI cards, live sale total calculator, Top Selling Clothing Items ranking, and print-ready receipts (`@media print`).
- **Shopkeeper Login, Hardened Security & Session Protection (`includes/auth.php`, `login.php`, `logout.php`, `change_password.php`, `.htaccess`, `config/db.php`):** Protects all shopkeeper management pages behind secure PHP session authentication (`users` table with bcrypt `password_hash()` / `password_verify()`, `HttpOnly` + `SameSite=Lax` + `session.use_strict_mode` cookies, `session_regenerate_id(true)` on login, **5-attempt brute-force 2-minute lockout**, **30-minute idle session auto-lock**, HTTP security headers `X-Frame-Options` / `X-Content-Type-Options` / `Referrer-Policy` / `Permissions-Policy`, production error suppression, whitelisted redirect protection, CSRF-protected `POST` sign-out, and an Account Security password change page) while keeping `store.php` and `product.php` publicly accessible to customers.
- **Executive Business User Manuals (`docs/Syed-and-Sons-Business-Guide-English.pdf`, `docs/Syed-and-Sons-Business-Guide-Urdu.pdf`):** Dedicated 6-page A4 illustrated PDF guides in **English** and **Urdu (Noto Nastaliq Urdu)** with live application screenshots, retail ROI workflow overview, `syedandsons.com` links, and developer contact cover.
- **Printable & CSV Inventory/Sales Reports (`reports.php`, `export_csv.php`):** Executive PKR valuation by category, period sales/profit summaries, low-stock supplier restock checklists, one-click print formatting (`@media print`), and 3 spreadsheet-ready UTF-8 CSV exports (Inventory Valuation, Sales & Profit, and Low Stock Restock List) with Excel/Sheets formula-injection neutralization.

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
│   │   └── style.css          # Retail design system, iPhone Urdu typography, Red/Yellow 11.11 animations & print styles
│   ├── images/
│   │   ├── developer_amir.png    # System Architect & Developer portrait
│   │   └── sale_11_11_banner.svg # Custom vivid Red & Yellow 11.11 Urdu Sale promotional vector artwork
│   └── js/
│       └── main.js            # Delete modals, multi-image previews, gallery switcher, countdown & live PKR calculators
├── config/
│   └── db.php                 # Reusable MySQLi connection, formatPKR(), getDiscountedPrice() & shared DB helpers
├── database/
│   ├── database.sql           # Complete schema (7 tables: products, product_images, stock_transactions, settings, product_categories, sales, users)
│   ├── seed_sample_data.sql   # Idempotent Pakistan catalog (35 products incl. 8 bridal dresses, 48 gallery rows & PKR sales)
│   ├── seed_yourmart_women.sql # Idempotent YourMart women's dropshipping catalog (55 products, wholesale cost + profit pricing, 197 extra gallery rows)
│   ├── seed_bridal_gowns.sql  # Idempotent Bridal Gowns & Walima collection (166 grouped products covering 825 unique gown photos)
│   └── deploy_hosting.sql     # 1-click shared-hosting SQL dump (no CREATE/USE DB) for InfinityFree / cPanel phpMyAdmin
├── docs/
│   ├── Syed-and-Sons-Business-Guide-English.pdf # Illustrated 6-page Business User Manual (English, public-safe)
│   └── Syed-and-Sons-Business-Guide-Urdu.pdf    # Illustrated 6-page Business User Manual (Urdu / Nastaliq, public-safe)
├── includes/
│   ├── auth.php               # Reusable shopkeeper session authentication & redirect guard
│   ├── header.php             # Clean single-row sticky shopkeeper navbar with search, alert bell & sign-out
│   ├── sidebar.php            # Clean desktop sidebar + mobile offcanvas navigation
│   ├── footer.php             # Reusable deep-navy footer & scripts
│   └── upload_helper.php      # Secure single & multi-photo upload validation, gallery helpers & cleanup
├── uploads/
│   ├── .htaccess              # Disables script execution inside uploads/
│   └── products/              # Product photos (27 bundled studio & Pakistani bridal/ethnic sample JPEGs)
├── add_product.php            # Create new clothing product (PKR prices, % OFF discount & multi-photo upload)
├── add_stock.php              # Phase 2: Record incoming stock (IN)
├── categories.php             # Phase 2: Manage dynamic product categories
├── change_password.php        # Phase 3: Shopkeeper account security / password update page
├── delete_product.php         # Phase 1: Secure POST delete handler (cascades gallery & removes uploads)
├── edit_product.php           # Edit product (PKR prices, % OFF discount, main & extra gallery photo manager)
├── export_csv.php             # Phase 3: Auth-protected PKR CSV exporter (Inventory, Sales, Low Stock)
├── index.php                  # Live PKR inventory dashboard & low-stock warning banner (auth protected)
├── login.php                  # Phase 3: Shopkeeper sign-in page (bcrypt password_verify)
├── logout.php                 # Phase 3: Secure POST-only CSRF-verified sign-out handler
├── low_stock.php              # Phase 2: Configurable low-stock alerts & restock view
├── product.php                # Public product detail page with multi-image gallery, % OFF & WhatsApp order
├── products.php               # View, search & manage clothing products (Table & Cards views, On Sale filter)
├── reduce_stock.php           # Phase 2: Record outgoing stock (OUT) with negative-stock guard
├── reports.php                # Phase 3: Printable PKR valuation/sales reports & CSV download center
├── sales.php                  # Phase 3: Record customer sales & PKR revenue/profit analytics
├── sale_receipt.php           # Phase 3: Printable PKR customer sales receipt
├── stock_history.php          # Phase 2: Filterable inventory transaction history
├── store.php                  # Public storefront (blinking Red/Yellow 11.11 Urdu banner, slide-over filters & pagination)
├── test_connection.php        # MySQLi connection verification page
├── .gitignore
└── README.md
```

---

## Database Schema

Database name: **`clothing_shop_db`** (`utf8mb4_unicode_ci`, `InnoDB`)

1. **`products`** — Clothing inventory catalog (`id`, `product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`, `created_at`).
2. **`product_images`** — Multi-photo gallery images per product (`id`, `product_id` FK → `products.id ON DELETE CASCADE`, `image_path`, `sort_order`, `created_at`).
3. **`stock_transactions`** — Atomic stock movement ledger (`id`, `product_id` FK → `products.id ON DELETE CASCADE`, `transaction_type ENUM('IN','OUT')`, `quantity`, `description`, `created_at`).
4. **`settings`** — Configurable key-value store (`setting_key`, `setting_value`, `updated_at`), storing `low_stock_threshold` (default `5`).
5. **`product_categories`** — Manageable clothing categories (`id`, `name UNIQUE`, `created_at`), seeded with Pakistani & standard apparel categories (`Bridal Dresses`, `Formal Wear`, `Lawn & Pret`, `Shalwar Kameez`, `Sherwani & Waistcoats`, etc.).
6. **`sales`** — Customer sales & profit ledger (`id`, `product_id` FK → `products.id ON DELETE CASCADE`, `customer_name`, `quantity_sold`, `unit_purchase_price`, `unit_selling_price`, `total_amount`, `total_profit`, `notes`, `sold_at`), snapshotting PKR prices at sale time so later product price edits never alter historical reports.
7. **`users`** — Shopkeeper authentication accounts (`id`, `username UNIQUE`, `full_name`, `password_hash`, `role`, `created_at`), seeded with shopkeeper account **`syedadmin`** (bcrypt hashed; update anytime via **Account Security** after signing in).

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
   - This safely creates `clothing_shop_db` and all 7 tables (`products`, `product_images`, `stock_transactions`, `settings`, `product_categories`, `sales`, `users`).
   - *(Optional)* Import `database/seed_sample_data.sql`, `database/seed_yourmart_women.sql`, and `database/seed_bridal_gowns.sql` (or 1-click `database/deploy_hosting.sql` for all **256 products** and **904 multi-angle gallery rows**).
4. **Check Credentials:** Verify `config/db.php` matches your XAMPP MySQL settings (default: `localhost`, user `root`, empty password `''`).
5. **Verify & Open:**
   - Public Customer Storefront: `http://localhost/<folder-name>/store.php`
   - Sample Product Detail & Gallery: `http://localhost/<folder-name>/product.php?id=1`
   - Shopkeeper Login & Dashboard: `http://localhost/<folder-name>/login.php` (Username: **`syedadmin`** — use the private owner credential or reset via `users` / **Account Security**)

### Business User Manuals (PDF)
- **English Guide:** [`docs/Syed-and-Sons-Business-Guide-English.pdf`](docs/Syed-and-Sons-Business-Guide-English.pdf)
- **Urdu Guide (اردو):** [`docs/Syed-and-Sons-Business-Guide-Urdu.pdf`](docs/Syed-and-Sons-Business-Guide-Urdu.pdf)

### Deploying Free Online (InfinityFree / Shared Hosting)
Ready-to-deploy hosting config (`config/local.example.php`), security `.htaccess`, and a 1-click shared-hosting database dump (`database/deploy_hosting.sql`) are included. Follow the step-by-step guide in **[DEPLOY.md](DEPLOY.md)**.

---

## Security & Data Integrity Practices

- **SQL Injection Prevention:** Every query (`SELECT`, `INSERT`, `UPDATE`, `DELETE`) uses MySQLi prepared statements with bound parameters.
- **Database Transactions:** Stock additions, stock reductions, customer sales (stock deduction + sale snapshot + `OUT` ledger entry), category renames, and category deletions run inside InnoDB transactions (`begin_transaction`, `FOR UPDATE`, `commit`, `rollback`) to keep related tables consistent.
- **Negative-Stock Prevention:** Enforced at three layers—transactional PHP check, conditional SQL `WHERE quantity >= ?`, and `INT UNSIGNED` schema constraint.
- **Session Authentication, Brute-Force Lockout & Security Headers:** Shopkeeper pages enforce `requireShopkeeperAuth()` (`HttpOnly` + `SameSite=Lax` + `use_strict_mode` cookies, `session_regenerate_id(true)` on login, **5-attempt 2-minute brute-force lockout**, **30-minute idle session auto-lock**, bcrypt `password_hash()` / `password_verify()`, whitelisted `next` redirect validation, HTTP security headers `X-Frame-Options` / `X-Content-Type-Options` / `Referrer-Policy` / `Permissions-Policy`, production `display_errors = 0`, and CSRF-verified `POST` logout) while keeping `store.php` publicly viewable without cost/profit data.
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
18. **Catalog & Icon Polish:** Expanded professional apparel imagery, replaced generic icons with crisp standard retail icons, and added photo-backed category browse tiles.
19. **Pakistan PKR Market, Bridal Dresses & Multi-Image Galleries:** Converted all pricing to Pakistani Rupees (`Rs.`), added `products.discount_percent` (`% OFF`), `product_images` multi-photo galleries, public `product.php` detail page with interactive gallery & WhatsApp ordering, multi-photo uploads/removal in `add_product.php` & `edit_product.php`, and seeded 35 Pakistani products (including 8 Female Bridal Dresses).
20. **Clean UI/UX Redesign, Navbar Cleanup & Blinking 11.11 Urdu Sale Banner:** Streamlined both shopkeeper (`includes/header.php`, `includes/sidebar.php`) and customer (`store.php`, `product.php`) navigation bars, added iPhone-style Urdu typography (`SF Arabic`, `Geeza Pro`, `Noto Nastaliq Urdu`) with a vivid Red & Yellow blinking 11.11 Urdu Sale Banner (`assets/images/sale_11_11_banner.svg`), moved storefront filters into a clean slide-over drawer (`#storeFilterDrawer`), and added 12-items-per-page pagination.
21. **Production Security Hardening, Live Hosting & Dual-Language Business PDF Guides:** Deployed live on InfinityFree with **256 products / 904 multi-angle gallery rows / 19 categories**, hardened `.htaccess`, `config/db.php`, `includes/auth.php`, and `login.php` (HTTP security headers, 5-attempt brute-force lockout, 30-min idle auto-lock, rotated bcrypt credentials, developer credit card), and published separate illustrated **English & Urdu Business User Manual PDFs** in `docs/`.

---

## Developer & System Architect

- **Name:** Syed Amir Hayat Kakakhel
- **Role:** System Designer & Software Engineer
- **WhatsApp:** [`0311-9899940`](https://wa.me/923119899940)
- **GitHub:** [@ITSAAMI](https://github.com/ITSAAMI)
