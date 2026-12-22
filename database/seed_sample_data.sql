-- =============================================================================
-- Pakistan Retail Catalog Seed Data (PKR / Rs.) — StyleStock Pakistan
-- 35 authentic Pakistani clothing products (including 8 Female Bridal Dresses),
-- per-product discount percentages (OFF), multi-image galleries (`product_images`),
-- stock movements, and sample PKR sales. Safe and idempotent to re-run.
-- =============================================================================

USE clothing_shop_db;

-- Ensure all Pakistani retail categories exist
INSERT IGNORE INTO product_categories (name) VALUES
    ('Accessories'),
    ('Activewear'),
    ('Bridal Dresses'),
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
    ('Trousers');

-- Clear only previously seeded starter sample items (never touches custom user-added products)
DELETE FROM products WHERE image_path LIKE 'uploads/products/sample_%';

-- 1. FEMALE BRIDAL DRESSES (8 Products — Authentic Pakistani Barat, Walima, Nikah & Mehndi)
INSERT INTO products (product_name, category, size, color, purchase_price, selling_price, discount_percent, quantity, image_path, created_at) VALUES
('Maharani Crimson Zardozi Bridal Lehenga', 'Bridal Dresses', 'M', 'Deep Crimson & Gold', 54000.00, 85000.00, 20, 3, 'uploads/products/sample_bridal_lehenga_antique.jpg', DATE_SUB(NOW(), INTERVAL 1 HOUR)),
('Shahi Gold Dabka Walima Bridal Lehenga', 'Bridal Dresses', 'S', 'Champagne Gold', 48000.00, 76000.00, 15, 4, 'uploads/products/sample_bridal_golden.jpg', DATE_SUB(NOW(), INTERVAL 2 HOUR)),
('Noor-e-Mehndi Embroidered Lehenga Choli', 'Bridal Dresses', 'M', 'Marigold & Magenta', 26000.00, 42000.00, 25, 6, 'uploads/products/sample_bridal_choli.jpg', DATE_SUB(NOW(), INTERVAL 3 HOUR)),
('Rani Maroon Hand-Worked Bridal Gharara', 'Bridal Dresses', 'L', 'Royal Maroon', 42000.00, 68000.00, 20, 3, 'uploads/products/sample_bridal_handstitched.jpg', DATE_SUB(NOW(), INTERVAL 4 HOUR)),
('Zoya Heritage Bridal Silk Zari Dress', 'Bridal Dresses', 'M', 'Ruby Red & Zari', 32000.00, 52000.00, 15, 5, 'uploads/products/sample_bridal_silk.jpg', DATE_SUB(NOW(), INTERVAL 5 HOUR)),
('Sultana Designer Barat Bridal Ensemble', 'Bridal Dresses', 'S', 'Sindoor Red & Gold', 62000.00, 98000.00, 25, 2, 'uploads/products/sample_bridal_designer.jpg', DATE_SUB(NOW(), INTERVAL 6 HOUR)),
('Hoorain Traditional Nikah Bridal Lehenga', 'Bridal Dresses', 'M', 'Ivory & Crimson', 38000.00, 62000.00, 10, 5, 'uploads/products/sample_bridal_traditional.jpg', DATE_SUB(NOW(), INTERVAL 7 HOUR)),
('Mehrunisa Signature Bridal Styling Set', 'Bridal Dresses', 'L', 'Deep Rose & Gold', 52000.00, 82000.00, 30, 4, 'uploads/products/sample_bridal_styling.jpg', DATE_SUB(NOW(), INTERVAL 8 HOUR)),

-- 2. FORMAL & PARTY WEAR (4 Products)
('Areeba Festive Embroidered Chiffon Suit', 'Formal Wear', 'M', 'Emerald & Gold', 7500.00, 12500.00, 20, 14, 'uploads/products/sample_kurtas_colorful.jpg', DATE_SUB(NOW(), INTERVAL 1 DAY)),
('Sana Silk Embroidered Walima Guest Suit', 'Formal Wear', 'S', 'Royal Rose', 9200.00, 15800.00, 15, 11, 'uploads/products/sample_bridal_designer.jpg', DATE_SUB(NOW(), INTERVAL 1 DAY)),
('Mahnoor Floral Pleated Midi Party Dress', 'Formal Wear', 'M', 'Coral Rose', 5800.00, 9800.00, 20, 9, 'uploads/products/sample_dress_coral.jpg', DATE_SUB(NOW(), INTERVAL 2 DAY)),
('Ayesha Tailored Black Midi Office Dress', 'Dresses', 'M', 'Jet Black', 4800.00, 7950.00, 15, 16, 'uploads/products/sample_dress_black_office.jpg', DATE_SUB(NOW(), INTERVAL 2 DAY)),

-- 3. PAKISTANI LAWN & PRET (4 Products)
('Gul-e-Bahar 3-Piece Digital Lawn Suit', 'Lawn & Pret', 'M', 'Multi Floral', 3100.00, 5200.00, 15, 28, 'uploads/products/sample_shalwar_kameez.jpg', DATE_SUB(NOW(), INTERVAL 3 DAY)),
('Summer Breeze Embroidered Cambric 3-Piece', 'Lawn & Pret', 'S', 'Coral & Ivory', 2800.00, 4650.00, 10, 22, 'uploads/products/sample_dress_coral.jpg', DATE_SUB(NOW(), INTERVAL 3 DAY)),
('Khaas Festive Printed Lawn Kurti Set', 'Lawn & Pret', 'L', 'Teal & Rust', 2400.00, 3950.00, 20, 31, 'uploads/products/sample_kurtas_colorful.jpg', DATE_SUB(NOW(), INTERVAL 4 DAY)),
('Classic Everyday Cotton Lawn Pret Suit', 'Lawn & Pret', 'XL', 'Sky & Sand', 2600.00, 4300.00, 0, 19, 'uploads/products/sample_shalwar_kameez.jpg', DATE_SUB(NOW(), INTERVAL 4 DAY)),

-- 4. MEN'S SHALWAR KAMEEZ & KURTA (5 Products)
('Royal Indigo Khadi Cotton Kurta', 'Shalwar Kameez', 'M', 'Indigo Blue', 2200.00, 3850.00, 15, 26, 'uploads/products/sample_kurta_blue.jpg', DATE_SUB(NOW(), INTERVAL 5 DAY)),
('Premium Wash & Wear Shalwar Kameez', 'Shalwar Kameez', 'L', 'Ivory Cream', 3200.00, 5400.00, 20, 24, 'uploads/products/sample_kurta_mens.jpg', DATE_SUB(NOW(), INTERVAL 5 DAY)),
('Eid Special Embroidered Karandi Kurta', 'Shalwar Kameez', 'L', 'Charcoal & Gold', 3600.00, 6200.00, 15, 17, 'uploads/products/sample_kurta_shot.jpg', DATE_SUB(NOW(), INTERVAL 6 DAY)),
('Lahore Heritage Boski Shalwar Kameez', 'Shalwar Kameez', 'XL', 'Classic Off-White', 6500.00, 10800.00, 10, 12, 'uploads/products/sample_kurta_mens.jpg', DATE_SUB(NOW(), INTERVAL 6 DAY)),
('Festive Cotton Kurta Pajama Set', 'Shalwar Kameez', 'M', 'Slate Blue', 2500.00, 4200.00, 0, 21, 'uploads/products/sample_kurta_blue.jpg', DATE_SUB(NOW(), INTERVAL 7 DAY)),

-- 5. SHERWANI & GROOM WEAR (3 Products)
('Shahi Jamawar Hand-Embroidered Sherwani', 'Sherwani & Waistcoats', 'L', 'Antique Gold & Maroon', 24000.00, 39500.00, 20, 4, 'uploads/products/sample_sherwani_royal.jpg', DATE_SUB(NOW(), INTERVAL 7 DAY)),
('Executive Velvet Groom Prince Coat', 'Sherwani & Waistcoats', 'M', 'Midnight Navy', 11500.00, 18900.00, 15, 8, 'uploads/products/sample_jacket_navy.jpg', DATE_SUB(NOW(), INTERVAL 8 DAY)),
('Classic Raw Silk Embroidered Waistcoat', 'Sherwani & Waistcoats', 'L', 'Warm Camel', 5200.00, 8500.00, 25, 15, 'uploads/products/sample_overcoat_camel.jpg', DATE_SUB(NOW(), INTERVAL 8 DAY)),

-- 6. JACKETS, TROUSERS, JEANS, SHIRTS, POLOS, HOODIES, ACTIVEWEAR & ACCESSORIES (11 Products)
('Structured Camel Wool Trench Overcoat', 'Jackets', 'M', 'Warm Camel', 11000.00, 18500.00, 30, 5, 'uploads/products/sample_overcoat_camel.jpg', DATE_SUB(NOW(), INTERVAL 9 DAY)),
('Urban Heritage Winter Bomber Jacket', 'Jackets', 'L', 'Midnight Navy', 6200.00, 10500.00, 30, 4, 'uploads/products/sample_jacket_navy.jpg', DATE_SUB(NOW(), INTERVAL 9 DAY)),
('Executive Navy Tailored Dress Trousers', 'Trousers', '34', 'Deep Navy', 3400.00, 5800.00, 20, 14, 'uploads/products/sample_trousers_navy.jpg', DATE_SUB(NOW(), INTERVAL 10 DAY)),
('Slim Tailored Khaki Chino Trousers', 'Trousers', '32', 'Khaki Beige', 2900.00, 4950.00, 15, 19, 'uploads/products/sample_trousers_khaki.jpg', DATE_SUB(NOW(), INTERVAL 10 DAY)),
('Slim Fit Raw Indigo Denim Jeans', 'Jeans', '32', 'Indigo Blue', 3200.00, 5450.00, 15, 18, 'uploads/products/sample_jeans_indigo.jpg', DATE_SUB(NOW(), INTERVAL 11 DAY)),
('Tailored Oxford Button-Down Shirt', 'Shirts', 'M', 'Sky Blue', 2400.00, 4250.00, 20, 15, 'uploads/products/sample_shirt_blue.jpg', DATE_SUB(NOW(), INTERVAL 11 DAY)),
('Classic Pique Cotton Polo Shirt', 'T-Shirts', 'L', 'Royal Navy', 1650.00, 2950.00, 15, 27, 'uploads/products/sample_polo_navy.jpg', DATE_SUB(NOW(), INTERVAL 12 DAY)),
('Classic Crewneck Cotton T-Shirt', 'T-Shirts', 'M', 'Forest Green', 1250.00, 2250.00, 10, 34, 'uploads/products/sample_tshirt_green.jpg', DATE_SUB(NOW(), INTERVAL 12 DAY)),
('Heavyweight Winter Fleece Hoodie', 'Hoodies', 'L', 'Heather Grey', 3100.00, 5200.00, 20, 22, 'uploads/products/sample_hoodie_grey.jpg', DATE_SUB(NOW(), INTERVAL 13 DAY)),
('Pro-Dry Performance Track Suit', 'Activewear', 'XL', 'Charcoal Black', 3600.00, 6400.00, 15, 12, 'uploads/products/sample_activewear_black.jpg', DATE_SUB(NOW(), INTERVAL 13 DAY)),
('Minimalist Cotton Twill Baseball Cap', 'Accessories', 'Free Size', 'Sand Beige', 950.00, 1850.00, 10, 29, 'uploads/products/sample_cap_beige.jpg', DATE_SUB(NOW(), INTERVAL 14 DAY));

-- Populate Multi-Image Galleries (`product_images`) for ALL 35 Pakistani Products (2–3 extra angles/closeups each!)
-- Bridal Dresses Galleries
INSERT INTO product_images (product_id, image_path, sort_order)
SELECT id, 'uploads/products/sample_bridal_styling.jpg', 1 FROM products WHERE product_name = 'Maharani Crimson Zardozi Bridal Lehenga'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_handstitched.jpg', 2 FROM products WHERE product_name = 'Maharani Crimson Zardozi Bridal Lehenga'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_designer.jpg', 3 FROM products WHERE product_name = 'Maharani Crimson Zardozi Bridal Lehenga'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_designer.jpg', 1 FROM products WHERE product_name = 'Shahi Gold Dabka Walima Bridal Lehenga'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_silk.jpg', 2 FROM products WHERE product_name = 'Shahi Gold Dabka Walima Bridal Lehenga'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_traditional.jpg', 1 FROM products WHERE product_name = 'Noor-e-Mehndi Embroidered Lehenga Choli'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_handstitched.jpg', 2 FROM products WHERE product_name = 'Noor-e-Mehndi Embroidered Lehenga Choli'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_lehenga_antique.jpg', 1 FROM products WHERE product_name = 'Rani Maroon Hand-Worked Bridal Gharara'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_styling.jpg', 2 FROM products WHERE product_name = 'Rani Maroon Hand-Worked Bridal Gharara'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_designer.jpg', 1 FROM products WHERE product_name = 'Zoya Heritage Bridal Silk Zari Dress'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_golden.jpg', 2 FROM products WHERE product_name = 'Zoya Heritage Bridal Silk Zari Dress'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_lehenga_antique.jpg', 1 FROM products WHERE product_name = 'Sultana Designer Barat Bridal Ensemble'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_styling.jpg', 2 FROM products WHERE product_name = 'Sultana Designer Barat Bridal Ensemble'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_choli.jpg', 1 FROM products WHERE product_name = 'Hoorain Traditional Nikah Bridal Lehenga'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_golden.jpg', 2 FROM products WHERE product_name = 'Hoorain Traditional Nikah Bridal Lehenga'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_designer.jpg', 1 FROM products WHERE product_name = 'Mehrunisa Signature Bridal Styling Set'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_silk.jpg', 2 FROM products WHERE product_name = 'Mehrunisa Signature Bridal Styling Set';

-- Formal, Lawn, Shalwar Kameez, Sherwani & Everyday Galleries
INSERT INTO product_images (product_id, image_path, sort_order)
SELECT id, 'uploads/products/sample_bridal_silk.jpg', 1 FROM products WHERE product_name = 'Areeba Festive Embroidered Chiffon Suit'
UNION ALL
SELECT id, 'uploads/products/sample_dress_coral.jpg', 2 FROM products WHERE product_name = 'Areeba Festive Embroidered Chiffon Suit'
UNION ALL
SELECT id, 'uploads/products/sample_bridal_choli.jpg', 1 FROM products WHERE product_name = 'Sana Silk Embroidered Walima Guest Suit'
UNION ALL
SELECT id, 'uploads/products/sample_dress_black_office.jpg', 1 FROM products WHERE product_name = 'Mahnoor Floral Pleated Midi Party Dress'
UNION ALL
SELECT id, 'uploads/products/sample_dress_coral.jpg', 1 FROM products WHERE product_name = 'Ayesha Tailored Black Midi Office Dress'
UNION ALL
SELECT id, 'uploads/products/sample_kurtas_colorful.jpg', 1 FROM products WHERE product_name = 'Gul-e-Bahar 3-Piece Digital Lawn Suit'
UNION ALL
SELECT id, 'uploads/products/sample_shalwar_kameez.jpg', 1 FROM products WHERE product_name = 'Summer Breeze Embroidered Cambric 3-Piece'
UNION ALL
SELECT id, 'uploads/products/sample_shalwar_kameez.jpg', 1 FROM products WHERE product_name = 'Khaas Festive Printed Lawn Kurti Set'
UNION ALL
SELECT id, 'uploads/products/sample_dress_coral.jpg', 1 FROM products WHERE product_name = 'Classic Everyday Cotton Lawn Pret Suit'
UNION ALL
SELECT id, 'uploads/products/sample_kurta_mens.jpg', 1 FROM products WHERE product_name = 'Royal Indigo Khadi Cotton Kurta'
UNION ALL
SELECT id, 'uploads/products/sample_kurta_shot.jpg', 2 FROM products WHERE product_name = 'Royal Indigo Khadi Cotton Kurta'
UNION ALL
SELECT id, 'uploads/products/sample_kurta_blue.jpg', 1 FROM products WHERE product_name = 'Premium Wash & Wear Shalwar Kameez'
UNION ALL
SELECT id, 'uploads/products/sample_kurta_shot.jpg', 2 FROM products WHERE product_name = 'Premium Wash & Wear Shalwar Kameez'
UNION ALL
SELECT id, 'uploads/products/sample_kurta_mens.jpg', 1 FROM products WHERE product_name = 'Eid Special Embroidered Karandi Kurta'
UNION ALL
SELECT id, 'uploads/products/sample_kurta_shot.jpg', 1 FROM products WHERE product_name = 'Lahore Heritage Boski Shalwar Kameez'
UNION ALL
SELECT id, 'uploads/products/sample_kurta_mens.jpg', 1 FROM products WHERE product_name = 'Festive Cotton Kurta Pajama Set'
UNION ALL
SELECT id, 'uploads/products/sample_kurta_shot.jpg', 1 FROM products WHERE product_name = 'Shahi Jamawar Hand-Embroidered Sherwani'
UNION ALL
SELECT id, 'uploads/products/sample_kurta_mens.jpg', 2 FROM products WHERE product_name = 'Shahi Jamawar Hand-Embroidered Sherwani'
UNION ALL
SELECT id, 'uploads/products/sample_sherwani_royal.jpg', 1 FROM products WHERE product_name = 'Executive Velvet Groom Prince Coat'
UNION ALL
SELECT id, 'uploads/products/sample_sherwani_royal.jpg', 1 FROM products WHERE product_name = 'Classic Raw Silk Embroidered Waistcoat'
UNION ALL
SELECT id, 'uploads/products/sample_jacket_navy.jpg', 1 FROM products WHERE product_name = 'Structured Camel Wool Trench Overcoat'
UNION ALL
SELECT id, 'uploads/products/sample_overcoat_camel.jpg', 1 FROM products WHERE product_name = 'Urban Heritage Winter Bomber Jacket'
UNION ALL
SELECT id, 'uploads/products/sample_trousers_khaki.jpg', 1 FROM products WHERE product_name = 'Executive Navy Tailored Dress Trousers'
UNION ALL
SELECT id, 'uploads/products/sample_trousers_navy.jpg', 1 FROM products WHERE product_name = 'Slim Tailored Khaki Chino Trousers'
UNION ALL
SELECT id, 'uploads/products/sample_trousers_navy.jpg', 1 FROM products WHERE product_name = 'Slim Fit Raw Indigo Denim Jeans'
UNION ALL
SELECT id, 'uploads/products/sample_polo_navy.jpg', 1 FROM products WHERE product_name = 'Tailored Oxford Button-Down Shirt'
UNION ALL
SELECT id, 'uploads/products/sample_tshirt_green.jpg', 1 FROM products WHERE product_name = 'Classic Pique Cotton Polo Shirt'
UNION ALL
SELECT id, 'uploads/products/sample_polo_navy.jpg', 1 FROM products WHERE product_name = 'Classic Crewneck Cotton T-Shirt'
UNION ALL
SELECT id, 'uploads/products/sample_activewear_black.jpg', 1 FROM products WHERE product_name = 'Heavyweight Winter Fleece Hoodie'
UNION ALL
SELECT id, 'uploads/products/sample_hoodie_grey.jpg', 1 FROM products WHERE product_name = 'Pro-Dry Performance Track Suit'
UNION ALL
SELECT id, 'uploads/products/sample_tshirt_green.jpg', 1 FROM products WHERE product_name = 'Minimalist Cotton Twill Baseball Cap';

-- Seed Initial Stock Additions ('IN') for the Pakistan Catalog
INSERT INTO stock_transactions (product_id, transaction_type, quantity, description, created_at)
SELECT p.id, 'IN', p.quantity + 2, 'Liberty Market supplier arrival', p.created_at
FROM products p
WHERE p.image_path LIKE 'uploads/products/sample_%';

-- Seed Realistic Pakistani Customer Sales (PKR / Rs. with JazzCash, EasyPaisa, COD & Counter Cash)
INSERT INTO sales (product_id, customer_name, quantity_sold, unit_purchase_price, unit_selling_price, total_amount, total_profit, notes, sold_at)
SELECT p.id, 'Ayesha Siddiqui', 1, p.purchase_price, 68000.00, 68000.00, ROUND(68000.00 - p.purchase_price, 2), 'Bank Transfer (20% Bridal Off)', DATE_SUB(NOW(), INTERVAL 2 HOUR)
FROM products p WHERE p.product_name = 'Maharani Crimson Zardozi Bridal Lehenga' LIMIT 1;

INSERT INTO sales (product_id, customer_name, quantity_sold, unit_purchase_price, unit_selling_price, total_amount, total_profit, notes, sold_at)
SELECT p.id, 'Bilal Mahmood', 2, p.purchase_price, 4320.00, 8640.00, ROUND((4320.00 - p.purchase_price) * 2, 2), 'JazzCash payment', DATE_SUB(NOW(), INTERVAL 4 HOUR)
FROM products p WHERE p.product_name = 'Premium Wash & Wear Shalwar Kameez' LIMIT 1;

INSERT INTO sales (product_id, customer_name, quantity_sold, unit_purchase_price, unit_selling_price, total_amount, total_profit, notes, sold_at)
SELECT p.id, 'Hira Salman', 1, p.purchase_price, 31500.00, 31500.00, ROUND(31500.00 - p.purchase_price, 2), 'Liberty Market pickup (Cash)', DATE_SUB(NOW(), INTERVAL 1 DAY)
FROM products p WHERE p.product_name = 'Noor-e-Mehndi Embroidered Lehenga Choli' LIMIT 1;

INSERT INTO sales (product_id, customer_name, quantity_sold, unit_purchase_price, unit_selling_price, total_amount, total_profit, notes, sold_at)
SELECT p.id, 'Usman Tariq', 1, p.purchase_price, 31600.00, 31600.00, ROUND(31600.00 - p.purchase_price, 2), 'EasyPaisa payment', DATE_SUB(NOW(), INTERVAL 2 DAY)
FROM products p WHERE p.product_name = 'Shahi Jamawar Hand-Embroidered Sherwani' LIMIT 1;

INSERT INTO sales (product_id, customer_name, quantity_sold, unit_purchase_price, unit_selling_price, total_amount, total_profit, notes, sold_at)
SELECT p.id, 'Fatima Zahra', 2, p.purchase_price, 4420.00, 8840.00, ROUND((4420.00 - p.purchase_price) * 2, 2), 'Cash on Delivery (Lahore)', DATE_SUB(NOW(), INTERVAL 4 DAY)
FROM products p WHERE p.product_name = 'Gul-e-Bahar 3-Piece Digital Lawn Suit' LIMIT 1;

INSERT INTO sales (product_id, customer_name, quantity_sold, unit_purchase_price, unit_selling_price, total_amount, total_profit, notes, sold_at)
SELECT p.id, 'Hamza Nawaz', 1, p.purchase_price, 12950.00, 12950.00, ROUND(12950.00 - p.purchase_price, 2), 'Card at Counter (30% Winter Off)', DATE_SUB(NOW(), INTERVAL 6 DAY)
FROM products p WHERE p.product_name = 'Structured Camel Wool Trench Overcoat' LIMIT 1;

-- Sync Matching OUT stock_transactions for Seeded Sales
INSERT INTO stock_transactions (product_id, transaction_type, quantity, description, created_at)
SELECT s.product_id, 'OUT', s.quantity_sold, CONCAT('Sale #', s.id, ' — ', s.customer_name), s.sold_at
FROM sales s
INNER JOIN products p ON p.id = s.product_id
WHERE p.image_path LIKE 'uploads/products/sample_%';
