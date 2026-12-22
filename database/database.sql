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
    `purchase_price` DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    `selling_price`  DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    `quantity`       INT UNSIGNED NOT NULL DEFAULT 0,
    `created_at`     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `idx_products_name` (`product_name`),
    INDEX `idx_products_category` (`category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
