-- MySQL 兼容的测试数据
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    product_name VARCHAR(100),
    amount DECIMAL(10,2),
    order_date DATE,
    status VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

-- 插入测试数据
INSERT INTO users (name, email, city, created_at) VALUES
('张三', 'zhangsan@example.com', '北京', DATE_SUB(NOW(), INTERVAL 30 DAY)),
('李四', 'lisi@example.com', '上海', DATE_SUB(NOW(), INTERVAL 25 DAY)),
('王五', 'wangwu@example.com', '广州', DATE_SUB(NOW(), INTERVAL 20 DAY)),
('赵六', 'zhaoliu@example.com', '深圳', DATE_SUB(NOW(), INTERVAL 15 DAY)),
('孙七', 'sunqi@example.com', '杭州', DATE_SUB(NOW(), INTERVAL 10 DAY));

INSERT INTO products (name, category, price, stock) VALUES
('iPhone 15', '手机', 5999.00, 100),
('MacBook Pro', '笔记本', 12999.00, 50),
('iPad Air', '平板', 3999.00, 80),
('AirPods Pro', '耳机', 1899.00, 200),
('Apple Watch', '手表', 2999.00, 60);

INSERT INTO orders (user_id, product_name, amount, order_date, status) VALUES
(1, 'iPhone 15', 5999.00, '2024-01-15', 'completed'),
(2, 'MacBook Pro', 12999.00, '2024-01-16', 'shipped'),
(3, 'iPad Air', 3999.00, '2024-01-17', 'completed'),
(1, 'AirPods Pro', 1899.00, '2024-01-18', 'pending'),
(4, 'Apple Watch', 2999.00, '2024-01-19', 'completed'),
(5, 'iPhone 15', 5999.00, '2024-01-20', 'shipped'),
(2, 'iPad Air', 3999.00, '2024-01-21', 'completed'),
(3, 'MacBook Pro', 12999.00, '2024-01-22', 'pending');
