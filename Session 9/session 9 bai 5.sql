CREATE TABLE Sales (
    sale_id SERIAL PRIMARY KEY,
    customer_id INT,
    amount NUMERIC(15, 2),
    sale_date DATE
);

INSERT INTO Sales (customer_id, amount, sale_date) VALUES
(101, 150.00, '2024-01-01'),
(102, 200.50, '2024-01-15'),
(103, 300.00, '2024-02-01'),
(101, 450.00, '2024-02-10'),
(104, 100.00, '2024-03-01');

CREATE OR REPLACE PROCEDURE calculate_total_sales(
    start_date DATE, 
    end_date DATE, 
    OUT total NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    SELECT SUM(amount)
    INTO total
    FROM Sales
    WHERE sale_date BETWEEN start_date AND end_date;

    IF total IS NULL THEN
        total := 0;
    END IF;
END;
$$;

DO $$
DECLARE
    v_total_revenue NUMERIC;
    v_start DATE := '2024-01-01';
    v_end DATE := '2024-02-29';
BEGIN
    CALL calculate_total_sales(v_start, v_end, v_total_revenue);
    
    RAISE NOTICE 'Tổng doanh thu từ ngày % đến % là: %', v_start, v_end, v_total_revenue;
END $$;