DROP SCHEMA IF EXISTS lt4 CASCADE;
CREATE SCHEMA lt4;
SET search_path TO lt4;

CREATE TABLE Sales(
    sale_id SERIAL PRIMARY KEY ,
    customer_id INT,
    product_id INT,
    sale_date  INT,
    amount     DECIMAL(10,2)

);
CREATE VIEW CustomerSales
as
    SELECT s.sale_id,sum(s.amount) as total_amount
    FROM Sales s
    GROUP BY s.sale_id;

SELECT * FROM CustomerSales WHERE total_amount > 1000;

UPDATE CustomerSales
set sale_id =12
where sale_id =1
