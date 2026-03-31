CREATE OR REPLACE PROCEDURE add_order(
    p_customer_id INT, 
    p_amount NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Customers WHERE customer_id = p_customer_id) THEN
        RAISE EXCEPTION 'Lỗi: Khách hàng với ID % không tồn tại trong hệ thống!', p_customer_id;
    END IF;

    INSERT INTO Orders (customer_id, amount)
    VALUES (p_customer_id, p_amount);

    RAISE NOTICE 'Thêm đơn hàng thành công cho khách hàng ID %', p_customer_id;
END;
$$;CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    amount NUMERIC(15, 2),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CALL add_order(1, 250.50);
CALL add_order(99, 100.00);
SELECT * FROM Orders;