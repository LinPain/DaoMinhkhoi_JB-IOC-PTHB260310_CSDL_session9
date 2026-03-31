-- Tạo bảng Products
CREATE TABLE Products (
    product_id INT PRIMARY KEY, -- Mặc định sẽ là Clustered Index trong nhiều hệ thống
    category_id INT,
    price NUMERIC(10, 2),
    stock_quantity INT
);

-- Chèn dữ liệu mẫu
INSERT INTO Products (product_id, category_id, price, stock_quantity) VALUES
(1, 10, 500.00, 50),
(2, 10, 150.00, 100),
(3, 20, 300.00, 20),
(4, 10, 200.00, 10);

-- Giả định cấu trúc SQL Server (vì Postgres dùng lệnh CLUSTER riêng biệt)
CREATE CLUSTERED INDEX idx_products_category ON Products(category_id);

CREATE INDEX idx_products_price ON Products(price);

SELECT * FROM Products 
WHERE category_id = 10 
ORDER BY price;