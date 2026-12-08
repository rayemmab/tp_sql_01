Exo 1 :

1 -

SELECT salesman_id, name, city, commission
FROM salesman
WHERE city IN ('Paris', 'Rome');

2 - 

SELECT ord_no, purch_amt, ord_date, customer_id, salesman_id
FROM orders
WHERE purch_amt BETWEEN 500 AND 4000
AND purch_amt NOT IN (948.50, 1983.43);

3 - 

SELECT
    c.cust_name,
    c.city AS ville_client,
    s.name AS vendeur,
    s.city AS ville_vendeur,
    s.commission
FROM customer c
INNER JOIN salesman s
    ON c.salesman_id = s.salesman_id
WHERE c.city <> s.city
AND s.commission > 0.12;

4 -

SELECT
    o.ord_no,
    o.ord_date,
    o.purch_amt,
    c.cust_name,
    c.grade,
    s.name AS vendeur,
    s.commission
FROM orders o
INNER JOIN customer c
    ON o.customer_id = c.customer_id
INNER JOIN salesman s

5 -

SELECT *
FROM orders
INNER JOIN customer USING (customer_id)
INNER JOIN salesman USING (salesman_id);

6 - 

SELECT
    c.cust_name,
    c.city,
    o.ord_no,
    o.ord_date,
    o.purch_amt
FROM customer c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
ORDER BY o.ord_date ASC;
    ON o.salesman_id = s.salesman_id;