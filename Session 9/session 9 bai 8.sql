CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    total_spent NUMERIC(15, 2) DEFAULT 0
);

CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES Customers(customer_id),
    total_amount NUMERIC(15, 2),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Customers (name, total_spent) VALUES ('Minh Thư', 0);



CREATE OR REPLACE PROCEDURE add_order_and_update_customer(
    p_customer_id INT, 
    p_amount NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_customer_exists BOOLEAN;
BEGIN
    SELECT EXISTS(SELECT 1 FROM Customers WHERE customer_id = p_customer_id) 
    INTO v_customer_exists;

    IF NOT v_customer_exists THEN
        RAISE EXCEPTION 'Khách hàng ID % không tồn tại!', p_customer_id;
    END IF;

    BEGIN
        INSERT INTO Orders (customer_id, total_amount)
        VALUES (p_customer_id, p_amount);

        UPDATE Customers
        SET total_spent = total_spent + p_amount
        WHERE customer_id = p_customer_id;

        RAISE NOTICE 'Thành công: Đã thêm đơn hàng % và cập nhật tiền chi tiêu.', p_amount;

    EXCEPTION WHEN OTHERS THEN
        RAISE EXCEPTION 'Lỗi hệ thống: Thao tác thêm đơn hàng thất bại! Chi tiết: %', SQLERRM;
    END;
END;
$$;

CALL add_order_and_update_customer(1, 500.00);

SELECT * FROM Customers WHERE customer_id = 1;
SELECT * FROM Orders WHERE customer_id = 1;

CALL add_order_and_update_customer(999, 100.00);