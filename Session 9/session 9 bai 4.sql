CREATE TABLE Sales (
    sale_id SERIAL PRIMARY KEY,
    customer_id INT,
    product_id INT,
    sale_date DATE,
    amount NUMERIC(10, 2)
);

INSERT INTO Sales (customer_id, product_id, sale_date, amount) VALUES
(1, 101, '2024-01-01', 500.00),
(1, 102, '2024-01-05', 700.00), -- Tổng khách 1: 1200
(2, 101, '2024-01-10', 300.00), -- Tổng khách 2: 300
(3, 103, '2024-01-15', 1500.00); -- Tổng khách 3: 1500

CREATE VIEW CustomerSales AS
SELECT 
    customer_id, 
    SUM(amount) AS total_amount
FROM Sales
GROUP BY customer_id;

SELECT * FROM CustomerSales 
WHERE total_amount > 1000;

UPDATE CustomerSales 
SET total_amount = 2000 
WHERE customer_id = 1;
WHERE total_amount > 1000;