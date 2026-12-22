-- =============================================================================
-- Sample Retail Catalog Data — StyleStock Clothing Shop
-- Idempotent placeholder dataset with studio product photos, initial stock
-- movements, and sample customer sales for immediate shop & storefront previews.
-- =============================================================================

USE clothing_shop_db;

-- 1. Seed 8 realistic placeholder clothing products across categories (safe if re-run)
INSERT INTO products (product_name, category, size, color, purchase_price, selling_price, quantity, image_path, created_at)
SELECT 'Classic Crewneck Cotton T-Shirt', 'T-Shirts', 'M', 'Forest Green', 11.00, 24.99, 34, 'uploads/products/sample_tshirt_green.jpg', DATE_SUB(NOW(), INTERVAL 10 DAY)
WHERE NOT EXISTS (SELECT 1 FROM products WHERE product_name = 'Classic Crewneck Cotton T-Shirt' AND size = 'M' AND color = 'Forest Green');

INSERT INTO products (product_name, category, size, color, purchase_price, selling_price, quantity, image_path, created_at)
SELECT 'Slim Fit Raw Indigo Denim Jeans', 'Jeans', '32', 'Indigo Blue', 26.00, 59.99, 18, 'uploads/products/sample_jeans_indigo.jpg', DATE_SUB(NOW(), INTERVAL 9 DAY)
WHERE NOT EXISTS (SELECT 1 FROM products WHERE product_name = 'Slim Fit Raw Indigo Denim Jeans' AND size = '32' AND color = 'Indigo Blue');

INSERT INTO products (product_name, category, size, color, purchase_price, selling_price, quantity, image_path, created_at)
SELECT 'Urban Heritage Bomber Jacket', 'Jackets', 'L', 'Midnight Navy', 45.00, 98.00, 4, 'uploads/products/sample_jacket_navy.jpg', DATE_SUB(NOW(), INTERVAL 8 DAY)
WHERE NOT EXISTS (SELECT 1 FROM products WHERE product_name = 'Urban Heritage Bomber Jacket' AND size = 'L' AND color = 'Midnight Navy');

INSERT INTO products (product_name, category, size, color, purchase_price, selling_price, quantity, image_path, created_at)
SELECT 'Heavyweight Fleece Pullover Hoodie', 'Hoodies', 'L', 'Heather Grey', 24.00, 54.50, 22, 'uploads/products/sample_hoodie_grey.jpg', DATE_SUB(NOW(), INTERVAL 7 DAY)
WHERE NOT EXISTS (SELECT 1 FROM products WHERE product_name = 'Heavyweight Fleece Pullover Hoodie' AND size = 'L' AND color = 'Heather Grey');

INSERT INTO products (product_name, category, size, color, purchase_price, selling_price, quantity, image_path, created_at)
SELECT 'Tailored Oxford Button-Down Shirt', 'Shirts', 'M', 'Sky Blue', 19.50, 44.00, 15, 'uploads/products/sample_shirt_blue.jpg', DATE_SUB(NOW(), INTERVAL 6 DAY)
WHERE NOT EXISTS (SELECT 1 FROM products WHERE product_name = 'Tailored Oxford Button-Down Shirt' AND size = 'M' AND color = 'Sky Blue');

INSERT INTO products (product_name, category, size, color, purchase_price, selling_price, quantity, image_path, created_at)
SELECT 'Floral Pleated Midi Summer Dress', 'Dresses', 'S', 'Coral Rose', 30.00, 68.00, 3, 'uploads/products/sample_dress_coral.jpg', DATE_SUB(NOW(), INTERVAL 4 DAY)
WHERE NOT EXISTS (SELECT 1 FROM products WHERE product_name = 'Floral Pleated Midi Summer Dress' AND size = 'S' AND color = 'Coral Rose');

INSERT INTO products (product_name, category, size, color, purchase_price, selling_price, quantity, image_path, created_at)
SELECT 'Pro-Dry Performance Track Set', 'Activewear', 'XL', 'Charcoal Black', 28.00, 64.00, 12, 'uploads/products/sample_activewear_black.jpg', DATE_SUB(NOW(), INTERVAL 2 DAY)
WHERE NOT EXISTS (SELECT 1 FROM products WHERE product_name = 'Pro-Dry Performance Track Set' AND size = 'XL' AND color = 'Charcoal Black');

INSERT INTO products (product_name, category, size, color, purchase_price, selling_price, quantity, image_path, created_at)
SELECT 'Minimalist Twill Baseball Cap', 'Accessories', 'Free Size', 'Sand Beige', 9.50, 22.00, 29, 'uploads/products/sample_cap_beige.jpg', DATE_SUB(NOW(), INTERVAL 1 DAY)
WHERE NOT EXISTS (SELECT 1 FROM products WHERE product_name = 'Minimalist Twill Baseball Cap' AND size = 'Free Size' AND color = 'Sand Beige');

-- 2. Seed initial incoming stock movements for sample products (only if not already logged)
INSERT INTO stock_transactions (product_id, transaction_type, quantity, description, created_at)
SELECT p.id, 'IN', p.quantity + 3, 'Opening season supplier shipment', p.created_at
FROM products p
WHERE p.image_path LIKE 'uploads/products/sample_%'
  AND NOT EXISTS (
      SELECT 1 FROM stock_transactions st
      WHERE st.product_id = p.id AND st.description = 'Opening season supplier shipment'
  );

-- 3. Seed realistic recent customer sales (only if none exist yet for these sample items)
INSERT INTO sales (product_id, customer_name, quantity_sold, unit_purchase_price, unit_selling_price, total_amount, total_profit, notes, sold_at)
SELECT p.id, 'Ayesha Khan', 2, p.purchase_price, p.selling_price, ROUND(p.selling_price * 2, 2), ROUND((p.selling_price - p.purchase_price) * 2, 2), 'Card payment', DATE_SUB(NOW(), INTERVAL 2 HOUR)
FROM products p
WHERE p.product_name = 'Classic Crewneck Cotton T-Shirt'
  AND NOT EXISTS (SELECT 1 FROM sales s WHERE s.product_id = p.id AND s.customer_name = 'Ayesha Khan');

INSERT INTO sales (product_id, customer_name, quantity_sold, unit_purchase_price, unit_selling_price, total_amount, total_profit, notes, sold_at)
SELECT p.id, 'Bilal Ahmed', 1, p.purchase_price, p.selling_price, p.selling_price, ROUND(p.selling_price - p.purchase_price, 2), 'Cash payment', DATE_SUB(NOW(), INTERVAL 1 HOUR)
FROM products p
WHERE p.product_name = 'Urban Heritage Bomber Jacket'
  AND NOT EXISTS (SELECT 1 FROM sales s WHERE s.product_id = p.id AND s.customer_name = 'Bilal Ahmed');

INSERT INTO sales (product_id, customer_name, quantity_sold, unit_purchase_price, unit_selling_price, total_amount, total_profit, notes, sold_at)
SELECT p.id, 'Sara Malik', 2, p.purchase_price, p.selling_price, ROUND(p.selling_price * 2, 2), ROUND((p.selling_price - p.purchase_price) * 2, 2), 'In-store pickup', DATE_SUB(NOW(), INTERVAL 2 DAY)
FROM products p
WHERE p.product_name = 'Heavyweight Fleece Pullover Hoodie'
  AND NOT EXISTS (SELECT 1 FROM sales s WHERE s.product_id = p.id AND s.customer_name = 'Sara Malik');

INSERT INTO sales (product_id, customer_name, quantity_sold, unit_purchase_price, unit_selling_price, total_amount, total_profit, notes, sold_at)
SELECT p.id, 'Omar Farooq', 1, p.purchase_price, p.selling_price, p.selling_price, ROUND(p.selling_price - p.purchase_price, 2), 'Card payment', DATE_SUB(NOW(), INTERVAL 5 DAY)
FROM products p
WHERE p.product_name = 'Slim Fit Raw Indigo Denim Jeans'
  AND NOT EXISTS (SELECT 1 FROM sales s WHERE s.product_id = p.id AND s.customer_name = 'Omar Farooq');

-- 4. Synchronize matching OUT stock_transactions entries for the seeded sales
INSERT INTO stock_transactions (product_id, transaction_type, quantity, description, created_at)
SELECT s.product_id, 'OUT', s.quantity_sold, CONCAT('Sale #', s.id, ' — ', s.customer_name), s.sold_at
FROM sales s
INNER JOIN products p ON p.id = s.product_id
WHERE p.image_path LIKE 'uploads/products/sample_%'
  AND NOT EXISTS (
      SELECT 1 FROM stock_transactions st
      WHERE st.product_id = s.product_id
        AND st.transaction_type = 'OUT'
        AND st.description = CONCAT('Sale #', s.id, ' — ', s.customer_name)
  );
