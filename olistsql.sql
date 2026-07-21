-- Display all customers.
SELECT *
FROM customer;

-- Display only customer_id and customer_city.
SELECT customer_id, customer_city
FROM customer;

-- Find all customers from Sao Paulo.
SELECT *
FROM customer
WHERE customer_city = 'sao paulo';

-- Find customers from Rio de Janeiro.
SELECT *
FROM customer
WHERE customer_city = 'rio de janeiro';

-- Count total customers.
SELECT COUNT(*)
FROM customer;

--Show all delivered orders.
SELECT *
FROM orders;

SELECT *
FROM orders
WHERE order_status = 'delivered';

-- Show all canceled orders.
SELECT *
FROM orders
WHERE order_status = 'canceled';

-- Find orders placed after 2018-01-01.
SELECT *
FROM orders
WHERE order_purchase_timestamp > '2018-01-01';

-- Display the latest 20 orders.

SELECT *
FROM orders
ORDER BY order_purchase_timestamp DESC
LIMIT 20;

-- Display the earliest 20 orders.
SELECT *
FROM orders
ORDER BY order_purchase_timestamp Asc
LIMIT 20;

-- Find products whose category is "bed_bath_table".
SELECT *
FROM products;

SELECT *
FROM products
WHERE product_category_name = 'bed_bath_table';

-- Find sellers located in Sao Paulo.
SELECT *
FROM sellers
WHERE seller_city = 'sao paulo';

-- Display payment values greater than 500.
SELECT *
FROM order_payments
WHERE payment_value > 500;

-- Find reviews with score 5.
SELECT *
FROM order_reviews
WHERE review_score = 5;

-- Find reviews with score 1.
SELECT *
FROM order_reviews
WHERE review_score = 1;



--Count customers by state.
SELECT *
FROM customer;

SELECT COUNT(*), customer_state
FROM customer
GROUP BY customer_state;

-- Count orders by status.
SELECT COUNT(*), order_status
FROM orders
GROUP BY order_status;

--Find average payment value.
SELECT AVG(payment_value) AS average_payment
FROM order_payments;

--Find maximum payment.
SELECT MAX(payment_value)
FROM order_payments;

--Find minimum payment.
SELECT MIN(payment_value)
FROM order_payments;

--Calculate total payment amount.
SELECT SUM(payment_value) AS SUM_OF_PAYMENT_AMOUNT
FROM order_payments;

--Find average review score.
SELECT AVG(review_score)
FROM order_reviews;

--Count sellers by city.
SELECT COUNT(*), seller_city
FROM sellers
GROUP BY seller_city;

--Count products by category.
SELECT *
FROM products;

SELECT COUNT(*), product_category_name
FROM products
GROUP BY product_category_name;

--Find number of orders placed each month.
SELECT
    EXTRACT(MONTH FROM order_purchase_timestamp) AS order_month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY EXTRACT(MONTH FROM order_purchase_timestamp)
ORDER BY order_month;

--Find total orders each year.
SELECT
    EXTRACT(YEAR FROM order_purchase_timestamp) AS order_year,
    COUNT(*) AS total_orders
FROM orders
GROUP BY EXTRACT(YEAR FROM order_purchase_timestamp)
ORDER BY order_year;

--Find average freight value.
SELECT *
FROM order_items;

SELECT AVG(freight_value) AS average_freight
FROM order_items;

--Find average product price.
SELECT *
FROM order_payments;

SELECT AVG(payment_value)
FROM order_payments;

--Find cities having more than 500 customers.
SELECT *
FROM customer;

SELECT COUNT(customer_id), customer_city
FROM customer
GROUP BY customer_city
HAVING COUNT(customer_id)> 500;

--Find product categories having more than 1000 products.
SELECT COUNT(product_id), product_category_name
FROM products
GROUP BY product_category_name;



--Show customer city along with order status.
SELECT *
FROM customer;
SELECT *
FROM orders;

SELECT t1.customer_id, t1.customer_city, t2.order_status
FROM customer AS t1
JOIN orders AS t2
 ON t1.customer_id = t2.customer_id

--Show customer city and purchase timestamp.
SELECT *
FROM orders;

SELECT t1.customer_city, t2.order_purchase_timestamp
FROM customer AS t1
JOIN orders AS t2
 ON t1.customer_id = t2.customer_id

--Find seller city for every order item.
SELECT *
FROM sellers;

SELECT t1.seller_city, t2.order_id, t1.seller_id
FROM sellers AS t1
JOIN order_items AS t2
 ON t1.seller_id = t2.seller_id;	

--Display payment type for each order.
SELECT t1.order_id, t2.payment_type
FROM orders AS t1
JOIN order_payments AS t2
 ON t1.order_id= t2.order_id;

--Find products purchased by customers from Sao Paulo.
SELECT *
FROM products;

SELECT *
FROM customer;

SELECT p.product_id,
       p.product_category_name
FROM customer AS c
JOIN orders AS o
ON c.customer_id = o.customer_id
JOIN order_items AS oi
ON o.order_id = oi.order_id
JOIN products AS p
ON oi.product_id = p.product_id
WHERE c.customer_city = 'sao paulo';

--Find sellers who sold products in Rio de Janeiro.
SELECT *
FROM sellers;

SELECT DISTINCT
    s.seller_id,
    s.seller_city,
    s.seller_state
FROM customer AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
JOIN order_items AS oi
    ON o.order_id = oi.order_id
JOIN sellers AS s
    ON oi.seller_id = s.seller_id
WHERE c.customer_city = 'rio de janeiro';

--List all customers who have made payments over 1000.
SELECT *
FROM customer;

SELECT *
FROM products;

SELECT *
FROM order_payments;

SELECT *
FROM orders;

SELECT t1.customer_id, t3.payment_value, t2.order_id
FROM customer AS t1
JOIN orders AS t2
 ON t1.customer_id = t2.customer_id
JOIN order_payments AS t3
 ON t2.order_id = t3.order_id
WHERE t3.payment_value > 1000;

--Find orders having review score 5.
SELECT *
FROM order_reviews;

SELECT t1.order_id, t2.review_score
FROM orders AS t1
JOIN order_reviews AS t2
 ON t1.order_id = t2.order_id
WHERE review_score = 5;







