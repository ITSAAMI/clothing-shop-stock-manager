-- Syed & Sons Bridal Gowns & Walima Collection (Grouped Multi-Image Catalog)
-- 166 professional products covering all 825 unique bridal gown photos
-- Idempotent: safe to re-run without creating duplicates.

USE `clothing_shop_db`;

INSERT IGNORE INTO `product_categories` (`name`) VALUES ('Bridal Gowns & Walima');

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 01', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 5, 1, 'uploads/products/sample_bg_001.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 01');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_002.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_002.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_003.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_003.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_004.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_004.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_005.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_005.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 02', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 3, 1, 'uploads/products/sample_bg_006.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 02');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_007.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_007.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_008.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_008.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_009.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_009.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_010.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_010.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 03', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 6, 1, 'uploads/products/sample_bg_011.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 03');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_012.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_012.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_013.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_013.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_014.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_014.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_015.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_015.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 04', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 4, 1, 'uploads/products/sample_bg_016.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 04');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_017.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_017.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_018.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_018.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_019.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_019.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_020.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_020.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 05', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 2, 1, 'uploads/products/sample_bg_021.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 05');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_022.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_022.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_023.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_023.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_024.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_024.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_025.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_025.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 06', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 5, 1, 'uploads/products/sample_bg_026.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 06');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_027.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_027.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_028.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_028.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_029.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_029.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_030.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_030.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 07', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 3, 1, 'uploads/products/sample_bg_031.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 07');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_032.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_032.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_033.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_033.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_034.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_034.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_035.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_035.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 08', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 6, 1, 'uploads/products/sample_bg_036.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 08');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_037.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_037.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_038.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_038.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_039.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_039.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_040.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_040.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 09', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 4, 1, 'uploads/products/sample_bg_041.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 09');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_042.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_042.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_043.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_043.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_044.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_044.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_045.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_045.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 10', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 2, 1, 'uploads/products/sample_bg_046.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 10');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_047.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_047.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_048.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_048.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_049.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_049.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_050.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_050.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 11', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 5, 1, 'uploads/products/sample_bg_051.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 11');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_052.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_052.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_053.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_053.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_054.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_054.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_055.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_055.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 12', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 3, 1, 'uploads/products/sample_bg_056.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 12');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_057.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_057.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_058.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_058.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_059.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_059.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_060.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_060.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 13', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 6, 1, 'uploads/products/sample_bg_061.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 13');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_062.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_062.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_063.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_063.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_064.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_064.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_065.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_065.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 14', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 4, 1, 'uploads/products/sample_bg_066.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 14');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_067.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_067.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_068.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_068.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_069.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_069.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_070.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_070.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 15', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 2, 1, 'uploads/products/sample_bg_071.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 15');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_072.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_072.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_073.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_073.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_074.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_074.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_075.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_075.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 16', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 5, 1, 'uploads/products/sample_bg_076.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 16');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_077.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_077.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_078.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_078.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_079.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_079.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_080.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_080.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 17', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 3, 1, 'uploads/products/sample_bg_081.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 17');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_082.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_082.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_083.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_083.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_084.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_084.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_085.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_085.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 18', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 6, 1, 'uploads/products/sample_bg_086.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 18');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_087.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_087.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_088.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_088.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_089.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_089.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_090.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_090.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 19', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 4, 1, 'uploads/products/sample_bg_091.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 19');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_092.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_092.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_093.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_093.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_094.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_094.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_095.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_095.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 20', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 2, 1, 'uploads/products/sample_bg_096.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 20');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_097.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_097.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_098.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_098.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_099.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_099.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_100.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_100.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 21', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 5, 1, 'uploads/products/sample_bg_101.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 21');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_102.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 21'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_102.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_103.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 21'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_103.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_104.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 21'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_104.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_105.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 21'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_105.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 21'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 22', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 3, 1, 'uploads/products/sample_bg_106.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 22');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_107.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 22'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_107.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_108.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 22'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_108.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_109.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 22'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_109.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_110.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 22'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_110.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 22'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 23', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 6, 1, 'uploads/products/sample_bg_111.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 23');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_112.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 23'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_112.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_113.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 23'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_113.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_114.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 23'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_114.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_115.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 23'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_115.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 23'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 24', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 4, 1, 'uploads/products/sample_bg_116.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 24');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_117.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 24'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_117.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_118.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 24'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_118.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_119.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 24'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_119.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_120.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 24'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_120.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 24'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 25', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 2, 1, 'uploads/products/sample_bg_121.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 25');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_122.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 25'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_122.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_123.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 25'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_123.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_124.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 25'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_124.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_125.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 25'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_125.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 25'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 26', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 5, 1, 'uploads/products/sample_bg_126.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 26');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_127.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 26'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_127.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_128.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 26'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_128.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_129.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 26'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_129.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_130.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 26'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_130.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 26'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 27', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 3, 1, 'uploads/products/sample_bg_131.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 27');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_132.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 27'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_132.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_133.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 27'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_133.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_134.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 27'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_134.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_135.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 27'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_135.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 27'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 28', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 6, 1, 'uploads/products/sample_bg_136.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 28');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_137.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 28'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_137.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_138.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 28'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_138.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_139.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 28'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_139.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_140.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 28'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_140.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 28'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 29', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 4, 1, 'uploads/products/sample_bg_141.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 29');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_142.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 29'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_142.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_143.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 29'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_143.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_144.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 29'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_144.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_145.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 29'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_145.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 29'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 30', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 2, 1, 'uploads/products/sample_bg_146.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 30');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_147.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 30'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_147.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_148.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 30'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_148.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_149.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 30'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_149.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_150.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 30'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_150.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 30'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 31', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 5, 1, 'uploads/products/sample_bg_151.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 31');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_152.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 31'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_152.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_153.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 31'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_153.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_154.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 31'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_154.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_155.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 31'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_155.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 31'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 32', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 3, 1, 'uploads/products/sample_bg_156.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 32');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_157.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 32'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_157.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_158.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 32'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_158.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_159.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 32'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_159.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_160.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 32'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_160.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 32'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 33', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 6, 1, 'uploads/products/sample_bg_161.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 33');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_162.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 33'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_162.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_163.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 33'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_163.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_164.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 33'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_164.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_165.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 33'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_165.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 33'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 34', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 4, 1, 'uploads/products/sample_bg_166.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 34');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_167.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 34'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_167.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_168.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 34'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_168.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_169.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 34'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_169.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_170.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 34'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_170.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 34'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 35', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 2, 1, 'uploads/products/sample_bg_171.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 35');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_172.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 35'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_172.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_173.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 35'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_173.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_174.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 35'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_174.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_175.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 35'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_175.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 35'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 36', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 5, 1, 'uploads/products/sample_bg_176.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 36');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_177.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 36'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_177.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_178.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 36'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_178.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_179.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 36'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_179.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_180.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 36'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_180.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 36'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 37', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 3, 1, 'uploads/products/sample_bg_181.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 37');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_182.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 37'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_182.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_183.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 37'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_183.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_184.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 37'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_184.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_185.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 37'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_185.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 37'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 38', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 6, 1, 'uploads/products/sample_bg_186.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 38');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_187.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 38'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_187.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_188.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 38'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_188.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_189.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 38'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_189.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_190.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 38'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_190.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 38'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 39', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 4, 1, 'uploads/products/sample_bg_191.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 39');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_192.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 39'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_192.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_193.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 39'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_193.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_194.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 39'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_194.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_195.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 39'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_195.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 39'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 40', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 2, 1, 'uploads/products/sample_bg_196.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 40');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_197.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 40'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_197.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_198.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 40'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_198.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_199.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 40'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_199.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_200.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 40'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_200.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 40'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 41', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 5, 1, 'uploads/products/sample_bg_201.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 41');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_202.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 41'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_202.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_203.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 41'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_203.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_204.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 41'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_204.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_205.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 41'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_205.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 41'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 42', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 3, 1, 'uploads/products/sample_bg_206.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 42');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_207.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 42'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_207.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_208.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 42'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_208.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_209.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 42'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_209.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_210.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 42'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_210.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 42'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 43', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 6, 1, 'uploads/products/sample_bg_211.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 43');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_212.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 43'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_212.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_213.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 43'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_213.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_214.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 43'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_214.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_215.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 43'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_215.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 43'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 44', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 4, 1, 'uploads/products/sample_bg_216.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 44');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_217.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 44'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_217.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_218.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 44'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_218.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_219.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 44'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_219.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_220.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 44'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_220.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 44'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 45', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 2, 1, 'uploads/products/sample_bg_221.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 45');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_222.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 45'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_222.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_223.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 45'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_223.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_224.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 45'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_224.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_225.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 45'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_225.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 45'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 46', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 5, 1, 'uploads/products/sample_bg_226.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 46');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_227.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 46'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_227.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_228.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 46'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_228.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_229.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 46'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_229.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_230.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 46'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_230.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 46'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 47', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 3, 1, 'uploads/products/sample_bg_231.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 47');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_232.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 47'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_232.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_233.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 47'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_233.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_234.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 47'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_234.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_235.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 47'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_235.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 47'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 48', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 6, 1, 'uploads/products/sample_bg_236.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 48');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_237.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 48'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_237.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_238.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 48'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_238.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_239.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 48'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_239.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_240.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 48'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_240.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 48'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 49', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 4, 1, 'uploads/products/sample_bg_241.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 49');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_242.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 49'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_242.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_243.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 49'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_243.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_244.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 49'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_244.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_245.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 49'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_245.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 49'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 50', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 2, 1, 'uploads/products/sample_bg_246.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 50');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_247.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 50'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_247.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_248.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 50'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_248.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_249.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 50'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_249.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_250.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 50'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_250.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 50'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 51', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 5, 1, 'uploads/products/sample_bg_251.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 51');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_252.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 51'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_252.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_253.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 51'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_253.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_254.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 51'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_254.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_255.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 51'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_255.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 51'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 52', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 3, 1, 'uploads/products/sample_bg_256.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 52');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_257.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 52'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_257.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_258.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 52'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_258.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_259.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 52'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_259.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_260.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 52'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_260.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 52'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 53', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 6, 1, 'uploads/products/sample_bg_261.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 53');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_262.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 53'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_262.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_263.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 53'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_263.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_264.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 53'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_264.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_265.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 53'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_265.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 53'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 54', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 4, 1, 'uploads/products/sample_bg_266.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 54');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_267.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 54'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_267.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_268.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 54'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_268.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_269.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 54'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_269.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_270.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 54'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_270.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 54'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 55', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 2, 1, 'uploads/products/sample_bg_271.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 55');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_272.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 55'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_272.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_273.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 55'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_273.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_274.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 55'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_274.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_275.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 55'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_275.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 55'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 56', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 5, 1, 'uploads/products/sample_bg_276.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 56');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_277.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 56'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_277.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_278.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 56'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_278.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_279.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 56'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_279.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_280.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 56'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_280.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 56'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 57', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 3, 1, 'uploads/products/sample_bg_281.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 57');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_282.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 57'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_282.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_283.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 57'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_283.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_284.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 57'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_284.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_285.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 57'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_285.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 57'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 58', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 6, 1, 'uploads/products/sample_bg_286.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 58');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_287.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 58'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_287.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_288.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 58'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_288.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_289.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 58'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_289.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_290.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 58'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_290.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 58'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 59', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 4, 1, 'uploads/products/sample_bg_291.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 59');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_292.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 59'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_292.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_293.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 59'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_293.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_294.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 59'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_294.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_295.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 59'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_295.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 59'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 60', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 2, 1, 'uploads/products/sample_bg_296.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 60');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_297.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 60'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_297.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_298.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 60'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_298.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_299.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 60'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_299.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_300.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 60'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_300.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 60'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 61', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 5, 1, 'uploads/products/sample_bg_301.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 61');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_302.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 61'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_302.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_303.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 61'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_303.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_304.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 61'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_304.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_305.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 61'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_305.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 61'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 62', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 3, 1, 'uploads/products/sample_bg_306.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 62');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_307.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 62'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_307.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_308.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 62'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_308.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_309.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 62'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_309.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_310.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 62'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_310.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 62'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 63', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 6, 1, 'uploads/products/sample_bg_311.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 63');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_312.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 63'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_312.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_313.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 63'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_313.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_314.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 63'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_314.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_315.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 63'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_315.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 63'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 64', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 4, 1, 'uploads/products/sample_bg_316.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 64');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_317.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 64'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_317.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_318.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 64'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_318.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_319.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 64'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_319.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_320.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 64'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_320.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 64'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 65', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 2, 1, 'uploads/products/sample_bg_321.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 65');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_322.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 65'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_322.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_323.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 65'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_323.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_324.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 65'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_324.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_325.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 65'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_325.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 65'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 66', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 5, 1, 'uploads/products/sample_bg_326.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 66');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_327.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 66'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_327.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_328.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 66'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_328.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_329.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 66'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_329.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_330.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 66'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_330.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 66'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 67', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 39000.00, 62200.00, 20, 3, 1, 'uploads/products/sample_bg_331.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 67');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_332.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 67'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_332.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_333.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 67'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_333.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_334.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 67'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_334.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_335.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 67'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_335.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 67'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 68', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 40500.00, 64300.00, 20, 6, 1, 'uploads/products/sample_bg_336.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 68');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_337.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 68'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_337.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_338.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 68'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_338.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_339.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 68'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_339.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_340.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 68'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_340.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 68'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 69', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 36000.00, 58000.00, 20, 4, 1, 'uploads/products/sample_bg_341.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 69');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_342.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 69'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_342.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_343.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 69'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_343.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_344.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 69'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_344.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_345.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 69'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_345.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 69'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Royal Ballgown Bridal Dress — Edition 70', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 37500.00, 60100.00, 20, 2, 1, 'uploads/products/sample_bg_346.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 70');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_347.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 70'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_347.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_348.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 70'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_348.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_349.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 70'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_349.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_350.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 70'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_350.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Royal Ballgown Bridal Dress — Edition 70'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 01', 'Bridal Gowns & Walima', 'S', 'Pearl Champagne', 30000.00, 49000.00, 20, 5, 1, 'uploads/products/sample_bg_351.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 01');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_352.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_352.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_353.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_353.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_354.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_354.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_355.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_355.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 02', 'Bridal Gowns & Walima', 'M', 'Pearl Champagne', 31500.00, 51100.00, 20, 3, 1, 'uploads/products/sample_bg_356.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 02');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_357.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_357.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_358.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_358.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_359.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_359.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_360.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_360.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 03', 'Bridal Gowns & Walima', 'L', 'Pearl Champagne', 33000.00, 53200.00, 20, 6, 1, 'uploads/products/sample_bg_361.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 03');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_362.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_362.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_363.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_363.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_364.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_364.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_365.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_365.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 04', 'Bridal Gowns & Walima', 'Custom Fit', 'Pearl Champagne', 34500.00, 55300.00, 20, 4, 1, 'uploads/products/sample_bg_366.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 04');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_367.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_367.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_368.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_368.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_369.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_369.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_370.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_370.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 05', 'Bridal Gowns & Walima', 'S', 'Pearl Champagne', 30000.00, 49000.00, 20, 2, 1, 'uploads/products/sample_bg_371.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 05');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_372.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_372.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_373.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_373.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_374.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_374.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_375.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_375.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 06', 'Bridal Gowns & Walima', 'M', 'Pearl Champagne', 31500.00, 51100.00, 20, 5, 1, 'uploads/products/sample_bg_376.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 06');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_377.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_377.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_378.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_378.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_379.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_379.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_380.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_380.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 07', 'Bridal Gowns & Walima', 'L', 'Pearl Champagne', 33000.00, 53200.00, 20, 3, 1, 'uploads/products/sample_bg_381.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 07');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_382.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_382.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_383.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_383.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_384.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_384.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_385.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_385.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 08', 'Bridal Gowns & Walima', 'Custom Fit', 'Pearl Champagne', 34500.00, 55300.00, 20, 6, 1, 'uploads/products/sample_bg_386.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 08');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_387.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_387.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_388.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_388.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_389.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_389.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_390.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_390.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 09', 'Bridal Gowns & Walima', 'S', 'Pearl Champagne', 30000.00, 49000.00, 20, 4, 1, 'uploads/products/sample_bg_391.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 09');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_392.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_392.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_393.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_393.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_394.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_394.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_395.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_395.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 10', 'Bridal Gowns & Walima', 'M', 'Pearl Champagne', 31500.00, 51100.00, 20, 2, 1, 'uploads/products/sample_bg_396.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 10');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_397.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_397.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_398.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_398.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_399.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_399.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_400.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_400.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 11', 'Bridal Gowns & Walima', 'L', 'Pearl Champagne', 33000.00, 53200.00, 20, 5, 1, 'uploads/products/sample_bg_401.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 11');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_402.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_402.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_403.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_403.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_404.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_404.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_405.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_405.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 12', 'Bridal Gowns & Walima', 'Custom Fit', 'Pearl Champagne', 34500.00, 55300.00, 20, 3, 1, 'uploads/products/sample_bg_406.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 12');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_407.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_407.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_408.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_408.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_409.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_409.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_410.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_410.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 13', 'Bridal Gowns & Walima', 'S', 'Pearl Champagne', 30000.00, 49000.00, 20, 6, 1, 'uploads/products/sample_bg_411.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 13');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_412.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_412.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_413.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_413.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_414.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_414.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_415.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_415.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 14', 'Bridal Gowns & Walima', 'M', 'Pearl Champagne', 31500.00, 51100.00, 20, 4, 1, 'uploads/products/sample_bg_416.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 14');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_417.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_417.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_418.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_418.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_419.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_419.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_420.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_420.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 15', 'Bridal Gowns & Walima', 'L', 'Pearl Champagne', 33000.00, 53200.00, 20, 2, 1, 'uploads/products/sample_bg_421.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 15');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_422.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_422.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_423.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_423.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_424.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_424.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_425.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_425.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 16', 'Bridal Gowns & Walima', 'Custom Fit', 'Pearl Champagne', 34500.00, 55300.00, 20, 5, 1, 'uploads/products/sample_bg_426.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 16');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_427.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_427.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_428.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_428.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_429.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_429.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_430.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_430.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 17', 'Bridal Gowns & Walima', 'S', 'Pearl Champagne', 30000.00, 49000.00, 20, 3, 1, 'uploads/products/sample_bg_431.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 17');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_432.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_432.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_433.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_433.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_434.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_434.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_435.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_435.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 18', 'Bridal Gowns & Walima', 'M', 'Pearl Champagne', 31500.00, 51100.00, 20, 6, 1, 'uploads/products/sample_bg_436.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 18');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_437.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_437.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_438.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_438.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_439.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_439.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_440.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_440.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 19', 'Bridal Gowns & Walima', 'L', 'Pearl Champagne', 33000.00, 53200.00, 20, 4, 1, 'uploads/products/sample_bg_441.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 19');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_442.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_442.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_443.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_443.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_444.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_444.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_445.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_445.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 20', 'Bridal Gowns & Walima', 'Custom Fit', 'Pearl Champagne', 34500.00, 55300.00, 20, 2, 1, 'uploads/products/sample_bg_446.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 20');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_447.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_447.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_448.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_448.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_449.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_449.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_450.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_450.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Lace Walima Gown — Edition 21', 'Bridal Gowns & Walima', 'S', 'Pearl Champagne', 30000.00, 49000.00, 20, 5, 1, 'uploads/products/sample_bg_451.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Lace Walima Gown — Edition 21');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_452.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 21'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_452.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_453.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 21'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_453.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_454.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 21'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_454.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_455.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 21'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_455.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Lace Walima Gown — Edition 21'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 01', 'Bridal Gowns & Walima', 'S', 'Pearl Champagne', 27000.00, 45000.00, 15, 5, 1, 'uploads/products/sample_bg_456.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 01');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_457.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_457.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_458.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_458.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_459.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_459.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_460.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_460.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 02', 'Bridal Gowns & Walima', 'M', 'Pearl Champagne', 28500.00, 47100.00, 15, 3, 1, 'uploads/products/sample_bg_461.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 02');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_462.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_462.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_463.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_463.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_464.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_464.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_465.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_465.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 03', 'Bridal Gowns & Walima', 'L', 'Pearl Champagne', 30000.00, 49200.00, 15, 6, 1, 'uploads/products/sample_bg_466.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 03');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_467.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_467.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_468.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_468.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_469.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_469.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_470.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_470.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 04', 'Bridal Gowns & Walima', 'Custom Fit', 'Pearl Champagne', 31500.00, 51300.00, 15, 4, 1, 'uploads/products/sample_bg_471.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 04');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_472.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_472.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_473.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_473.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_474.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_474.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_475.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_475.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 05', 'Bridal Gowns & Walima', 'S', 'Pearl Champagne', 27000.00, 45000.00, 15, 2, 1, 'uploads/products/sample_bg_476.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 05');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_477.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_477.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_478.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_478.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_479.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_479.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_480.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_480.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 06', 'Bridal Gowns & Walima', 'M', 'Pearl Champagne', 28500.00, 47100.00, 15, 5, 1, 'uploads/products/sample_bg_481.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 06');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_482.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_482.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_483.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_483.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_484.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_484.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_485.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_485.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 07', 'Bridal Gowns & Walima', 'L', 'Pearl Champagne', 30000.00, 49200.00, 15, 3, 1, 'uploads/products/sample_bg_486.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 07');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_487.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_487.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_488.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_488.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_489.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_489.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_490.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_490.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 08', 'Bridal Gowns & Walima', 'Custom Fit', 'Pearl Champagne', 31500.00, 51300.00, 15, 6, 1, 'uploads/products/sample_bg_491.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 08');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_492.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_492.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_493.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_493.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_494.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_494.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_495.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_495.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 09', 'Bridal Gowns & Walima', 'S', 'Pearl Champagne', 27000.00, 45000.00, 15, 4, 1, 'uploads/products/sample_bg_496.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 09');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_497.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_497.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_498.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_498.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_499.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_499.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_500.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_500.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 10', 'Bridal Gowns & Walima', 'M', 'Pearl Champagne', 28500.00, 47100.00, 15, 2, 1, 'uploads/products/sample_bg_501.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 10');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_502.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_502.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_503.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_503.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_504.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_504.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_505.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_505.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 11', 'Bridal Gowns & Walima', 'L', 'Pearl Champagne', 30000.00, 49200.00, 15, 5, 1, 'uploads/products/sample_bg_506.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 11');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_507.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_507.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_508.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_508.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_509.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_509.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_510.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_510.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 12', 'Bridal Gowns & Walima', 'Custom Fit', 'Pearl Champagne', 31500.00, 51300.00, 15, 3, 1, 'uploads/products/sample_bg_511.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 12');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_512.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_512.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_513.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_513.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_514.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_514.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_515.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_515.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 13', 'Bridal Gowns & Walima', 'S', 'Pearl Champagne', 27000.00, 45000.00, 15, 6, 1, 'uploads/products/sample_bg_516.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 13');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_517.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_517.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_518.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_518.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_519.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_519.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_520.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_520.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 14', 'Bridal Gowns & Walima', 'M', 'Pearl Champagne', 28500.00, 47100.00, 15, 4, 1, 'uploads/products/sample_bg_521.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 14');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_522.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_522.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_523.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_523.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_524.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_524.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_525.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_525.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 15', 'Bridal Gowns & Walima', 'L', 'Pearl Champagne', 30000.00, 49200.00, 15, 2, 1, 'uploads/products/sample_bg_526.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 15');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_527.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_527.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_528.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_528.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_529.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_529.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_530.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_530.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 16', 'Bridal Gowns & Walima', 'Custom Fit', 'Pearl Champagne', 31500.00, 51300.00, 15, 5, 1, 'uploads/products/sample_bg_531.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 16');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_532.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_532.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_533.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_533.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_534.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_534.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_535.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_535.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 17', 'Bridal Gowns & Walima', 'S', 'Pearl Champagne', 27000.00, 45000.00, 15, 3, 1, 'uploads/products/sample_bg_536.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 17');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_537.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_537.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_538.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_538.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_539.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_539.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_540.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_540.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 18', 'Bridal Gowns & Walima', 'M', 'Pearl Champagne', 28500.00, 47100.00, 15, 6, 1, 'uploads/products/sample_bg_541.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 18');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_542.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_542.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_543.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_543.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_544.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_544.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_545.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_545.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 19', 'Bridal Gowns & Walima', 'L', 'Pearl Champagne', 30000.00, 49200.00, 15, 4, 1, 'uploads/products/sample_bg_546.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 19');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_547.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_547.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_548.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_548.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_549.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_549.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_550.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_550.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Couture Mermaid Gown — Edition 20', 'Bridal Gowns & Walima', 'Custom Fit', 'Pearl Champagne', 31500.00, 51300.00, 15, 2, 1, 'uploads/products/sample_bg_551.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 20');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_552.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_552.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_553.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_553.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_554.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_554.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_555.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_555.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_556.webp', 5 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_556.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_557.webp', 6 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_557.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Couture Mermaid Gown — Edition 20'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 01', 'Bridal Gowns & Walima', 'S', 'Pearl Champagne', 38000.00, 62000.00, 20, 5, 1, 'uploads/products/sample_bg_558.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 01');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_559.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_559.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_560.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_560.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_561.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_561.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_562.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_562.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 02', 'Bridal Gowns & Walima', 'M', 'Pearl Champagne', 39500.00, 64100.00, 20, 3, 1, 'uploads/products/sample_bg_563.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 02');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_564.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_564.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_565.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_565.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_566.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_566.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_567.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_567.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 03', 'Bridal Gowns & Walima', 'L', 'Pearl Champagne', 41000.00, 66200.00, 20, 6, 1, 'uploads/products/sample_bg_568.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 03');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_569.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_569.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_570.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_570.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_571.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_571.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_572.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_572.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 04', 'Bridal Gowns & Walima', 'Custom Fit', 'Pearl Champagne', 42500.00, 68300.00, 20, 4, 1, 'uploads/products/sample_bg_573.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 04');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_574.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_574.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_575.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_575.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_576.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_576.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_577.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_577.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 05', 'Bridal Gowns & Walima', 'S', 'Pearl Champagne', 38000.00, 62000.00, 20, 2, 1, 'uploads/products/sample_bg_578.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 05');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_579.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_579.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_580.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_580.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_581.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_581.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_582.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_582.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 06', 'Bridal Gowns & Walima', 'M', 'Pearl Champagne', 39500.00, 64100.00, 20, 5, 1, 'uploads/products/sample_bg_583.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 06');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_584.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_584.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_585.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_585.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_586.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_586.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_587.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_587.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 07', 'Bridal Gowns & Walima', 'L', 'Pearl Champagne', 41000.00, 66200.00, 20, 3, 1, 'uploads/products/sample_bg_588.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 07');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_589.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_589.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_590.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_590.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_591.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_591.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_592.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_592.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 08', 'Bridal Gowns & Walima', 'Custom Fit', 'Pearl Champagne', 42500.00, 68300.00, 20, 6, 1, 'uploads/products/sample_bg_593.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 08');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_594.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_594.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_595.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_595.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_596.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_596.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_597.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_597.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 09', 'Bridal Gowns & Walima', 'S', 'Pearl Champagne', 38000.00, 62000.00, 20, 4, 1, 'uploads/products/sample_bg_598.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 09');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_599.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_599.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_600.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_600.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_601.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_601.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_602.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_602.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 10', 'Bridal Gowns & Walima', 'M', 'Pearl Champagne', 39500.00, 64100.00, 20, 2, 1, 'uploads/products/sample_bg_603.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 10');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_604.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_604.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_605.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_605.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_606.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_606.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_607.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_607.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 11', 'Bridal Gowns & Walima', 'L', 'Pearl Champagne', 41000.00, 66200.00, 20, 5, 1, 'uploads/products/sample_bg_608.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 11');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_609.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_609.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_610.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_610.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_611.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_611.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_612.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_612.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 12', 'Bridal Gowns & Walima', 'Custom Fit', 'Pearl Champagne', 42500.00, 68300.00, 20, 3, 1, 'uploads/products/sample_bg_613.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 12');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_614.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_614.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_615.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_615.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_616.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_616.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_617.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_617.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 13', 'Bridal Gowns & Walima', 'S', 'Pearl Champagne', 38000.00, 62000.00, 20, 6, 1, 'uploads/products/sample_bg_618.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 13');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_619.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_619.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_620.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_620.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_621.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_621.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_622.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_622.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 14', 'Bridal Gowns & Walima', 'M', 'Pearl Champagne', 39500.00, 64100.00, 20, 4, 1, 'uploads/products/sample_bg_623.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 14');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_624.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_624.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_625.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_625.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_626.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_626.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_627.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_627.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 15', 'Bridal Gowns & Walima', 'L', 'Pearl Champagne', 41000.00, 66200.00, 20, 2, 1, 'uploads/products/sample_bg_628.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 15');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_629.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_629.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_630.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_630.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_631.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_631.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_632.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_632.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 15'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 16', 'Bridal Gowns & Walima', 'Custom Fit', 'Pearl Champagne', 42500.00, 68300.00, 20, 5, 1, 'uploads/products/sample_bg_633.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 16');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_634.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_634.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_635.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_635.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_636.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_636.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_637.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_637.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 16'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 17', 'Bridal Gowns & Walima', 'S', 'Pearl Champagne', 38000.00, 62000.00, 20, 3, 1, 'uploads/products/sample_bg_638.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 17');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_639.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_639.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_640.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_640.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_641.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_641.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_642.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_642.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 17'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 18', 'Bridal Gowns & Walima', 'M', 'Pearl Champagne', 39500.00, 64100.00, 20, 6, 1, 'uploads/products/sample_bg_643.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 18');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_644.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_644.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_645.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_645.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_646.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_646.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_647.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_647.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 18'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pearl Champagne Princess Bridal Ballgown — Edition 19', 'Bridal Gowns & Walima', 'L', 'Pearl Champagne', 41000.00, 66200.00, 20, 4, 1, 'uploads/products/sample_bg_648.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 19');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_649.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_649.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_650.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_650.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_651.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_651.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_652.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_652.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_653.webp', 5 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_653.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_654.webp', 6 FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_654.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pearl Champagne Princess Bridal Ballgown — Edition 19'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Floral Lace A-Line Bridal Gown — Edition 01', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 28000.00, 46000.00, 20, 5, 1, 'uploads/products/sample_bg_655.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 01');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_656.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_656.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_657.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_657.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_658.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_658.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_659.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_659.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Floral Lace A-Line Bridal Gown — Edition 02', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 29500.00, 48100.00, 20, 3, 1, 'uploads/products/sample_bg_660.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 02');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_661.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_661.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_662.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_662.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_663.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_663.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_664.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_664.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Floral Lace A-Line Bridal Gown — Edition 03', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 31000.00, 50200.00, 20, 6, 1, 'uploads/products/sample_bg_665.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 03');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_666.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_666.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_667.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_667.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_668.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_668.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_669.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_669.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Floral Lace A-Line Bridal Gown — Edition 04', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 32500.00, 52300.00, 20, 4, 1, 'uploads/products/sample_bg_670.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 04');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_671.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_671.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_672.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_672.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_673.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_673.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_674.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_674.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Floral Lace A-Line Bridal Gown — Edition 05', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 28000.00, 46000.00, 20, 2, 1, 'uploads/products/sample_bg_675.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 05');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_676.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_676.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_677.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_677.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_678.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_678.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_679.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_679.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 05'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Floral Lace A-Line Bridal Gown — Edition 06', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 29500.00, 48100.00, 20, 5, 1, 'uploads/products/sample_bg_680.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 06');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_681.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_681.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_682.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_682.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_683.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_683.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_684.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_684.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 06'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Floral Lace A-Line Bridal Gown — Edition 07', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 31000.00, 50200.00, 20, 3, 1, 'uploads/products/sample_bg_685.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 07');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_686.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_686.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_687.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_687.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_688.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_688.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_689.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_689.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 07'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Floral Lace A-Line Bridal Gown — Edition 08', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 32500.00, 52300.00, 20, 6, 1, 'uploads/products/sample_bg_690.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 08');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_691.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_691.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_692.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_692.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_693.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_693.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_694.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_694.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 08'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Floral Lace A-Line Bridal Gown — Edition 09', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 28000.00, 46000.00, 20, 4, 1, 'uploads/products/sample_bg_695.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 09');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_696.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_696.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_697.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_697.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_698.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_698.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_699.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_699.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 09'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Floral Lace A-Line Bridal Gown — Edition 10', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 29500.00, 48100.00, 20, 2, 1, 'uploads/products/sample_bg_700.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 10');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_701.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_701.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_702.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_702.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_703.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_703.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_704.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_704.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 10'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Floral Lace A-Line Bridal Gown — Edition 11', 'Bridal Gowns & Walima', 'L', 'Pure Ivory', 31000.00, 50200.00, 20, 5, 1, 'uploads/products/sample_bg_705.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 11');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_706.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_706.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_707.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_707.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_708.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_708.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_709.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_709.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 11'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Floral Lace A-Line Bridal Gown — Edition 12', 'Bridal Gowns & Walima', 'Custom Fit', 'Pure Ivory', 32500.00, 52300.00, 20, 3, 1, 'uploads/products/sample_bg_710.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 12');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_711.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_711.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_712.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_712.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_713.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_713.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_714.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_714.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 12'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Floral Lace A-Line Bridal Gown — Edition 13', 'Bridal Gowns & Walima', 'S', 'Pure Ivory', 28000.00, 46000.00, 20, 6, 1, 'uploads/products/sample_bg_715.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 13');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_716.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_716.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_717.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_717.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_718.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_718.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_719.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_719.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 13'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Floral Lace A-Line Bridal Gown — Edition 14', 'Bridal Gowns & Walima', 'M', 'Pure Ivory', 29500.00, 48100.00, 20, 4, 1, 'uploads/products/sample_bg_720.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 14');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_721.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_721.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_722.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_722.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_723.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_723.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Floral Lace A-Line Bridal Gown — Edition 14'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Golden Champagne Shimmer Walima Ballgown — Edition 01', 'Bridal Gowns & Walima', 'S', 'Golden Champagne', 40000.00, 65000.00, 20, 5, 1, 'uploads/products/sample_bg_724.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 01');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_725.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_725.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_726.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_726.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_727.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_727.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_728.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_728.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Golden Champagne Shimmer Walima Ballgown — Edition 02', 'Bridal Gowns & Walima', 'M', 'Golden Champagne', 41500.00, 67100.00, 20, 3, 1, 'uploads/products/sample_bg_729.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 02');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_730.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_730.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_731.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_731.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_732.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_732.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_733.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_733.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Golden Champagne Shimmer Walima Ballgown — Edition 03', 'Bridal Gowns & Walima', 'L', 'Golden Champagne', 43000.00, 69200.00, 20, 6, 1, 'uploads/products/sample_bg_734.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 03');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_735.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_735.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_736.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_736.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_737.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_737.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_738.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_738.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Golden Champagne Shimmer Walima Ballgown — Edition 04', 'Bridal Gowns & Walima', 'Custom Fit', 'Golden Champagne', 44500.00, 71300.00, 20, 4, 1, 'uploads/products/sample_bg_739.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 04');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_740.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_740.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_741.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_741.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_742.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_742.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_743.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_743.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_744.webp', 5 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_744.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_745.webp', 6 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_745.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Shimmer Walima Ballgown — Edition 04'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Golden Champagne Embroidered Walima Gown — Edition 01', 'Bridal Gowns & Walima', 'S', 'Golden Champagne', 31000.00, 52000.00, 20, 5, 1, 'uploads/products/sample_bg_746.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 01');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_747.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_747.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_748.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_748.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_749.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_749.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_750.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_750.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Golden Champagne Embroidered Walima Gown — Edition 02', 'Bridal Gowns & Walima', 'M', 'Golden Champagne', 32500.00, 54100.00, 20, 3, 1, 'uploads/products/sample_bg_751.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 02');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_752.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_752.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_753.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_753.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_754.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_754.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_755.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_755.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Golden Champagne Embroidered Walima Gown — Edition 03', 'Bridal Gowns & Walima', 'L', 'Golden Champagne', 34000.00, 56200.00, 20, 6, 1, 'uploads/products/sample_bg_756.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 03');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_757.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_757.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_758.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_758.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_759.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_759.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_760.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_760.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_761.webp', 5 FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_761.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Golden Champagne Embroidered Walima Gown — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pastel Silk Designer Bridal Maxi — Edition 01', 'Bridal Gowns & Walima', 'S', 'Pastel Blush', 27000.00, 45000.00, 15, 5, 1, 'uploads/products/sample_bg_762.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 01');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_763.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_763.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_764.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_764.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_765.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_765.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_766.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_766.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pastel Silk Designer Bridal Maxi — Edition 02', 'Bridal Gowns & Walima', 'M', 'Pastel Blush', 28500.00, 47100.00, 15, 3, 1, 'uploads/products/sample_bg_767.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 02');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_768.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_768.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_769.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_769.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_770.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_770.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_771.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_771.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pastel Silk Designer Bridal Maxi — Edition 03', 'Bridal Gowns & Walima', 'L', 'Pastel Blush', 30000.00, 49200.00, 15, 6, 1, 'uploads/products/sample_bg_772.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 03');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_773.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_773.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_774.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_774.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_775.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_775.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_776.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_776.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_777.webp', 5 FROM `products` p
WHERE p.`product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_777.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pastel Silk Designer Bridal Maxi — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Golden Peach Couture Bridal Maxi — Edition 01', 'Bridal Gowns & Walima', 'S', 'Golden Peach', 29000.00, 48000.00, 15, 5, 1, 'uploads/products/sample_bg_778.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Golden Peach Couture Bridal Maxi — Edition 01');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_779.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Golden Peach Couture Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_779.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_780.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Golden Peach Couture Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_780.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_781.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Golden Peach Couture Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_781.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_782.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Golden Peach Couture Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_782.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Golden Peach Couture Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Golden Peach Couture Bridal Maxi — Edition 02', 'Bridal Gowns & Walima', 'M', 'Golden Peach', 30500.00, 50100.00, 15, 3, 1, 'uploads/products/sample_bg_783.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Golden Peach Couture Bridal Maxi — Edition 02');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_784.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Golden Peach Couture Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_784.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_785.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Golden Peach Couture Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_785.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_786.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Golden Peach Couture Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_786.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_787.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Golden Peach Couture Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_787.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Golden Peach Couture Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Golden Peach Couture Bridal Maxi — Edition 03', 'Bridal Gowns & Walima', 'L', 'Golden Peach', 32000.00, 52200.00, 15, 6, 1, 'uploads/products/sample_bg_788.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Golden Peach Couture Bridal Maxi — Edition 03');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_789.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Golden Peach Couture Bridal Maxi — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_789.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_790.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Golden Peach Couture Bridal Maxi — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_790.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_791.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Golden Peach Couture Bridal Maxi — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_791.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_792.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Golden Peach Couture Bridal Maxi — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_792.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Golden Peach Couture Bridal Maxi — Edition 03'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Antique Gold & Beige Bridal Maxi — Edition 01', 'Bridal Gowns & Walima', 'S', 'Antique Gold', 30000.00, 49000.00, 15, 5, 1, 'uploads/products/sample_bg_793.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Antique Gold & Beige Bridal Maxi — Edition 01');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_794.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Antique Gold & Beige Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_794.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_795.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Antique Gold & Beige Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_795.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_796.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Antique Gold & Beige Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_796.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_797.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Antique Gold & Beige Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_797.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Antique Gold & Beige Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Antique Gold & Beige Bridal Maxi — Edition 02', 'Bridal Gowns & Walima', 'M', 'Antique Gold', 31500.00, 51100.00, 15, 3, 1, 'uploads/products/sample_bg_798.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Antique Gold & Beige Bridal Maxi — Edition 02');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_799.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Antique Gold & Beige Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_799.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_800.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Antique Gold & Beige Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_800.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_801.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Antique Gold & Beige Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_801.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_802.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Antique Gold & Beige Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_802.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Antique Gold & Beige Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Embroidered Mermaid Bridal Maxi — Edition 01', 'Bridal Gowns & Walima', 'S', 'Ivory White', 26000.00, 44000.00, 15, 5, 1, 'uploads/products/sample_bg_803.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Embroidered Mermaid Bridal Maxi — Edition 01');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_804.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Embroidered Mermaid Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_804.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_805.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Embroidered Mermaid Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_805.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_806.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Ivory Embroidered Mermaid Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_806.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_807.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Ivory Embroidered Mermaid Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_807.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Embroidered Mermaid Bridal Maxi — Edition 01'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Ivory Embroidered Mermaid Bridal Maxi — Edition 02', 'Bridal Gowns & Walima', 'M', 'Ivory White', 27500.00, 46100.00, 15, 3, 1, 'uploads/products/sample_bg_808.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ivory Embroidered Mermaid Bridal Maxi — Edition 02');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_809.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Ivory Embroidered Mermaid Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_809.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_810.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Ivory Embroidered Mermaid Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_810.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Ivory Embroidered Mermaid Bridal Maxi — Edition 02'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Crimson & Blush Rose Couture Bridal Gown', 'Bridal Gowns & Walima', 'S', 'Rose & Crimson', 44000.00, 72000.00, 20, 5, 1, 'uploads/products/sample_bg_811.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Crimson & Blush Rose Couture Bridal Gown');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_812.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Crimson & Blush Rose Couture Bridal Gown'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_812.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_813.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Crimson & Blush Rose Couture Bridal Gown'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_813.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_814.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Crimson & Blush Rose Couture Bridal Gown'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_814.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_815.webp', 4 FROM `products` p
WHERE p.`product_name` = 'Crimson & Blush Rose Couture Bridal Gown'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_815.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Crimson & Blush Rose Couture Bridal Gown'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pastel Embroidered Designer Walima Gown', 'Bridal Gowns & Walima', 'S', 'Pastel Mist', 29000.00, 48000.00, 15, 5, 1, 'uploads/products/sample_bg_816.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pastel Embroidered Designer Walima Gown');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_817.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Pastel Embroidered Designer Walima Gown'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_817.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_818.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Pastel Embroidered Designer Walima Gown'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_818.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_819.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Pastel Embroidered Designer Walima Gown'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_819.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pastel Embroidered Designer Walima Gown'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Antique Gold Lace Bridal Gown', 'Bridal Gowns & Walima', 'S', 'Antique Gold', 32000.00, 54000.00, 20, 5, 1, 'uploads/products/sample_bg_820.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Antique Gold Lace Bridal Gown');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_821.webp', 1 FROM `products` p
WHERE p.`product_name` = 'Antique Gold Lace Bridal Gown'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_821.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_822.webp', 2 FROM `products` p
WHERE p.`product_name` = 'Antique Gold Lace Bridal Gown'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_822.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_bg_823.webp', 3 FROM `products` p
WHERE p.`product_name` = 'Antique Gold Lace Bridal Gown'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_bg_823.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Antique Gold Lace Bridal Gown'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Pastel Tulle Designer Bridal Ballgown', 'Bridal Gowns & Walima', 'S', 'Pastel Ivory', 35000.00, 57000.00, 20, 5, 1, 'uploads/products/sample_bg_824.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pastel Tulle Designer Bridal Ballgown');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Pastel Tulle Designer Bridal Ballgown'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `is_active`, `image_path`)
SELECT 'Antique Gold Couture Bridal Ballgown', 'Bridal Gowns & Walima', 'S', 'Antique Gold', 42000.00, 68000.00, 20, 5, 1, 'uploads/products/sample_bg_825.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Antique Gold Couture Bridal Ballgown');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'Bridal gown collection stock arrival' FROM `products` p
WHERE p.`product_name` = 'Antique Gold Couture Bridal Ballgown'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);
