CREATE DATABASE mini_mart;
USE mini_mart;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(10,2) NOT NULL CHECK (total_price >= 0),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);
INSERT INTO customers (full_name, phone, address, customer_type) 
VALUES
('Nguyễn Văn A', '0901111111', 'Hà Nội', 'VIP'),
('Trần Thị B', '0902222222', 'Hồ Chí Minh', 'VIP'),
('Lê Văn C', '0903333333', 'Đà Nẵng', 'Normal'),
('Phạm Thị D', '0904444444', 'Hải Phòng', 'Normal'),
('Hoàng Văn E', '0905555555', 'Cần Thơ', 'Normal'),
('Đỗ Thị F', '0906666666', 'Huế', 'Normal'),
('Vũ Văn G', '0907777777', 'Nghệ An', 'Normal');


INSERT INTO products (product_name, category, price, stock) 
VALUES
('Sữa tươi Vinamilk', 'Thực phẩm', 25000, 100),
('Bánh Oreo', 'Thực phẩm', 15000, 50),
('Nước ngọt Pepsi', 'Thực phẩm', 12000, 0), -- stock = 0
('Dầu gội Clear', 'Hóa mỹ phẩm', 75000, 30),
('Kem đánh răng Colgate', 'Hóa mỹ phẩm', 35000, 40),
('Bột giặt Omo', 'Hóa mỹ phẩm', 95000, 25),
('Túi nilon', 'Đồ gia dụng', 5000, 200),
('Bếp gas mini', 'Đồ gia dụng', 250000, 10),
('Đèn pin sạc', 'Đồ gia dụng', 120000, 15),
('Chổi quét nhà', 'Đồ gia dụng', 30000, 60);

INSERT INTO orders (customer_id, order_date, status) 
VALUES
(1, '2026-04-20', 'completed'),
(2, '2026-04-21', 'completed'),
(3, '2026-04-22', 'cancelled'),
(4, '2026-04-23', 'completed'),
(5, '2026-04-24', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) 
VALUES
(1, 1, 2, 50000),
(1, 2, 1, 15000),
(1, 4, 1, 75000),
(2, 5, 2, 70000),
(2, 6, 1, 95000),
(3, 1, 3, 75000),
(4, 7, 5, 25000),
(4, 8, 1, 250000),
(4, 9, 1, 120000),
(5, 2, 2, 30000),
(5, 10, 1, 30000),
(5, 4, 1, 75000);

UPDATE products
SET stock = stock - 5
WHERE id = 1;

