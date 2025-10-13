-- 创建测试数据表
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS orders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER,
    product_name VARCHAR(100),
    amount DECIMAL(10,2),
    order_date DATE,
    status VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INTEGER
);

-- 插入测试数据
INSERT INTO users (name, email, city, created_at) VALUES
('张三', 'zhangsan@example.com', '北京', NOW() - INTERVAL '30 days'),
('李四', 'lisi@example.com', '上海', NOW() - INTERVAL '25 days'),
('王五', 'wangwu@example.com', '广州', NOW() - INTERVAL '20 days'),
('赵六', 'zhaoliu@example.com', '深圳', NOW() - INTERVAL '15 days'),
('孙七', 'sunqi@example.com', '杭州', NOW() - INTERVAL '10 days');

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

-- 创建更多测试数据（模拟真实业务场景）
INSERT INTO orders (user_id, product_name, amount, order_date, status)
SELECT 
    (random() * 4 + 1)::int,
    CASE (random() * 4 + 1)::int
        WHEN 1 THEN 'iPhone 15'
        WHEN 2 THEN 'MacBook Pro' 
        WHEN 3 THEN 'iPad Air'
        WHEN 4 THEN 'AirPods Pro'
        ELSE 'Apple Watch'
    END,
    CASE (random() * 4 + 1)::int
        WHEN 1 THEN 5999.00
        WHEN 2 THEN 12999.00
        WHEN 3 THEN 3999.00
        WHEN 4 THEN 1899.00
        ELSE 2999.00
    END,
    CURRENT_DATE - (random() * 30)::int,
    CASE (random() * 2 + 1)::int
        WHEN 1 THEN 'completed'
        WHEN 2 THEN 'shipped'
        ELSE 'pending'
    END
FROM generate_series(1, 100);
