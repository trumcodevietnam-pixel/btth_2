CREATE DATABASE IF NOT EXISTS minimart;
USE minimart;

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address TEXT,
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10, 2) CHECK (price >= 0),
    stock INT CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(15, 2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nong Van Son', '0912345678', 'KTX Ngọc Trục, Hà Nội', 'VIP'),
('Nguyễn Văn A', '0988888888', 'Cầu Giấy, Hà Nội', 'VIP'),
('Lê Thị B', '0977777777', 'Hà Đông, Hà Nội', 'Normal'),
('Trần Văn C', '0966666666', 'Nam Từ Liêm, Hà Nội', 'Normal'),
('Phạm Thị D', '0955555555', 'Thanh Xuân, Hà Nội', 'Normal'),
('Hoàng Văn E', '0944444444', 'Đống Đa, Hà Nội', 'Normal'),
('Đỗ Thị F', '0933333333', 'Long Biên, Hà Nội', 'Normal');

INSERT INTO products (product_name, category, price, stock) VALUES
('Sữa tươi Vinamilk', 'Thực phẩm', 15000, 50),
('Bánh mì gối', 'Thực phẩm', 25000, 20),
('Mì tôm Hảo Hảo', 'Thực phẩm', 4000, 100),
('Nước khoáng Lavie', 'Đồ uống', 6000, 0),
('Coca Cola', 'Đồ uống', 10000, 40),
('Bia Hà Nội', 'Đồ uống', 15000, 60),
('Bột giặt Omo', 'Hóa phẩm', 120000, 15),
('Nước rửa bát Sunlight', 'Hóa phẩm', 30000, 25),
('Dầu gội Clear', 'Hóa phẩm', 85000, 10),
('Kem đánh răng PS', 'Hóa phẩm', 35000, 30);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-20 08:30:00', 'completed'),
(2, '2026-04-21 09:15:00', 'completed'),
(3, '2026-04-22 10:00:00', 'cancelled'),
(4, '2026-04-23 14:20:00', 'completed'),
(5, '2026-04-24 16:45:00', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 30000), (1, 2, 1, 25000), (1, 5, 3, 30000),
(2, 7, 1, 120000), (2, 8, 2, 60000),
(3, 3, 10, 40000),
(4, 9, 1, 85000), (4, 10, 2, 70000), (4, 1, 1, 15000),
(5, 6, 5, 75000), (5, 2, 2, 50000), (5, 5, 1, 10000);

UPDATE products SET stock = stock - 5 WHERE id = 1;

SELECT * FROM products WHERE category = 'Đồ uống' AND price BETWEEN 10000 AND 50000 AND stock > 0;

SELECT * FROM customers WHERE full_name LIKE 'Nguyễn%' OR address LIKE '%Hà Nội%';

SELECT orders.id, orders.order_date, orders.status, customers.full_name
FROM orders
JOIN customers ON orders.customer_id = customers.id
ORDER BY orders.order_date DESC;

SELECT customers.full_name, orders.order_date, products.product_name, order_details.quantity, products.price
FROM customers
JOIN orders ON customers.id = orders.customer_id
JOIN order_details ON orders.id = order_details.order_id
JOIN products ON order_details.product_id = products.id;

SELECT customers.*
FROM customers
LEFT JOIN orders ON customers.id = orders.customer_id
WHERE orders.id IS NULL;