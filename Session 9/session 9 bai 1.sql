CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount NUMERIC(12, 2)
);

-- Chèn 100.000 dòng dữ liệu mẫu ngẫu nhiên
INSERT INTO Orders (customer_id, order_date, total_amount)
SELECT 
    (random() * 10000)::INT, 
    CURRENT_DATE - (random() * 365)::INT, 
    (random() * 500)::NUMERIC
FROM generate_series(1, 100000);
-- kiểm tra trước khi tạo
EXPLAIN ANALYZE 
SELECT * FROM Orders WHERE customer_id = 500;

CREATE INDEX idx_orders_customer_id ON Orders(customer_id);
-- kiểm tra sau khi tạo
EXPLAIN ANALYZE 
SELECT * FROM Orders WHERE customer_id = 500;