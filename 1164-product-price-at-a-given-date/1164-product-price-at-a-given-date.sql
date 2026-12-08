SELECT
    p.product_id,
    COALESCE(p2.new_price, 10) AS price
FROM (
    SELECT DISTINCT product_id
    FROM Products
) AS p
LEFT JOIN (
    SELECT
        product_id,
        MAX(change_date) AS max_date
    FROM Products
    WHERE change_date <= '2019-08-16'
    GROUP BY product_id
) temp
ON p.product_id = temp.product_id
LEFT JOIN Products p2
ON temp.product_id = p2.product_id
AND temp.max_date = p2.change_date;