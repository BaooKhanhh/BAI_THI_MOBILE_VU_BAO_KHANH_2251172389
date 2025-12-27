-- Seed data for db_exam_2251172389

-- Insert customers
-- Password cho tất cả: password
-- Hash bcrypt: $2y$10$dXJ3SG9uc3RpY2suSW1hZ2luZS5naXRodWIuY29tSXRGaWxscw==
INSERT INTO customers (email, password, full_name, phone_number, address, city, postal_code, is_active, created_at, updated_at) VALUES
('customer1@example.com', '$2y$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36P4/KFm', 'Nguyễn Văn A', '0901234567', '123 Đường ABC', 'Hà Nội', '100000', 1, NOW(), NOW()),
('customer2@example.com', '$2y$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36P4/KFm', 'Trần Thị B', '0912345678', '456 Đường XYZ', 'Hồ Chí Minh', '700000', 1, NOW(), NOW()),
('customer3@example.com', '$2y$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36P4/KFm', 'Lê Văn C', '0923456789', '789 Đường DEF', 'Đà Nẵng', '550000', 1, NOW(), NOW()),
('customer4@example.com', '$2y$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36P4/KFm', 'Phạm Thị D', '0934567890', '321 Đường GHI', 'Hải Phòng', '180000', 1, NOW(), NOW()),
('customer5@example.com', '$2y$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86E36P4/KFm', 'Hoàng Văn E', '0945678901', '654 Đường JKL', 'Cần Thơ', '900000', 1, NOW(), NOW());

-- Insert products
INSERT INTO products (name, description, price, category, brand, stock, image_url, rating, review_count, is_available, created_at, updated_at) VALUES
('iPhone 15 Pro', 'Latest iPhone model', 25000000, 'Electronics', 'Apple', 49, 'https://example.com/iphone15.jpg', 4.8, 150, 1, NOW(), NOW()),
('Samsung Galaxy S24', 'Premium Android phone', 22000000, 'Electronics', 'Samsung', 40, 'https://example.com/galaxys24.jpg', 4.7, 120, 1, NOW(), NOW()),
('MacBook Pro M3', 'Powerful laptop', 45000000, 'Electronics', 'Apple', 29, 'https://example.com/macbook.jpg', 4.9, 80, 1, NOW(), NOW()),
('Dell XPS 15', 'Business laptop', 35000000, 'Electronics', 'Dell', 25, 'https://example.com/dellxps.jpg', 4.6, 90, 1, NOW(), NOW()),
('Sony WH-1000XM5', 'Noise cancelling headphones', 8000000, 'Electronics', 'Sony', 99, 'https://example.com/sony.jpg', 4.8, 200, 1, NOW(), NOW()),
('Nike Air Max', 'Running shoes', 3500000, 'Clothing', 'Nike', 79, 'https://example.com/nike.jpg', 4.5, 100, 1, NOW(), NOW()),
('Adidas Ultraboost', 'Comfort shoes', 4000000, 'Clothing', 'Adidas', 69, 'https://example.com/adidas.jpg', 4.6, 110, 1, NOW(), NOW()),
('Uniqlo T-Shirt', 'Cotton t-shirt', 200000, 'Clothing', 'Uniqlo', 198, 'https://example.com/uniqlo.jpg', 4.3, 300, 1, NOW(), NOW()),
('Levis Jeans', 'Classic jeans', 1500000, 'Clothing', 'Levis', 150, 'https://example.com/levis.jpg', 4.4, 180, 1, NOW(), NOW()),
('Organic Coffee', 'Premium coffee beans', 250000, 'Food', 'Local Farm', 498, 'https://example.com/coffee.jpg', 4.7, 250, 1, NOW(), NOW()),
('Green Tea Set', 'Premium tea', 350000, 'Food', 'Tea Master', 300, 'https://example.com/tea.jpg', 4.6, 160, 1, NOW(), NOW()),
('The Clean Code', 'Programming book', 500000, 'Books', 'OReilly', 99, 'https://example.com/cleancode.jpg', 4.9, 500, 1, NOW(), NOW()),
('Design Patterns', 'Software design book', 600000, 'Books', 'Addison-Wesley', 79, 'https://example.com/patterns.jpg', 4.8, 400, 1, NOW(), NOW()),
('LEGO Star Wars', 'Building toy set', 2500000, 'Toys', 'LEGO', 49, 'https://example.com/lego.jpg', 4.9, 350, 1, NOW(), NOW()),
('Hot Wheels Set', 'Car toy collection', 800000, 'Toys', 'Mattel', 119, 'https://example.com/hotwheels.jpg', 4.4, 220, 1, NOW(), NOW());

-- Insert orders
INSERT INTO orders (customer_id, order_number, subtotal, shipping_fee, total, order_date, shipping_address, status, payment_method, payment_status, created_at, updated_at) VALUES
(1, 'ORD-20241201-001', 25200000, 30000, 25230000, NOW(), '123 Đường ABC, Hà Nội', 'delivered', 'card', 'paid', NOW(), NOW()),
(2, 'ORD-20241202-002', 45000000, 30000, 45030000, NOW(), '456 Đường XYZ, Hồ Chí Minh', 'shipped', 'bank_transfer', 'paid', NOW(), NOW()),
(3, 'ORD-20241203-003', 11500000, 30000, 11530000, NOW(), '789 Đường DEF, Đà Nẵng', 'processing', 'cash', 'pending', NOW(), NOW()),
(1, 'ORD-20241204-004', 1100000, 30000, 1130000, NOW(), '123 Đường ABC, Hà Nội', 'confirmed', 'card', 'paid', NOW(), NOW()),
(4, 'ORD-20241205-005', 3300000, 30000, 3330000, NOW(), '321 Đường GHI, Hải Phòng', 'pending', 'bank_transfer', 'pending', NOW(), NOW()),
(5, 'ORD-20241206-006', 700000, 30000, 730000, NOW(), '654 Đường JKL, Cần Thơ', 'delivered', 'cash', 'paid', NOW(), NOW()),
(2, 'ORD-20241207-007', 22000000, 30000, 22030000, NOW(), '456 Đường XYZ, Hồ Chí Minh', 'cancelled', 'card', 'failed', NOW(), NOW()),
(3, 'ORD-20241208-008', 7500000, 30000, 7530000, NOW(), '789 Đường DEF, Đà Nẵng', 'shipped', 'bank_transfer', 'paid', NOW(), NOW());

-- Insert order items
INSERT INTO order_items (order_id, product_id, quantity, price, created_at, updated_at) VALUES
(1, 1, 1, 25000000, NOW(), NOW()),
(1, 8, 1, 200000, NOW(), NOW()),
(2, 3, 1, 45000000, NOW(), NOW()),
(3, 5, 1, 8000000, NOW(), NOW()),
(3, 6, 1, 3500000, NOW(), NOW()),
(4, 12, 1, 500000, NOW(), NOW()),
(4, 13, 1, 600000, NOW(), NOW()),
(5, 14, 1, 2500000, NOW(), NOW()),
(5, 15, 1, 800000, NOW(), NOW()),
(6, 10, 2, 250000, NOW(), NOW()),
(6, 8, 1, 200000, NOW(), NOW()),
(7, 2, 1, 22000000, NOW(), NOW()),
(8, 6, 1, 3500000, NOW(), NOW()),
(8, 7, 1, 4000000, NOW(), NOW());
