-- Step 1: Create the MySQL database for Clothing Shop Stock Management System

CREATE DATABASE IF NOT EXISTS `clothing_shop_db`
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE `clothing_shop_db`;

-- Step 2: Create the products table to store clothing items and stock details

CREATE TABLE IF NOT EXISTS `products` (
    `id`             INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `product_name`   VARCHAR(150) NOT NULL,
    `category`       VARCHAR(80) NOT NULL,
    `size`           VARCHAR(20) NOT NULL,
    `color`          VARCHAR(50) NOT NULL,
    `purchase_price`   DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    `selling_price`    DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    `discount_percent` TINYINT UNSIGNED NOT NULL DEFAULT 0,
    `quantity`         INT UNSIGNED NOT NULL DEFAULT 0,
    `is_active`        TINYINT(1) NOT NULL DEFAULT 1,
    `image_path`       VARCHAR(255) NULL DEFAULT NULL,
    `created_at`     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `idx_products_name` (`product_name`),
    INDEX `idx_products_category` (`category`),
    INDEX `idx_products_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Step 8: Create the stock_transactions table to record stock additions (and future reductions)

CREATE TABLE IF NOT EXISTS `stock_transactions` (
    `id`               INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `product_id`       INT UNSIGNED NOT NULL,
    `transaction_type` ENUM('IN', 'OUT') NOT NULL,
    `quantity`         INT UNSIGNED NOT NULL,
    `description`      VARCHAR(255) NOT NULL DEFAULT '',
    `created_at`       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `idx_stock_tx_product` (`product_id`),
    INDEX `idx_stock_tx_type` (`transaction_type`),
    INDEX `idx_stock_tx_created` (`created_at`),
    CONSTRAINT `fk_stock_tx_product`
        FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Step 10: Create settings table for configurable minimum stock level

CREATE TABLE IF NOT EXISTS `settings` (
    `setting_key`   VARCHAR(50) NOT NULL,
    `setting_value` VARCHAR(100) NOT NULL,
    `updated_at`    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO `settings` (`setting_key`, `setting_value`)
VALUES ('low_stock_threshold', '5');

-- Step 11: Create the product_categories table for manageable clothing categories

CREATE TABLE IF NOT EXISTS `product_categories` (
    `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `name`       VARCHAR(80) NOT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_product_categories_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO `product_categories` (`name`) VALUES
    ('Accessories'),
    ('Activewear'),
    ('Beauty & Fragrances'),
    ('Bridal Dresses'),
    ('Bridal Gowns & Walima'),
    ('Dresses'),
    ('Formal Wear'),
    ('Hoodies'),
    ('Jackets'),
    ('Jeans'),
    ('Lawn & Pret'),
    ('Other'),
    ('Shalwar Kameez'),
    ('Sherwani & Waistcoats'),
    ('Shirts'),
    ('T-Shirts'),
    ('Trousers'),
    ('Women''s Handbags'),
    ('Women''s Winter Wear');

INSERT IGNORE INTO `product_categories` (`name`)
SELECT DISTINCT `category` FROM `products` WHERE `category` <> '';

-- Step 15: Create the sales table to track customer sales, revenue, cost, and profit

CREATE TABLE IF NOT EXISTS `sales` (
    `id`                  INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `product_id`          INT UNSIGNED NOT NULL,
    `customer_name`       VARCHAR(100) NOT NULL DEFAULT 'Walk-in Customer',
    `quantity_sold`       INT UNSIGNED NOT NULL,
    `unit_purchase_price` DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    `unit_selling_price`  DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    `total_amount`        DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    `total_profit`        DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    `notes`               VARCHAR(255) NOT NULL DEFAULT '',
    `sold_at`             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `idx_sales_product` (`product_id`),
    INDEX `idx_sales_sold_at` (`sold_at`),
    CONSTRAINT `fk_sales_product`
        FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Step 16: Create the users table for shopkeeper login & session authentication

CREATE TABLE IF NOT EXISTS `users` (
    `id`            INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `username`      VARCHAR(50) NOT NULL,
    `full_name`     VARCHAR(100) NOT NULL,
    `password_hash` VARCHAR(255) NOT NULL,
    `role`          VARCHAR(30) NOT NULL DEFAULT 'shopkeeper',
    `created_at`    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_users_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Initial shopkeeper account (bcrypt hash; see Shopkeeper Business Guide PDF for credentials)
INSERT IGNORE INTO `users` (`username`, `full_name`, `password_hash`, `role`)
VALUES ('syedadmin', 'Syed Amir Hayat Kakakhel', '$2y$10$dz1IKS5CLJ7oELF4MDj1zet6Ly9hnMTZ/sJf6Vt.axu2.bGy9E3ZO', 'shopkeeper');

-- Multi-image gallery table for products (supports multiple studio & detail angles per item)
CREATE TABLE IF NOT EXISTS `product_images` (
    `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `product_id` INT UNSIGNED NOT NULL,
    `image_path` VARCHAR(255) NOT NULL,
    `sort_order` TINYINT UNSIGNED NOT NULL DEFAULT 0,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `idx_product_images_product` (`product_id`, `sort_order`),
    CONSTRAINT `fk_product_images_product`
        FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Demo Access Leads table (captures prospective buyer inquiries on demo.php before unlocking live demo)
CREATE TABLE IF NOT EXISTS `demo_leads` (
    `id`              INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `full_name`       VARCHAR(120) NOT NULL,
    `business_name`   VARCHAR(150) NOT NULL,
    `whatsapp_phone`  VARCHAR(40) NOT NULL,
    `city`            VARCHAR(100) NOT NULL,
    `email`           VARCHAR(160) NOT NULL DEFAULT '',
    `interested_plan` VARCHAR(100) NOT NULL DEFAULT 'Special Offer ($300 for All)',
    `source`          VARCHAR(60) NOT NULL DEFAULT 'github',
    `created_at`      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `idx_demo_leads_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
