# Clothing Shop Stock Management System

A clean, beginner-friendly full-stack **Clothing Shop Stock Management System** built with **Core PHP (MySQLi prepared statements)**, **MySQL**, **HTML5**, **CSS3**, **Bootstrap 5**, and **JavaScript** for **XAMPP**.

Designed to help clothing shopkeepers track garments, categories, sizes, colors, purchase/selling prices, and real-time stock quantities with clear low-stock and out-of-stock indicators.

---

## Features

- **Live Inventory Dashboard (`index.php`)**
  - Real-time KPI summary cards: Total Products, Available Units, Low Stock Items (`<= 5`), and Total Stock Value.
  - Stock Health breakdown (Healthy, Low Stock, and Out of Stock counts).
  - Recently added clothing items table updated automatically from MySQL.
- **Add Product (`add_product.php`)**
  - Responsive Bootstrap 5 form for Product Name, Category, Size, Color, Purchase Price, Selling Price, and Stock Quantity.
  - Complete server-side input validation with sticky form fields so valid entries are preserved on error.
  - Secure `INSERT` using MySQLi prepared statements, CSRF protection, and Post/Redirect/Get (PRG) to prevent duplicate submissions on refresh.
- **View & Search Products (`products.php`)**
  - Responsive Bootstrap 5 table listing all clothing products with formatted prices, quantities, and dates.
  - Safe `GET` search across product name, category, color, and size using parameterized `LIKE` queries.
  - Clear stock status indicators combining color and icons:
    - **In Stock** (`> 5` units)
    - **Low Stock** (`1–5` units)
    - **Out of Stock** (`0` units)
- **Edit Product (`edit_product.php`)**
  - Retrieves the selected product by validated ID and pre-populates the form.
  - Validates changes on the server and updates MySQL securely using `UPDATE ... WHERE id = ?`.
  - Gracefully handles missing or invalid product IDs.
- **Delete Product (`delete_product.php`)**
  - Bootstrap 5 confirmation modal displaying the exact item name, size, and color before deletion.
  - Enforces `POST`-only deletion with CSRF token verification and MySQLi prepared `DELETE` statements.
  - Displays clear one-time success or error flash messages.
- **Reusable Layout & Responsive UI**
  - Shared `includes/header.php`, `includes/sidebar.php`, and `includes/footer.php` templates.
  - Desktop left sidebar that adapts into a Bootstrap 5 mobile offcanvas drawer on tablets and phones.

---

## Technology Stack

| Layer | Technology |
| :--- | :--- |
| Backend | Core PHP 8+ (MySQLi with prepared statements) |
| Database | MySQL / MariaDB (`utf8mb4`) |
| Frontend | HTML5, CSS3, Bootstrap 5.3, Bootstrap Icons, Vanilla JavaScript |
| Local Server | XAMPP (Apache + MySQL) |

---

## Project Structure

```text
clothing-shop-stock-manager/
├── assets/
│   ├── css/
│   │   └── style.css          # Custom layout & form styling on top of Bootstrap 5
│   └── js/
│       └── main.js            # Delete confirmation modal behavior
├── config/
│   └── db.php                 # Reusable MySQLi database connection
├── database/
│   └── database.sql           # SQL script to create clothing_shop_db and products table
├── includes/
│   ├── header.php             # Reusable HTML head & top navbar
│   ├── sidebar.php            # Reusable desktop sidebar + mobile offcanvas navigation
│   └── footer.php             # Reusable footer & Bootstrap 5 / project scripts
├── add_product.php            # Create new clothing product
├── delete_product.php         # Secure POST handler to delete a product
├── edit_product.php           # Retrieve & update an existing product
├── index.php                  # Live inventory dashboard
├── products.php               # View & search products table with stock status badges
├── test_connection.php        # MySQLi connection verification tool
├── .gitignore
└── README.md
```

---

## Database Schema

Database name: **`clothing_shop_db`**  
Table: **`products`**

| Column | Type | Description |
| :--- | :--- | :--- |
| `id` | `INT UNSIGNED AUTO_INCREMENT PRIMARY KEY` | Unique identifier for each product |
| `product_name` | `VARCHAR(150) NOT NULL` | Name of the clothing item |
| `category` | `VARCHAR(80) NOT NULL` | Apparel category (T-Shirts, Jeans, Jackets, etc.) |
| `size` | `VARCHAR(20) NOT NULL` | Garment size (`XS`–`XXL`, waist sizes, `Free Size`) |
| `color` | `VARCHAR(50) NOT NULL` | Color name |
| `purchase_price` | `DECIMAL(10, 2) NOT NULL DEFAULT 0.00` | Supplier cost price |
| `selling_price` | `DECIMAL(10, 2) NOT NULL DEFAULT 0.00` | Customer retail price |
| `quantity` | `INT UNSIGNED NOT NULL DEFAULT 0` | Available units in stock |
| `created_at` | `TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP` | Date and time when the product was added |

---

## Local Setup Instructions (XAMPP)

1. **Install & Start XAMPP**
   - Open **XAMPP Control Panel** and start **Apache** and **MySQL**.
2. **Place the Project in `htdocs`**
   - Clone or copy this repository into your XAMPP `htdocs` folder, for example:
     ```bash
     git clone https://github.com/ITSAAMI/clothing-shop-stock-manager.git
     ```
     *(Or place the files in `xampp/htdocs/CMS/`.)*
3. **Create the Database & Table**
   - Open `http://localhost/phpmyadmin/`.
   - Click the **Import** tab, select `database/database.sql`, and click **Import**.
   - This creates `clothing_shop_db` and the `products` table automatically.
4. **Verify Database Credentials**
   - Check `config/db.php` (defaults match standard XAMPP settings: host `localhost`, user `root`, empty password `''`, database `clothing_shop_db`).
5. **Test & Launch**
   - Verify the connection at `http://localhost/<folder-name>/test_connection.php`.
   - Open the dashboard at `http://localhost/<folder-name>/index.php`.

---

## Security Practices Applied

- **SQL Injection Protection:** Every database query (`SELECT`, `INSERT`, `UPDATE`, `DELETE`) uses MySQLi prepared statements (`prepare`, `bind_param`, `execute`).
- **XSS Protection:** All dynamic values rendered in HTML are escaped with `htmlspecialchars(..., ENT_QUOTES, 'UTF-8')`, and JavaScript uses `textContent` rather than `innerHTML`.
- **CSRF Protection:** All state-changing `POST` forms (Add, Edit, Delete) include and verify a per-session CSRF token via `hash_equals()`.
- **Safe Destructive Actions:** Product deletion requires an explicit confirmation modal and rejects HTTP `GET` requests.
- **Duplicate-Submit Prevention:** Add, Edit, and Delete actions follow the Post/Redirect/Get (PRG) pattern with one-time session flash messages.

---

## Step-by-Step Development Timeline

1. **Step 1:** Project folder architecture, MySQL database setup (`clothing_shop_db`), reusable MySQLi connection (`config/db.php`), and connection test page (`test_connection.php`).
2. **Step 2:** Clothing shop database design and `products` table creation (`database/database.sql`).
3. **Step 3:** Responsive Bootstrap 5 layout (`header.php`, `sidebar.php`, `footer.php`, `style.css`) and live Dashboard (`index.php`).
4. **Step 4:** Add Product page (`add_product.php`) with validation, CSRF token, PRG pattern, and MySQLi `INSERT`.
5. **Step 5:** View Products page (`products.php`) with responsive table, search (`LIKE` prepared statement), and stock status indicators.
6. **Step 6:** Edit Product page (`edit_product.php`) with record retrieval, pre-filled validation, and secure MySQLi `UPDATE`.
7. **Step 7:** Delete Product functionality (`delete_product.php`, `assets/js/main.js`) with Bootstrap 5 confirmation modal, `POST`-only CSRF protection, and flash feedback, plus complete project documentation.
