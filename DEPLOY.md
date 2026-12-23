# Free Hosting Deployment Guide — Syed & Sons (PHP + MySQL)

This project is built with **Core PHP 8+ (MySQLi)** and **MySQL/MariaDB** (~25 MB total across ~316 small files), so it runs smoothly on free shared PHP + MySQL hosting with **no credit card required**.

---

## Best Free Hosting Choice: InfinityFree

| Feature | InfinityFree (Recommended) |
| :--- | :--- |
| **Cost / Credit Card** | 100% Free forever — **No credit card needed** |
| **PHP & MySQL** | PHP 8.4 + MySQL 8.0 / MariaDB + phpMyAdmin |
| **Storage & Ads** | 5 GB disk space, **no forced ads** on your store |
| **Free Subdomain & SSL** | Free `.rf.gd` / `.infinityfreeapp.com` domain + Free SSL (`https://`) |
| **Daily Limit** | 50,000 hits/day (our `.htaccess` caches images/CSS to save hits) |
| **File Upload Limit** | Max 10 MB per individual file (use **FileZilla FTP** instead of uploading one big ZIP) |

> **Alternative free hosts (same steps):** [AeonFree](https://aeonfree.com/), [ByetHost](https://byet.host/), or [FreeHosting](https://www.free-hosting.org/). *(Avoid AwardSpace's free tier because it still runs outdated PHP 7.)*

---

## Step-by-Step Deployment on InfinityFree (10 Minutes)

### Step 1 — Create Your Free Hosting Account
1. Go to [infinityfree.com](https://www.infinityfree.com/) and create a free account.
2. Click **Create Account** → choose **Free Plan**.
3. Pick a free subdomain (for example: `syedandsons.rf.gd` or `syedandsons.infinityfreeapp.com`) and finish setup.
4. Wait 1–2 minutes until the account status shows **Active**, then click **Control Panel (VistaPanel)**.

---

### Step 2 — Create the MySQL Database & Import Data (1 Click)
1. Inside **Control Panel**, open **MySQL Databases**.
2. Create a new database (e.g., `syedandsons`). Your host will assign a full name like `if0_12345678_syedandsons`.
3. Copy and save these **4 MySQL values** shown on that page:
   - **MySQL Hostname** (e.g., `sql305.infinityfree.com`)
   - **MySQL Username** (e.g., `if0_12345678`)
   - **MySQL Password** (your vPanel password — click *Show/Hide* in the InfinityFree Client Area)
   - **MySQL Database Name** (e.g., `if0_12345678_syedandsons`)
4. Click **phpMyAdmin** next to your new database.
5. Click the **Import** tab → choose **`database/deploy_hosting.sql`** from your PC (`d:\xampp\htdocs\CMS\database\deploy_hosting.sql`) → click **Import**.
   - This file has no `CREATE DATABASE` / `USE` statements, so it imports all **7 tables**, **256 products**, **904 multi-angle gallery photos**, **19 categories**, sample sales, and the hardened shopkeeper account cleanly in one click.

---

### Step 3 — Create `config/local.php` With Your Live Credentials
1. In `d:\xampp\htdocs\CMS\config\`, make a copy of `local.example.php` and name it **`local.php`**.
2. Open `config/local.php` and paste your 4 InfinityFree MySQL details:

```php
<?php
return [
    'host' => 'sql305.infinityfree.com',
    'user' => 'if0_12345678',
    'pass' => 'YOUR_VPANEL_PASSWORD',
    'name' => 'if0_12345678_syedandsons',
    'port' => 3306,
];
```

> **Security note:** `config/local.php` is listed in `.gitignore`, so your live password will never be pushed to GitHub.

---

### Step 4 — Upload All Files via FileZilla (Free FTP)
Because InfinityFree blocks single files larger than 10 MB, upload the extracted folder directly using [FileZilla Client](https://filezilla-project.org/):

1. In your InfinityFree Client Area, click **FTP Details** to see:
   - **FTP Hostname** (e.g., `ftpupload.net`)
   - **FTP Username** (`if0_12345678`)
   - **FTP Password** (same vPanel password)
   - **Port:** `21`
2. Connect in FileZilla and open the remote **`htdocs/`** folder on the right pane.
3. On the left pane, open `d:\xampp\htdocs\CMS\`.
4. Select **everything inside `CMS` EXCEPT `.git`** (make sure `.htaccess`, `config/local.php`, `assets/`, `includes/`, `uploads/`, and all `.php` files are selected) and drag them into the remote **`htdocs/`** folder.
5. Wait ~1–2 minutes for all files to finish uploading.

---

### Step 5 — Enable Free SSL (`https://`)
1. In the InfinityFree Client Area, open **Free SSL Certificates** → **New SSL Certificate**.
2. Enter your subdomain (`syedandsons.rf.gd`), choose **Google Trust Services** or **Let's Encrypt**, click **Set Up CNAME Record Automatically**, and once issued click **Install SSL Certificate Automatically**.
3. Wait ~15 minutes for HTTPS to activate.

---

### Step 6 — Test Your Live Site & Secure Your Admin Password
1. **Public Storefront (Default Homepage):** Open `https://your-subdomain/`
   - Because `.htaccess` sets `DirectoryIndex store.php index.php`, visitors land directly on the **Syed & Sons** storefront.
2. **Shopkeeper Admin Panel:** Open `https://your-subdomain/login.php`
   - Sign in with your rotated **`syedadmin`** shopkeeper account (kept securely in your private owner guide — never stored in public GitHub).
   - You can rotate your password anytime via **Account Security** in the left menu.
3. Test adding a product photo from **Add Product** to verify `uploads/products/` is writable (default `755` permissions on InfinityFree work automatically).

---

## Troubleshooting

| Issue | Quick Fix |
| :--- | :--- |
| **"Unable to connect to the database"** | Double-check `host`, `user`, `pass`, and `name` inside `htdocs/config/local.php` (never use `localhost` on InfinityFree — use `sqlXXX.infinityfree.com`). |
| **Root URL opens Login instead of Store** | Confirm hidden file `.htaccess` was uploaded into `htdocs/` (enable *Show Hidden Files* in FileZilla if needed). |
| **Product photo upload fails** | Right-click `htdocs/uploads/products` in FileZilla → **File permissions** → set to `755`. |
| **New domain shows "Site Not Found"** | New free subdomains can take 15–60 minutes for DNS propagation; try opening in mobile data / Incognito. |
