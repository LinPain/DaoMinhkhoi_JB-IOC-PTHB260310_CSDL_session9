CREATE TABLE Products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    price NUMERIC(15, 2),
    category_id INT
);

INSERT INTO Products (name, price, category_id) VALUES
('Bàn làm việc', 1000.00, 1),
('Ghế xoay', 500.00, 1),
('Đèn học', 200.00, 2),
('Kệ sách', 800.00, 1);

CREATE OR REPLACE PROCEDURE update_product_price(
    p_category_id INT, 
    p_increase_percent NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_prod_id INT;
    v_old_price NUMERIC;
    v_new_price NUMERIC;
    
    cur_products CURSOR FOR 
        SELECT product_id, price 
        FROM Products 
        WHERE category_id = p_category_id;
BEGIN
    OPEN cur_products;
    LOOP
        FETCH cur_products INTO v_prod_id, v_old_price;
        EXIT WHEN NOT FOUND; 

        v_new_price := v_old_price * (1 + p_increase_percent / 100.0);

        UPDATE Products 
        SET price = v_new_price 
        WHERE product_id = v_prod_id;
        
        RAISE NOTICE 'Sản phẩm ID %: Giá cũ % -> Giá mới %', v_prod_id, v_old_price, v_new_price;
    END LOOP;
    CLOSE cur_products;
END;
$$;


CALL update_product_price(1, 10);


SELECT * FROM Products WHERE category_id = 1;