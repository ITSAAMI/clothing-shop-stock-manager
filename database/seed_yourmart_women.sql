-- YourMart Pakistan Women Dropshipping Catalog (68 Products + Multi-Image Galleries)
-- Supplier source: https://yourmart.pk/all-products?like=women
-- purchase_price = YourMart wholesale cost (PKR)
-- selling_price + discount_percent = Retail price with dropshipping profit margin
-- Idempotent: safe to re-run without creating duplicate products or gallery rows.

USE `clothing_shop_db`;

-- Ensure women dropshipping categories exist
INSERT IGNORE INTO `product_categories` (`name`) VALUES
    ('Beauty & Fragrances'),
    ('Women''s Handbags'),
    ('Women''s Lingerie & Nightwear'),
    ('Women''s Winter Wear');

-- 1. YourMart #633 (Cost Rs.280.00 | Profit ~Rs.400)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Brown', 'Women''s Winter Wear', 'Free Size', 'Brown', 280.00, 850.00, 20, 19, 'uploads/products/sample_ym_633_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Brown');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_633_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Brown'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_633_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_633_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Brown'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_633_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_633_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Brown'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_633_3.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 19, 'YourMart dropshipping sync (ID #633)'
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Brown'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 2. YourMart #632 (Cost Rs.280.00 | Profit ~Rs.400)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Blue', 'Women''s Winter Wear', 'Free Size', 'Blue', 280.00, 850.00, 20, 6, 'uploads/products/sample_ym_632_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Blue');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_632_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Blue'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_632_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_632_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Blue'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_632_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_632_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Blue'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_632_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_632_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Blue'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_632_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'YourMart dropshipping sync (ID #632)'
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Blue'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 3. YourMart #630 (Cost Rs.280.00 | Profit ~Rs.400)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Maroon', 'Women''s Winter Wear', 'Free Size', 'Maroon', 280.00, 850.00, 20, 30, 'uploads/products/sample_ym_630_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Maroon');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_630_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Maroon'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_630_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_630_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Maroon'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_630_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_630_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Maroon'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_630_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_630_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Maroon'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_630_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 30, 'YourMart dropshipping sync (ID #630)'
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Maroon'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 4. YourMart #628 (Cost Rs.280.00 | Profit ~Rs.400)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Beige', 'Women''s Winter Wear', 'Free Size', 'Beige', 280.00, 850.00, 20, 11, 'uploads/products/sample_ym_628_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Beige');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_628_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Beige'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_628_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_628_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Beige'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_628_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_628_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Beige'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_628_3.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 11, 'YourMart dropshipping sync (ID #628)'
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Beige'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 5. YourMart #627 (Cost Rs.280.00 | Profit ~Rs.400)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Red', 'Women''s Winter Wear', 'Free Size', 'Red', 280.00, 850.00, 20, 9, 'uploads/products/sample_ym_627_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Red');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_627_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Red'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_627_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_627_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Red'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_627_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_627_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Red'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_627_3.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 9, 'YourMart dropshipping sync (ID #627)'
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Red'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 6. YourMart #626 (Cost Rs.280.00 | Profit ~Rs.400)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Black', 'Women''s Winter Wear', 'Free Size', 'Black', 280.00, 850.00, 20, 34, 'uploads/products/sample_ym_626_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Black');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_626_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Black'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_626_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_626_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Black'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_626_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_626_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Black'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_626_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_626_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Black'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_626_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 34, 'YourMart dropshipping sync (ID #626)'
FROM `products` p
WHERE p.`product_name` = 'Women''s Faux Fur Fingerless Knitted Gloves | Warm Winter Hand Wrist Warmers | Soft, Stylish & Comfortable | Black'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 7. YourMart #508 (Cost Rs.1400.00 | Profit ~Rs.725)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Luxury Women''s Shoulder Bag in Beige Faux Leather for Casual, Work, and Formal Use', 'Women''s Handbags', 'One Size', 'Beige', 1400.00, 2500.00, 15, 1, 'uploads/products/sample_ym_508_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Luxury Women''s Shoulder Bag in Beige Faux Leather for Casual, Work, and Formal Use');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_508_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Beige Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_508_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_508_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Beige Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_508_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_508_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Beige Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_508_3.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 1, 'YourMart dropshipping sync (ID #508)'
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Beige Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 8. YourMart #507 (Cost Rs.1400.00 | Profit ~Rs.725)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Luxury Women''s Shoulder Bag in Charcoal Black Faux Leather for Casual, Work, and Formal Use', 'Women''s Handbags', 'One Size', 'Charcoal Black', 1400.00, 2500.00, 15, 3, 'uploads/products/sample_ym_507_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Luxury Women''s Shoulder Bag in Charcoal Black Faux Leather for Casual, Work, and Formal Use');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_507_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Charcoal Black Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_507_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_507_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Charcoal Black Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_507_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_507_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Charcoal Black Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_507_3.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'YourMart dropshipping sync (ID #507)'
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Charcoal Black Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 9. YourMart #506 (Cost Rs.1400.00 | Profit ~Rs.725)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Luxury Women''s Shoulder Bag in Pink Faux Leather for Casual, Work, and Formal Use', 'Women''s Handbags', 'One Size', 'Pink', 1400.00, 2500.00, 15, 2, 'uploads/products/sample_ym_506_0.jpg'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Luxury Women''s Shoulder Bag in Pink Faux Leather for Casual, Work, and Formal Use');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_506_1.jpg', 1
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Pink Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_506_1.jpg');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_506_2.jpg', 2
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Pink Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_506_2.jpg');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_506_3.jpg', 3
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Pink Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_506_3.jpg');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'YourMart dropshipping sync (ID #506)'
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Pink Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 10. YourMart #505 (Cost Rs.1400.00 | Profit ~Rs.725)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Luxury Women''s Shoulder Bag in Maroon Faux Leather for Casual, Work, and Formal Use', 'Women''s Handbags', 'One Size', 'Maroon', 1400.00, 2500.00, 15, 2, 'uploads/products/sample_ym_505_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Luxury Women''s Shoulder Bag in Maroon Faux Leather for Casual, Work, and Formal Use');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_505_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Maroon Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_505_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_505_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Maroon Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_505_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_505_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Maroon Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_505_3.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'YourMart dropshipping sync (ID #505)'
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Maroon Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 11. YourMart #504 (Cost Rs.1400.00 | Profit ~Rs.725)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Luxury Women''s Shoulder Bag in Grey Faux Leather for Casual, Work, and Formal Use', 'Women''s Handbags', 'One Size', 'Grey', 1400.00, 2500.00, 15, 2, 'uploads/products/sample_ym_504_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Luxury Women''s Shoulder Bag in Grey Faux Leather for Casual, Work, and Formal Use');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_504_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Grey Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_504_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_504_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Grey Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_504_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_504_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Grey Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_504_3.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'YourMart dropshipping sync (ID #504)'
FROM `products` p
WHERE p.`product_name` = 'Luxury Women''s Shoulder Bag in Grey Faux Leather for Casual, Work, and Formal Use'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 12. YourMart #1057 (Cost Rs.1150.00 | Profit ~Rs.635)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Rose Stylo Women''s 3-Piece Lace Night Wear Set | Short Robe with Tie Belt | Model 006 Black', 'Women''s Lingerie & Nightwear', 'Free Size', 'Black', 1150.00, 2100.00, 15, 6, 'uploads/products/sample_ym_1057_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Rose Stylo Women''s 3-Piece Lace Night Wear Set | Short Robe with Tie Belt | Model 006 Black');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_1057_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Rose Stylo Women''s 3-Piece Lace Night Wear Set | Short Robe with Tie Belt | Model 006 Black'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_1057_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_1057_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Rose Stylo Women''s 3-Piece Lace Night Wear Set | Short Robe with Tie Belt | Model 006 Black'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_1057_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_1057_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Rose Stylo Women''s 3-Piece Lace Night Wear Set | Short Robe with Tie Belt | Model 006 Black'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_1057_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_1057_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Rose Stylo Women''s 3-Piece Lace Night Wear Set | Short Robe with Tie Belt | Model 006 Black'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_1057_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'YourMart dropshipping sync (ID #1057)'
FROM `products` p
WHERE p.`product_name` = 'Rose Stylo Women''s 3-Piece Lace Night Wear Set | Short Robe with Tie Belt | Model 006 Black'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 13. YourMart #550 (Cost Rs.1500.00 | Profit ~Rs.752)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Backpack for Men & Women | Large Capacity Sports Bag with Multiple Compartments |Travel, Fitness & Outdoor Use', 'Women''s Handbags', 'One Size', 'Assorted', 1500.00, 2650.00, 15, 0, 'uploads/products/sample_ym_550_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Backpack for Men & Women | Large Capacity Sports Bag with Multiple Compartments |Travel, Fitness & Outdoor Use');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_550_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Backpack for Men & Women | Large Capacity Sports Bag with Multiple Compartments |Travel, Fitness & Outdoor Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_550_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_550_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Backpack for Men & Women | Large Capacity Sports Bag with Multiple Compartments |Travel, Fitness & Outdoor Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_550_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_550_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Backpack for Men & Women | Large Capacity Sports Bag with Multiple Compartments |Travel, Fitness & Outdoor Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_550_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_550_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Backpack for Men & Women | Large Capacity Sports Bag with Multiple Compartments |Travel, Fitness & Outdoor Use'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_550_4.webp');

-- 14. YourMart #617 (Cost Rs.1450.00 | Profit ~Rs.760)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Organza 3-Piece Suit for Women | Unstitched Handmade Aari Zari & Beads Work', 'Lawn & Pret', 'Unstitched', 'Festive Multi', 1450.00, 2600.00, 15, 2, 'uploads/products/sample_ym_617_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Organza 3-Piece Suit for Women | Unstitched Handmade Aari Zari & Beads Work');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_617_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Organza 3-Piece Suit for Women | Unstitched Handmade Aari Zari & Beads Work'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_617_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_617_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Organza 3-Piece Suit for Women | Unstitched Handmade Aari Zari & Beads Work'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_617_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_617_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Organza 3-Piece Suit for Women | Unstitched Handmade Aari Zari & Beads Work'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_617_3.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'YourMart dropshipping sync (ID #617)'
FROM `products` p
WHERE p.`product_name` = 'Organza 3-Piece Suit for Women | Unstitched Handmade Aari Zari & Beads Work'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 15. YourMart #440 (Cost Rs.500.00 | Profit ~Rs.460)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Mutual Love Perfume for Women 50ml | Floral Fruity Long-Lasting Eau De Parfum', 'Beauty & Fragrances', 'One Size', 'Assorted', 500.00, 1200.00, 20, 81, 'uploads/products/sample_ym_440_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Mutual Love Perfume for Women 50ml | Floral Fruity Long-Lasting Eau De Parfum');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_440_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Mutual Love Perfume for Women 50ml | Floral Fruity Long-Lasting Eau De Parfum'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_440_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_440_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Mutual Love Perfume for Women 50ml | Floral Fruity Long-Lasting Eau De Parfum'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_440_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_440_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Mutual Love Perfume for Women 50ml | Floral Fruity Long-Lasting Eau De Parfum'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_440_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_440_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Mutual Love Perfume for Women 50ml | Floral Fruity Long-Lasting Eau De Parfum'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_440_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 81, 'YourMart dropshipping sync (ID #440)'
FROM `products` p
WHERE p.`product_name` = 'Mutual Love Perfume for Women 50ml | Floral Fruity Long-Lasting Eau De Parfum'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 16. YourMart #616 (Cost Rs.1250.00 | Profit ~Rs.662)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Katan Silk 3-Piece Suit for Women | Unstitched Plain Shirt & Trouser with Heavy Winter Silk Shawl', 'Lawn & Pret', 'Unstitched', 'Silk Jewel', 1250.00, 2250.00, 15, 2, 'uploads/products/sample_ym_616_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Katan Silk 3-Piece Suit for Women | Unstitched Plain Shirt & Trouser with Heavy Winter Silk Shawl');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_616_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Katan Silk 3-Piece Suit for Women | Unstitched Plain Shirt & Trouser with Heavy Winter Silk Shawl'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_616_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_616_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Katan Silk 3-Piece Suit for Women | Unstitched Plain Shirt & Trouser with Heavy Winter Silk Shawl'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_616_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_616_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Katan Silk 3-Piece Suit for Women | Unstitched Plain Shirt & Trouser with Heavy Winter Silk Shawl'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_616_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_616_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Katan Silk 3-Piece Suit for Women | Unstitched Plain Shirt & Trouser with Heavy Winter Silk Shawl'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_616_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'YourMart dropshipping sync (ID #616)'
FROM `products` p
WHERE p.`product_name` = 'Katan Silk 3-Piece Suit for Women | Unstitched Plain Shirt & Trouser with Heavy Winter Silk Shawl'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 17. YourMart #921 (Cost Rs.490.00 | Profit ~Rs.470)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Waist Trimmer Belt for Men & Women | Adjustable Sweat Belt for Workout & Gym | Tummy Support & Body Shaper | Free Size | Pack of 1', 'Beauty & Fragrances', 'One Size', 'Assorted', 490.00, 1200.00, 20, 84, 'uploads/products/sample_ym_921_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Waist Trimmer Belt for Men & Women | Adjustable Sweat Belt for Workout & Gym | Tummy Support & Body Shaper | Free Size | Pack of 1');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_921_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Waist Trimmer Belt for Men & Women | Adjustable Sweat Belt for Workout & Gym | Tummy Support & Body Shaper | Free Size | Pack of 1'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_921_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_921_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Waist Trimmer Belt for Men & Women | Adjustable Sweat Belt for Workout & Gym | Tummy Support & Body Shaper | Free Size | Pack of 1'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_921_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_921_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Waist Trimmer Belt for Men & Women | Adjustable Sweat Belt for Workout & Gym | Tummy Support & Body Shaper | Free Size | Pack of 1'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_921_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_921_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Waist Trimmer Belt for Men & Women | Adjustable Sweat Belt for Workout & Gym | Tummy Support & Body Shaper | Free Size | Pack of 1'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_921_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 84, 'YourMart dropshipping sync (ID #921)'
FROM `products` p
WHERE p.`product_name` = 'Waist Trimmer Belt for Men & Women | Adjustable Sweat Belt for Workout & Gym | Tummy Support & Body Shaper | Free Size | Pack of 1'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 18. YourMart #622 (Cost Rs.700.00 | Profit ~Rs.460)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Swiss Lawn 1-Piece Shirt for Women | Trending All-Over Print | Unstitched', 'Lawn & Pret', 'Unstitched', 'Printed Multi', 700.00, 1450.00, 20, 5, 'uploads/products/sample_ym_622_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Swiss Lawn 1-Piece Shirt for Women | Trending All-Over Print | Unstitched');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_622_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Swiss Lawn 1-Piece Shirt for Women | Trending All-Over Print | Unstitched'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_622_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_622_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Swiss Lawn 1-Piece Shirt for Women | Trending All-Over Print | Unstitched'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_622_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_622_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Swiss Lawn 1-Piece Shirt for Women | Trending All-Over Print | Unstitched'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_622_3.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'YourMart dropshipping sync (ID #622)'
FROM `products` p
WHERE p.`product_name` = 'Swiss Lawn 1-Piece Shirt for Women | Trending All-Over Print | Unstitched'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 19. YourMart #923 (Cost Rs.1200.00 | Profit ~Rs.628)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT '4-in-1 Electric Lady Shaver for Women — For Face, Legs & Underarms', 'Beauty & Fragrances', 'One Size', 'Assorted', 1200.00, 2150.00, 15, 16, 'uploads/products/sample_ym_923_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = '4-in-1 Electric Lady Shaver for Women — For Face, Legs & Underarms');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_923_1.webp', 1
FROM `products` p
WHERE p.`product_name` = '4-in-1 Electric Lady Shaver for Women — For Face, Legs & Underarms'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_923_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_923_2.webp', 2
FROM `products` p
WHERE p.`product_name` = '4-in-1 Electric Lady Shaver for Women — For Face, Legs & Underarms'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_923_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_923_3.webp', 3
FROM `products` p
WHERE p.`product_name` = '4-in-1 Electric Lady Shaver for Women — For Face, Legs & Underarms'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_923_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_923_4.webp', 4
FROM `products` p
WHERE p.`product_name` = '4-in-1 Electric Lady Shaver for Women — For Face, Legs & Underarms'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_923_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 16, 'YourMart dropshipping sync (ID #923)'
FROM `products` p
WHERE p.`product_name` = '4-in-1 Electric Lady Shaver for Women — For Face, Legs & Underarms'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 20. YourMart #650 (Cost Rs.515.00 | Profit ~Rs.445)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Gray Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift', 'Women''s Handbags', 'One Size', 'Gray', 515.00, 1200.00, 20, 10, 'uploads/products/sample_ym_650_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Gray Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_650_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Gray Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_650_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_650_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Gray Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_650_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_650_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Gray Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_650_3.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 10, 'YourMart dropshipping sync (ID #650)'
FROM `products` p
WHERE p.`product_name` = 'Gray Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 21. YourMart #645 (Cost Rs.515.00 | Profit ~Rs.445)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Pink Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift', 'Women''s Handbags', 'One Size', 'Pink', 515.00, 1200.00, 20, 7, 'uploads/products/sample_ym_645_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pink Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_645_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Pink Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_645_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_645_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Pink Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_645_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_645_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Pink Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_645_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_645_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Pink Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_645_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 7, 'YourMart dropshipping sync (ID #645)'
FROM `products` p
WHERE p.`product_name` = 'Pink Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 22. YourMart #194 (Cost Rs.550.00 | Profit ~Rs.450)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Woolen Knee Warmer Pads for Men & Women | Stylish, Comfortable & Versatile | Random Colors', 'Women''s Winter Wear', 'Free Size', 'Assorted', 550.00, 1250.00, 20, 233, 'uploads/products/sample_ym_194_0.jpg'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Woolen Knee Warmer Pads for Men & Women | Stylish, Comfortable & Versatile | Random Colors');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 233, 'YourMart dropshipping sync (ID #194)'
FROM `products` p
WHERE p.`product_name` = 'Woolen Knee Warmer Pads for Men & Women | Stylish, Comfortable & Versatile | Random Colors'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 23. YourMart #646 (Cost Rs.515.00 | Profit ~Rs.445)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Brown Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift', 'Women''s Handbags', 'One Size', 'Brown', 515.00, 1200.00, 20, 6, 'uploads/products/sample_ym_646_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Brown Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_646_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Brown Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_646_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_646_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Brown Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_646_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_646_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Brown Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_646_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_646_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Brown Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_646_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'YourMart dropshipping sync (ID #646)'
FROM `products` p
WHERE p.`product_name` = 'Brown Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 24. YourMart #644 (Cost Rs.515.00 | Profit ~Rs.445)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'White Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift', 'Women''s Handbags', 'One Size', 'White', 515.00, 1200.00, 20, 11, 'uploads/products/sample_ym_644_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'White Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_644_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'White Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_644_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_644_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'White Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_644_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_644_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'White Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_644_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_644_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'White Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_644_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 11, 'YourMart dropshipping sync (ID #644)'
FROM `products` p
WHERE p.`product_name` = 'White Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 25. YourMart #388 (Cost Rs.515.00 | Profit ~Rs.445)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Black Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift', 'Women''s Handbags', 'One Size', 'Black', 515.00, 1200.00, 20, 4, 'uploads/products/sample_ym_388_0.jpg'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Black Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_388_1.jpg', 1
FROM `products` p
WHERE p.`product_name` = 'Black Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_388_1.jpg');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_388_2.jpg', 2
FROM `products` p
WHERE p.`product_name` = 'Black Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_388_2.jpg');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_388_3.jpg', 3
FROM `products` p
WHERE p.`product_name` = 'Black Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_388_3.jpg');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_388_4.jpg', 4
FROM `products` p
WHERE p.`product_name` = 'Black Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_388_4.jpg');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'YourMart dropshipping sync (ID #388)'
FROM `products` p
WHERE p.`product_name` = 'Black Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 26. YourMart #337 (Cost Rs.290.00 | Profit ~Rs.390)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Ecrin Hair Removal Spray for Men & Women | Fast, Gentle Hair Remover 100ml', 'Beauty & Fragrances', 'One Size', 'Assorted', 290.00, 850.00, 20, 119, 'uploads/products/sample_ym_337_0.jpg'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Ecrin Hair Removal Spray for Men & Women | Fast, Gentle Hair Remover 100ml');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_337_1.jpg', 1
FROM `products` p
WHERE p.`product_name` = 'Ecrin Hair Removal Spray for Men & Women | Fast, Gentle Hair Remover 100ml'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_337_1.jpg');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_337_2.jpg', 2
FROM `products` p
WHERE p.`product_name` = 'Ecrin Hair Removal Spray for Men & Women | Fast, Gentle Hair Remover 100ml'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_337_2.jpg');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_337_3.jpg', 3
FROM `products` p
WHERE p.`product_name` = 'Ecrin Hair Removal Spray for Men & Women | Fast, Gentle Hair Remover 100ml'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_337_3.jpg');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_337_4.jpg', 4
FROM `products` p
WHERE p.`product_name` = 'Ecrin Hair Removal Spray for Men & Women | Fast, Gentle Hair Remover 100ml'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_337_4.jpg');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 119, 'YourMart dropshipping sync (ID #337)'
FROM `products` p
WHERE p.`product_name` = 'Ecrin Hair Removal Spray for Men & Women | Fast, Gentle Hair Remover 100ml'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 27. YourMart #649 (Cost Rs.515.00 | Profit ~Rs.445)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Maroon Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift', 'Women''s Handbags', 'One Size', 'Maroon', 515.00, 1200.00, 20, 9, 'uploads/products/sample_ym_649_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Maroon Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_649_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Maroon Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_649_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_649_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Maroon Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_649_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_649_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Maroon Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_649_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_649_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Maroon Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_649_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 9, 'YourMart dropshipping sync (ID #649)'
FROM `products` p
WHERE p.`product_name` = 'Maroon Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 28. YourMart #109 (Cost Rs.290.00 | Profit ~Rs.390)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Wocs Hair Removal Spray for Girls & Women | Fast-Acting Normal Skin Formula', 'Beauty & Fragrances', 'One Size', 'Assorted', 290.00, 850.00, 20, 0, 'uploads/products/sample_ym_109_0.jpg'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Wocs Hair Removal Spray for Girls & Women | Fast-Acting Normal Skin Formula');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_109_1.jpg', 1
FROM `products` p
WHERE p.`product_name` = 'Wocs Hair Removal Spray for Girls & Women | Fast-Acting Normal Skin Formula'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_109_1.jpg');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_109_2.jpg', 2
FROM `products` p
WHERE p.`product_name` = 'Wocs Hair Removal Spray for Girls & Women | Fast-Acting Normal Skin Formula'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_109_2.jpg');

-- 29. YourMart #647 (Cost Rs.515.00 | Profit ~Rs.445)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Aura Cream Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift', 'Women''s Handbags', 'One Size', 'Aura Cream', 515.00, 1200.00, 20, 7, 'uploads/products/sample_ym_647_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Aura Cream Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_647_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Aura Cream Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_647_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_647_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Aura Cream Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_647_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_647_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Aura Cream Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_647_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_647_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Aura Cream Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_647_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 7, 'YourMart dropshipping sync (ID #647)'
FROM `products` p
WHERE p.`product_name` = 'Aura Cream Leather Handbag for Girls & Women | Stylish Shoulder & Crossbody Bag | Daily Use & Gift'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 30. YourMart #419 (Cost Rs.700.00 | Profit ~Rs.460)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Crescent Leather Luxury Shoulder Bag for Women | Skin Color', 'Women''s Handbags', 'One Size', 'Skin Color', 700.00, 1450.00, 20, 0, 'uploads/products/sample_ym_419_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Skin Color');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_419_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Skin Color'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_419_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_419_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Skin Color'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_419_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_419_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Skin Color'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_419_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_419_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Skin Color'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_419_4.webp');

-- 31. YourMart #418 (Cost Rs.700.00 | Profit ~Rs.460)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Crescent Leather Luxury Shoulder Bag for Women | Black', 'Women''s Handbags', 'One Size', 'Black', 700.00, 1450.00, 20, 1, 'uploads/products/sample_ym_418_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Black');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_418_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Black'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_418_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_418_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Black'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_418_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_418_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Black'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_418_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_418_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Black'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_418_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 1, 'YourMart dropshipping sync (ID #418)'
FROM `products` p
WHERE p.`product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Black'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 32. YourMart #417 (Cost Rs.700.00 | Profit ~Rs.460)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Crescent Leather Luxury Shoulder Bag for Women | Deep Green', 'Women''s Handbags', 'One Size', 'Deep Green', 700.00, 1450.00, 20, 2, 'uploads/products/sample_ym_417_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Deep Green');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_417_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Deep Green'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_417_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_417_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Deep Green'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_417_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_417_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Deep Green'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_417_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_417_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Deep Green'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_417_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'YourMart dropshipping sync (ID #417)'
FROM `products` p
WHERE p.`product_name` = 'Crescent Leather Luxury Shoulder Bag for Women | Deep Green'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 33. YourMart #976 (Cost Rs.1050.00 | Profit ~Rs.608)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT '2-in-1 Double head Electric Shaver & Trimmer for Women | USB Rechargeable Double-Head Hair Remover for Face, Eyebrows, Bikini & Body', 'Beauty & Fragrances', 'One Size', 'Assorted', 1050.00, 1950.00, 15, 31, 'uploads/products/sample_ym_976_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = '2-in-1 Double head Electric Shaver & Trimmer for Women | USB Rechargeable Double-Head Hair Remover for Face, Eyebrows, Bikini & Body');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_976_1.webp', 1
FROM `products` p
WHERE p.`product_name` = '2-in-1 Double head Electric Shaver & Trimmer for Women | USB Rechargeable Double-Head Hair Remover for Face, Eyebrows, Bikini & Body'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_976_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_976_2.webp', 2
FROM `products` p
WHERE p.`product_name` = '2-in-1 Double head Electric Shaver & Trimmer for Women | USB Rechargeable Double-Head Hair Remover for Face, Eyebrows, Bikini & Body'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_976_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_976_3.webp', 3
FROM `products` p
WHERE p.`product_name` = '2-in-1 Double head Electric Shaver & Trimmer for Women | USB Rechargeable Double-Head Hair Remover for Face, Eyebrows, Bikini & Body'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_976_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_976_4.webp', 4
FROM `products` p
WHERE p.`product_name` = '2-in-1 Double head Electric Shaver & Trimmer for Women | USB Rechargeable Double-Head Hair Remover for Face, Eyebrows, Bikini & Body'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_976_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 31, 'YourMart dropshipping sync (ID #976)'
FROM `products` p
WHERE p.`product_name` = '2-in-1 Double head Electric Shaver & Trimmer for Women | USB Rechargeable Double-Head Hair Remover for Face, Eyebrows, Bikini & Body'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 34. YourMart #397 (Cost Rs.375.00 | Profit ~Rs.425)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Sydonic Permanent Facial Hair Removal Cream | For Men & Women | Smooth & Painless', 'Beauty & Fragrances', 'One Size', 'Cream', 375.00, 1000.00, 20, 28, 'uploads/products/sample_ym_397_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Sydonic Permanent Facial Hair Removal Cream | For Men & Women | Smooth & Painless');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_397_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Sydonic Permanent Facial Hair Removal Cream | For Men & Women | Smooth & Painless'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_397_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_397_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Sydonic Permanent Facial Hair Removal Cream | For Men & Women | Smooth & Painless'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_397_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_397_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Sydonic Permanent Facial Hair Removal Cream | For Men & Women | Smooth & Painless'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_397_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_397_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Sydonic Permanent Facial Hair Removal Cream | For Men & Women | Smooth & Painless'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_397_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 28, 'YourMart dropshipping sync (ID #397)'
FROM `products` p
WHERE p.`product_name` = 'Sydonic Permanent Facial Hair Removal Cream | For Men & Women | Smooth & Painless'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 35. YourMart #798 (Cost Rs.380.00 | Profit ~Rs.420)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'IKT Hair Wax Stick | Strong Hold Styling Gel Cream for Men Women & Kids | Frizz Control Edge & Fluffy Hair Setter', 'Beauty & Fragrances', 'One Size', 'Cream', 380.00, 1000.00, 20, 136, 'uploads/products/sample_ym_798_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'IKT Hair Wax Stick | Strong Hold Styling Gel Cream for Men Women & Kids | Frizz Control Edge & Fluffy Hair Setter');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_798_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'IKT Hair Wax Stick | Strong Hold Styling Gel Cream for Men Women & Kids | Frizz Control Edge & Fluffy Hair Setter'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_798_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_798_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'IKT Hair Wax Stick | Strong Hold Styling Gel Cream for Men Women & Kids | Frizz Control Edge & Fluffy Hair Setter'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_798_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_798_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'IKT Hair Wax Stick | Strong Hold Styling Gel Cream for Men Women & Kids | Frizz Control Edge & Fluffy Hair Setter'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_798_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_798_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'IKT Hair Wax Stick | Strong Hold Styling Gel Cream for Men Women & Kids | Frizz Control Edge & Fluffy Hair Setter'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_798_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 136, 'YourMart dropshipping sync (ID #798)'
FROM `products` p
WHERE p.`product_name` = 'IKT Hair Wax Stick | Strong Hold Styling Gel Cream for Men Women & Kids | Frizz Control Edge & Fluffy Hair Setter'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 36. YourMart #1051 (Cost Rs.500.00 | Profit ~Rs.460)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'J. Premium Perfume Gift Set - 5 Pcs Eau De Parfum Collection for Men & Women | Luxury Fragrance Set', 'Beauty & Fragrances', 'One Size', 'Assorted', 500.00, 1200.00, 20, 16, 'uploads/products/sample_ym_1051_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'J. Premium Perfume Gift Set - 5 Pcs Eau De Parfum Collection for Men & Women | Luxury Fragrance Set');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_1051_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'J. Premium Perfume Gift Set - 5 Pcs Eau De Parfum Collection for Men & Women | Luxury Fragrance Set'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_1051_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_1051_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'J. Premium Perfume Gift Set - 5 Pcs Eau De Parfum Collection for Men & Women | Luxury Fragrance Set'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_1051_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_1051_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'J. Premium Perfume Gift Set - 5 Pcs Eau De Parfum Collection for Men & Women | Luxury Fragrance Set'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_1051_3.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 16, 'YourMart dropshipping sync (ID #1051)'
FROM `products` p
WHERE p.`product_name` = 'J. Premium Perfume Gift Set - 5 Pcs Eau De Parfum Collection for Men & Women | Luxury Fragrance Set'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 37. YourMart #863 (Cost Rs.230.00 | Profit ~Rs.370)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Roots Hair Treatment Serum | Nourishing Hair Growth Serum for Men & Women | Smooth, Shiny & Frizz-Free Hair | 50ml', 'Beauty & Fragrances', 'One Size', 'Assorted', 230.00, 750.00, 20, 40, 'uploads/products/sample_ym_863_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Roots Hair Treatment Serum | Nourishing Hair Growth Serum for Men & Women | Smooth, Shiny & Frizz-Free Hair | 50ml');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_863_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Roots Hair Treatment Serum | Nourishing Hair Growth Serum for Men & Women | Smooth, Shiny & Frizz-Free Hair | 50ml'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_863_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_863_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Roots Hair Treatment Serum | Nourishing Hair Growth Serum for Men & Women | Smooth, Shiny & Frizz-Free Hair | 50ml'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_863_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_863_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Roots Hair Treatment Serum | Nourishing Hair Growth Serum for Men & Women | Smooth, Shiny & Frizz-Free Hair | 50ml'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_863_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_863_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Roots Hair Treatment Serum | Nourishing Hair Growth Serum for Men & Women | Smooth, Shiny & Frizz-Free Hair | 50ml'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_863_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 40, 'YourMart dropshipping sync (ID #863)'
FROM `products` p
WHERE p.`product_name` = 'Roots Hair Treatment Serum | Nourishing Hair Growth Serum for Men & Women | Smooth, Shiny & Frizz-Free Hair | 50ml'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 38. YourMart #489 (Cost Rs.700.00 | Profit ~Rs.460)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Crescent Luxury Faux Leather Shoulder Bag | Maroon Elegant Handbag for Women', 'Women''s Handbags', 'One Size', 'Maroon', 700.00, 1450.00, 20, 0, 'uploads/products/sample_ym_489_0.jpg'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Crescent Luxury Faux Leather Shoulder Bag | Maroon Elegant Handbag for Women');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_489_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Crescent Luxury Faux Leather Shoulder Bag | Maroon Elegant Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_489_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_489_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Crescent Luxury Faux Leather Shoulder Bag | Maroon Elegant Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_489_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_489_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Crescent Luxury Faux Leather Shoulder Bag | Maroon Elegant Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_489_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_489_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Crescent Luxury Faux Leather Shoulder Bag | Maroon Elegant Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_489_4.webp');

-- 39. YourMart #490 (Cost Rs.700.00 | Profit ~Rs.460)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Crescent Luxury Faux Leather Shoulder Bag | Dark Gray Elegant Handbag for Women', 'Women''s Handbags', 'One Size', 'Dark Gray', 700.00, 1450.00, 20, 4, 'uploads/products/sample_ym_490_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Crescent Luxury Faux Leather Shoulder Bag | Dark Gray Elegant Handbag for Women');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_490_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Crescent Luxury Faux Leather Shoulder Bag | Dark Gray Elegant Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_490_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_490_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Crescent Luxury Faux Leather Shoulder Bag | Dark Gray Elegant Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_490_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_490_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Crescent Luxury Faux Leather Shoulder Bag | Dark Gray Elegant Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_490_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_490_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Crescent Luxury Faux Leather Shoulder Bag | Dark Gray Elegant Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_490_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'YourMart dropshipping sync (ID #490)'
FROM `products` p
WHERE p.`product_name` = 'Crescent Luxury Faux Leather Shoulder Bag | Dark Gray Elegant Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 40. YourMart #562 (Cost Rs.390.00 | Profit ~Rs.490)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Gray', 'Women''s Winter Wear', 'Free Size', 'Gray', 390.00, 1100.00, 20, 5, 'uploads/products/sample_ym_562_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Gray');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_562_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Gray'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_562_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_562_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Gray'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_562_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_562_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Gray'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_562_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_562_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Gray'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_562_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'YourMart dropshipping sync (ID #562)'
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Gray'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 41. YourMart #561 (Cost Rs.390.00 | Profit ~Rs.490)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Brown And Gray', 'Women''s Winter Wear', 'Free Size', 'Brown', 390.00, 1100.00, 20, 12, 'uploads/products/sample_ym_561_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Brown And Gray');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_561_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Brown And Gray'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_561_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_561_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Brown And Gray'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_561_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_561_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Brown And Gray'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_561_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_561_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Brown And Gray'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_561_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 12, 'YourMart dropshipping sync (ID #561)'
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Brown And Gray'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 42. YourMart #560 (Cost Rs.390.00 | Profit ~Rs.490)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Black And Gray', 'Women''s Winter Wear', 'Free Size', 'Black', 390.00, 1100.00, 20, 2, 'uploads/products/sample_ym_560_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Black And Gray');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_560_1.jpg', 1
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Black And Gray'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_560_1.jpg');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_560_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Black And Gray'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_560_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_560_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Black And Gray'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_560_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_560_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Black And Gray'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_560_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'YourMart dropshipping sync (ID #560)'
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Black And Gray'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 43. YourMart #559 (Cost Rs.390.00 | Profit ~Rs.490)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Blue And Gray', 'Women''s Winter Wear', 'Free Size', 'Gray', 390.00, 1100.00, 20, 6, 'uploads/products/sample_ym_559_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Blue And Gray');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_559_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Blue And Gray'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_559_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_559_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Blue And Gray'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_559_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_559_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Blue And Gray'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_559_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_559_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Blue And Gray'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_559_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 6, 'YourMart dropshipping sync (ID #559)'
FROM `products` p
WHERE p.`product_name` = 'Winter Wool Cap with Neck Warmer Set | Thermal Beanie & Scarf Combo for Men and Women | Blue And Gray'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 44. YourMart #641 (Cost Rs.425.00 | Profit ~Rs.455)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Crazy Girl 36H Magic Waterproof Blush | Long-Lasting 3D Glow Makeup for Girls & Women', 'Beauty & Fragrances', 'One Size', 'Assorted', 425.00, 1100.00, 20, 28, 'uploads/products/sample_ym_641_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Crazy Girl 36H Magic Waterproof Blush | Long-Lasting 3D Glow Makeup for Girls & Women');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_641_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Crazy Girl 36H Magic Waterproof Blush | Long-Lasting 3D Glow Makeup for Girls & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_641_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_641_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Crazy Girl 36H Magic Waterproof Blush | Long-Lasting 3D Glow Makeup for Girls & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_641_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_641_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Crazy Girl 36H Magic Waterproof Blush | Long-Lasting 3D Glow Makeup for Girls & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_641_3.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 28, 'YourMart dropshipping sync (ID #641)'
FROM `products` p
WHERE p.`product_name` = 'Crazy Girl 36H Magic Waterproof Blush | Long-Lasting 3D Glow Makeup for Girls & Women'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 45. YourMart #439 (Cost Rs.450.00 | Profit ~Rs.470)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Black Car Unisex Perfume 100ml | Long-Lasting Fresh & Woody Fragrance for Men & Women', 'Beauty & Fragrances', 'One Size', 'Black', 450.00, 1150.00, 20, 34, 'uploads/products/sample_ym_439_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Black Car Unisex Perfume 100ml | Long-Lasting Fresh & Woody Fragrance for Men & Women');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_439_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Black Car Unisex Perfume 100ml | Long-Lasting Fresh & Woody Fragrance for Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_439_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_439_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Black Car Unisex Perfume 100ml | Long-Lasting Fresh & Woody Fragrance for Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_439_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_439_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Black Car Unisex Perfume 100ml | Long-Lasting Fresh & Woody Fragrance for Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_439_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_439_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Black Car Unisex Perfume 100ml | Long-Lasting Fresh & Woody Fragrance for Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_439_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 34, 'YourMart dropshipping sync (ID #439)'
FROM `products` p
WHERE p.`product_name` = 'Black Car Unisex Perfume 100ml | Long-Lasting Fresh & Woody Fragrance for Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 46. YourMart #384 (Cost Rs.1600.00 | Profit ~Rs.822)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Black | Dior Oblique Canvas & Leather Flap Clutch | Luxury Designer Handbag for Women', 'Women''s Handbags', 'One Size', 'Black', 1600.00, 2850.00, 15, 3, 'uploads/products/sample_ym_384_0.jpg'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Black | Dior Oblique Canvas & Leather Flap Clutch | Luxury Designer Handbag for Women');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_384_1.jpg', 1
FROM `products` p
WHERE p.`product_name` = 'Black | Dior Oblique Canvas & Leather Flap Clutch | Luxury Designer Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_384_1.jpg');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_384_2.jpg', 2
FROM `products` p
WHERE p.`product_name` = 'Black | Dior Oblique Canvas & Leather Flap Clutch | Luxury Designer Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_384_2.jpg');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_384_3.jpg', 3
FROM `products` p
WHERE p.`product_name` = 'Black | Dior Oblique Canvas & Leather Flap Clutch | Luxury Designer Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_384_3.jpg');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_384_4.jpg', 4
FROM `products` p
WHERE p.`product_name` = 'Black | Dior Oblique Canvas & Leather Flap Clutch | Luxury Designer Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_384_4.jpg');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'YourMart dropshipping sync (ID #384)'
FROM `products` p
WHERE p.`product_name` = 'Black | Dior Oblique Canvas & Leather Flap Clutch | Luxury Designer Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 47. YourMart #383 (Cost Rs.1600.00 | Profit ~Rs.822)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Beige | Dior Oblique Canvas & Leather Flap Clutch | Luxury Designer Handbag for Women', 'Women''s Handbags', 'One Size', 'Beige', 1600.00, 2850.00, 15, 2, 'uploads/products/sample_ym_383_0.jpg'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Beige | Dior Oblique Canvas & Leather Flap Clutch | Luxury Designer Handbag for Women');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_383_1.jpg', 1
FROM `products` p
WHERE p.`product_name` = 'Beige | Dior Oblique Canvas & Leather Flap Clutch | Luxury Designer Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_383_1.jpg');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_383_2.jpg', 2
FROM `products` p
WHERE p.`product_name` = 'Beige | Dior Oblique Canvas & Leather Flap Clutch | Luxury Designer Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_383_2.jpg');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_383_3.jpg', 3
FROM `products` p
WHERE p.`product_name` = 'Beige | Dior Oblique Canvas & Leather Flap Clutch | Luxury Designer Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_383_3.jpg');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_383_4.jpg', 4
FROM `products` p
WHERE p.`product_name` = 'Beige | Dior Oblique Canvas & Leather Flap Clutch | Luxury Designer Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_383_4.jpg');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 2, 'YourMart dropshipping sync (ID #383)'
FROM `products` p
WHERE p.`product_name` = 'Beige | Dior Oblique Canvas & Leather Flap Clutch | Luxury Designer Handbag for Women'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 48. YourMart #865 (Cost Rs.1850.00 | Profit ~Rs.955)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'J. Premium Fragrance Collection | 20 Pcs Long Lasting | Eau De Perfume Set for Men & Women | Luxury Gift Pack', 'Beauty & Fragrances', 'One Size', 'Assorted', 1850.00, 3300.00, 15, 0, 'uploads/products/sample_ym_865_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'J. Premium Fragrance Collection | 20 Pcs Long Lasting | Eau De Perfume Set for Men & Women | Luxury Gift Pack');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_865_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'J. Premium Fragrance Collection | 20 Pcs Long Lasting | Eau De Perfume Set for Men & Women | Luxury Gift Pack'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_865_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_865_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'J. Premium Fragrance Collection | 20 Pcs Long Lasting | Eau De Perfume Set for Men & Women | Luxury Gift Pack'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_865_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_865_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'J. Premium Fragrance Collection | 20 Pcs Long Lasting | Eau De Perfume Set for Men & Women | Luxury Gift Pack'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_865_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_865_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'J. Premium Fragrance Collection | 20 Pcs Long Lasting | Eau De Perfume Set for Men & Women | Luxury Gift Pack'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_865_4.webp');

-- 49. YourMart #112 (Cost Rs.320.00 | Profit ~Rs.400)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Necklace Organizer & Jewellery Box with Mirror | Portable Jewellery Storage for Women & Girls', 'Accessories', 'One Size', 'Assorted', 320.00, 900.00, 20, 92, 'uploads/products/sample_ym_112_0.jpg'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Necklace Organizer & Jewellery Box with Mirror | Portable Jewellery Storage for Women & Girls');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 92, 'YourMart dropshipping sync (ID #112)'
FROM `products` p
WHERE p.`product_name` = 'Necklace Organizer & Jewellery Box with Mirror | Portable Jewellery Storage for Women & Girls'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 50. YourMart #718 (Cost Rs.250.00 | Profit ~Rs.350)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Unisex Wool Knee Warmers Pair | Warm Elastic Fit, Plain design | Winter Wear for Men & Women | Random Colors', 'Women''s Winter Wear', 'Free Size', 'Assorted', 250.00, 750.00, 20, 86, 'uploads/products/sample_ym_718_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Unisex Wool Knee Warmers Pair | Warm Elastic Fit, Plain design | Winter Wear for Men & Women | Random Colors');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_718_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Unisex Wool Knee Warmers Pair | Warm Elastic Fit, Plain design | Winter Wear for Men & Women | Random Colors'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_718_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_718_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Unisex Wool Knee Warmers Pair | Warm Elastic Fit, Plain design | Winter Wear for Men & Women | Random Colors'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_718_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_718_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Unisex Wool Knee Warmers Pair | Warm Elastic Fit, Plain design | Winter Wear for Men & Women | Random Colors'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_718_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_718_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Unisex Wool Knee Warmers Pair | Warm Elastic Fit, Plain design | Winter Wear for Men & Women | Random Colors'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_718_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 86, 'YourMart dropshipping sync (ID #718)'
FROM `products` p
WHERE p.`product_name` = 'Unisex Wool Knee Warmers Pair | Warm Elastic Fit, Plain design | Winter Wear for Men & Women | Random Colors'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 51. YourMart #889 (Cost Rs.200.00 | Profit ~Rs.360)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Pilgrim Peeling Solution | Weekend Facial Peel for Deep Cleansing & Exfoliation | Radiant & Even-Toned Skin | For Men & Women | 30ml', 'Beauty & Fragrances', 'One Size', 'Assorted', 200.00, 700.00, 20, 17, 'uploads/products/sample_ym_889_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Pilgrim Peeling Solution | Weekend Facial Peel for Deep Cleansing & Exfoliation | Radiant & Even-Toned Skin | For Men & Women | 30ml');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_889_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Pilgrim Peeling Solution | Weekend Facial Peel for Deep Cleansing & Exfoliation | Radiant & Even-Toned Skin | For Men & Women | 30ml'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_889_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_889_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Pilgrim Peeling Solution | Weekend Facial Peel for Deep Cleansing & Exfoliation | Radiant & Even-Toned Skin | For Men & Women | 30ml'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_889_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_889_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Pilgrim Peeling Solution | Weekend Facial Peel for Deep Cleansing & Exfoliation | Radiant & Even-Toned Skin | For Men & Women | 30ml'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_889_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_889_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Pilgrim Peeling Solution | Weekend Facial Peel for Deep Cleansing & Exfoliation | Radiant & Even-Toned Skin | For Men & Women | 30ml'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_889_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 17, 'YourMart dropshipping sync (ID #889)'
FROM `products` p
WHERE p.`product_name` = 'Pilgrim Peeling Solution | Weekend Facial Peel for Deep Cleansing & Exfoliation | Radiant & Even-Toned Skin | For Men & Women | 30ml'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 52. YourMart #961 (Cost Rs.330.00 | Profit ~Rs.390)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Adjustable Open Patella Knee Support Brace — Random Color', 'Activewear', 'Free Size', 'Assorted', 330.00, 900.00, 20, 109, 'uploads/products/sample_ym_961_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Adjustable Open Patella Knee Support Brace — Random Color');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_961_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Adjustable Open Patella Knee Support Brace — Random Color'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_961_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_961_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Adjustable Open Patella Knee Support Brace — Random Color'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_961_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_961_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Adjustable Open Patella Knee Support Brace — Random Color'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_961_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_961_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Adjustable Open Patella Knee Support Brace — Random Color'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_961_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 109, 'YourMart dropshipping sync (ID #961)'
FROM `products` p
WHERE p.`product_name` = 'Adjustable Open Patella Knee Support Brace — Random Color'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 53. YourMart #654 (Cost Rs.1200.00 | Profit ~Rs.628)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT '4 Layer Height Increase Insoles - Adjustable 3 cm to 9 cm | Soft, Comfortable & Shock-Absorbing | Elevator Shoe Inserts for Men & Women', 'Accessories', 'One Size', 'Assorted', 1200.00, 2150.00, 15, 0, 'uploads/products/sample_ym_654_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = '4 Layer Height Increase Insoles - Adjustable 3 cm to 9 cm | Soft, Comfortable & Shock-Absorbing | Elevator Shoe Inserts for Men & Women');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_654_1.webp', 1
FROM `products` p
WHERE p.`product_name` = '4 Layer Height Increase Insoles - Adjustable 3 cm to 9 cm | Soft, Comfortable & Shock-Absorbing | Elevator Shoe Inserts for Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_654_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_654_2.webp', 2
FROM `products` p
WHERE p.`product_name` = '4 Layer Height Increase Insoles - Adjustable 3 cm to 9 cm | Soft, Comfortable & Shock-Absorbing | Elevator Shoe Inserts for Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_654_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_654_3.webp', 3
FROM `products` p
WHERE p.`product_name` = '4 Layer Height Increase Insoles - Adjustable 3 cm to 9 cm | Soft, Comfortable & Shock-Absorbing | Elevator Shoe Inserts for Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_654_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_654_4.webp', 4
FROM `products` p
WHERE p.`product_name` = '4 Layer Height Increase Insoles - Adjustable 3 cm to 9 cm | Soft, Comfortable & Shock-Absorbing | Elevator Shoe Inserts for Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_654_4.webp');

-- 54. YourMart #653 (Cost Rs.1000.00 | Profit ~Rs.615)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT '3 Layer Height Increase Insoles - Adjustable 3 cm to 7 cm | Soft, Comfortable & Shock-Absorbing | Elevator Shoe Inserts for Men & Women', 'Accessories', 'One Size', 'Assorted', 1000.00, 1900.00, 15, 5, 'uploads/products/sample_ym_653_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = '3 Layer Height Increase Insoles - Adjustable 3 cm to 7 cm | Soft, Comfortable & Shock-Absorbing | Elevator Shoe Inserts for Men & Women');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_653_1.webp', 1
FROM `products` p
WHERE p.`product_name` = '3 Layer Height Increase Insoles - Adjustable 3 cm to 7 cm | Soft, Comfortable & Shock-Absorbing | Elevator Shoe Inserts for Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_653_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_653_2.webp', 2
FROM `products` p
WHERE p.`product_name` = '3 Layer Height Increase Insoles - Adjustable 3 cm to 7 cm | Soft, Comfortable & Shock-Absorbing | Elevator Shoe Inserts for Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_653_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_653_3.webp', 3
FROM `products` p
WHERE p.`product_name` = '3 Layer Height Increase Insoles - Adjustable 3 cm to 7 cm | Soft, Comfortable & Shock-Absorbing | Elevator Shoe Inserts for Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_653_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_653_4.webp', 4
FROM `products` p
WHERE p.`product_name` = '3 Layer Height Increase Insoles - Adjustable 3 cm to 7 cm | Soft, Comfortable & Shock-Absorbing | Elevator Shoe Inserts for Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_653_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'YourMart dropshipping sync (ID #653)'
FROM `products` p
WHERE p.`product_name` = '3 Layer Height Increase Insoles - Adjustable 3 cm to 7 cm | Soft, Comfortable & Shock-Absorbing | Elevator Shoe Inserts for Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 55. YourMart #893 (Cost Rs.330.00 | Profit ~Rs.390)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Desi Khazanay Regrowth Hair Oil — For Men & Women', 'Beauty & Fragrances', 'One Size', 'Assorted', 330.00, 900.00, 20, 18, 'uploads/products/sample_ym_893_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Desi Khazanay Regrowth Hair Oil — For Men & Women');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_893_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Desi Khazanay Regrowth Hair Oil — For Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_893_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_893_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Desi Khazanay Regrowth Hair Oil — For Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_893_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_893_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Desi Khazanay Regrowth Hair Oil — For Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_893_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_893_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Desi Khazanay Regrowth Hair Oil — For Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_893_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 18, 'YourMart dropshipping sync (ID #893)'
FROM `products` p
WHERE p.`product_name` = 'Desi Khazanay Regrowth Hair Oil — For Men & Women'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 56. YourMart #892 (Cost Rs.250.00 | Profit ~Rs.350)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'TeaShell Niacinamide Skin Brightening Soap — 100g', 'Beauty & Fragrances', 'One Size', 'Assorted', 250.00, 750.00, 20, 8, 'uploads/products/sample_ym_892_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'TeaShell Niacinamide Skin Brightening Soap — 100g');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_892_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'TeaShell Niacinamide Skin Brightening Soap — 100g'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_892_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_892_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'TeaShell Niacinamide Skin Brightening Soap — 100g'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_892_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_892_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'TeaShell Niacinamide Skin Brightening Soap — 100g'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_892_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_892_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'TeaShell Niacinamide Skin Brightening Soap — 100g'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_892_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 8, 'YourMart dropshipping sync (ID #892)'
FROM `products` p
WHERE p.`product_name` = 'TeaShell Niacinamide Skin Brightening Soap — 100g'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 57. YourMart #994 (Cost Rs.145.00 | Profit ~Rs.375)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Size 32 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps', 'Women''s Lingerie & Nightwear', '32', 'Skin Color', 145.00, 650.00, 20, 4, 'uploads/products/sample_ym_994_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Size 32 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_994_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Size 32 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_994_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_994_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Size 32 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_994_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_994_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Size 32 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_994_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_994_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Size 32 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_994_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'YourMart dropshipping sync (ID #994)'
FROM `products` p
WHERE p.`product_name` = 'Size 32 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 58. YourMart #993 (Cost Rs.145.00 | Profit ~Rs.375)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Size 34 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps', 'Women''s Lingerie & Nightwear', '34', 'Skin Color', 145.00, 650.00, 20, 3, 'uploads/products/sample_ym_993_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Size 34 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_993_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Size 34 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_993_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_993_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Size 34 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_993_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_993_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Size 34 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_993_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_993_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Size 34 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_993_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'YourMart dropshipping sync (ID #993)'
FROM `products` p
WHERE p.`product_name` = 'Size 34 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 59. YourMart #992 (Cost Rs.145.00 | Profit ~Rs.375)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Size 36 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps', 'Women''s Lingerie & Nightwear', '36', 'Skin Color', 145.00, 650.00, 20, 4, 'uploads/products/sample_ym_992_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Size 36 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_992_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Size 36 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_992_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_992_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Size 36 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_992_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_992_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Size 36 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_992_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_992_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Size 36 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_992_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'YourMart dropshipping sync (ID #992)'
FROM `products` p
WHERE p.`product_name` = 'Size 36 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 60. YourMart #991 (Cost Rs.145.00 | Profit ~Rs.375)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Size 38 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps', 'Women''s Lingerie & Nightwear', '38', 'Skin Color', 145.00, 650.00, 20, 5, 'uploads/products/sample_ym_991_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Size 38 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_991_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Size 38 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_991_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_991_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Size 38 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_991_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_991_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Size 38 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_991_3.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_991_4.webp', 4
FROM `products` p
WHERE p.`product_name` = 'Size 38 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_991_4.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 5, 'YourMart dropshipping sync (ID #991)'
FROM `products` p
WHERE p.`product_name` = 'Size 38 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 61. YourMart #990 (Cost Rs.145.00 | Profit ~Rs.375)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Size 40 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps', 'Women''s Lingerie & Nightwear', '40', 'Skin Color', 145.00, 650.00, 20, 4, 'uploads/products/sample_ym_990_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Size 40 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_990_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Size 40 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_990_1.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_990_2.webp', 2
FROM `products` p
WHERE p.`product_name` = 'Size 40 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_990_2.webp');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_990_3.webp', 3
FROM `products` p
WHERE p.`product_name` = 'Size 40 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_990_3.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'YourMart dropshipping sync (ID #990)'
FROM `products` p
WHERE p.`product_name` = 'Size 40 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 62. YourMart #989 (Cost Rs.145.00 | Profit ~Rs.375)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Size 42 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps', 'Women''s Lingerie & Nightwear', '42', 'Skin Color', 145.00, 650.00, 20, 1, 'uploads/products/sample_ym_989_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Size 42 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_989_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Size 42 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_989_1.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 1, 'YourMart dropshipping sync (ID #989)'
FROM `products` p
WHERE p.`product_name` = 'Size 42 Women''s Skin Color Padded Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 63. YourMart #988 (Cost Rs.155.00 | Profit ~Rs.405)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Size 32 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps', 'Women''s Lingerie & Nightwear', '32', 'Beige', 155.00, 700.00, 20, 4, 'uploads/products/sample_ym_988_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Size 32 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_988_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Size 32 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_988_1.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'YourMart dropshipping sync (ID #988)'
FROM `products` p
WHERE p.`product_name` = 'Size 32 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 64. YourMart #987 (Cost Rs.155.00 | Profit ~Rs.405)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Size 34 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps - Clone987', 'Women''s Lingerie & Nightwear', '34', 'Beige', 155.00, 700.00, 20, 3, 'uploads/products/sample_ym_987_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Size 34 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps - Clone987');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_987_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Size 34 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps - Clone987'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_987_1.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'YourMart dropshipping sync (ID #987)'
FROM `products` p
WHERE p.`product_name` = 'Size 34 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps - Clone987'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 65. YourMart #986 (Cost Rs.155.00 | Profit ~Rs.405)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Size 36 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps', 'Women''s Lingerie & Nightwear', '36', 'Beige', 155.00, 700.00, 20, 4, 'uploads/products/sample_ym_986_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Size 36 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_986_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Size 36 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_986_1.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'YourMart dropshipping sync (ID #986)'
FROM `products` p
WHERE p.`product_name` = 'Size 36 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 66. YourMart #985 (Cost Rs.155.00 | Profit ~Rs.405)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Size 38 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps', 'Women''s Lingerie & Nightwear', '38', 'Beige', 155.00, 700.00, 20, 4, 'uploads/products/sample_ym_985_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Size 38 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_985_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Size 38 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_985_1.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'YourMart dropshipping sync (ID #985)'
FROM `products` p
WHERE p.`product_name` = 'Size 38 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 67. YourMart #984 (Cost Rs.155.00 | Profit ~Rs.405)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Size 40 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps', 'Women''s Lingerie & Nightwear', '40', 'Beige', 155.00, 700.00, 20, 4, 'uploads/products/sample_ym_984_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Size 40 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_984_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Size 40 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_984_1.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 4, 'YourMart dropshipping sync (ID #984)'
FROM `products` p
WHERE p.`product_name` = 'Size 40 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- 68. YourMart #983 (Cost Rs.155.00 | Profit ~Rs.405)
INSERT INTO `products` (`product_name`, `category`, `size`, `color`, `purchase_price`, `selling_price`, `discount_percent`, `quantity`, `image_path`)
SELECT 'Size 42 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps', 'Women''s Lingerie & Nightwear', '42', 'Beige', 155.00, 700.00, 20, 3, 'uploads/products/sample_ym_983_0.webp'
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `product_name` = 'Size 42 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps');
INSERT INTO `product_images` (`product_id`, `image_path`, `sort_order`)
SELECT p.`id`, 'uploads/products/sample_ym_983_1.webp', 1
FROM `products` p
WHERE p.`product_name` = 'Size 42 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `product_images` pi WHERE pi.`product_id` = p.`id` AND pi.`image_path` = 'uploads/products/sample_ym_983_1.webp');
INSERT INTO `stock_transactions` (`product_id`, `transaction_type`, `quantity`, `description`)
SELECT p.`id`, 'IN', 3, 'YourMart dropshipping sync (ID #983)'
FROM `products` p
WHERE p.`product_name` = 'Size 42 Women''s Beige Polka Dot Bra | Soft & Breathable Bra with Adjustable Straps'
  AND NOT EXISTS (SELECT 1 FROM `stock_transactions` st WHERE st.`product_id` = p.`id`);

-- Keep Women's Lingerie & Nightwear inactive on the public storefront by default
UPDATE `products`
SET `is_active` = 0
WHERE `category` = 'Women''s Lingerie & Nightwear';
