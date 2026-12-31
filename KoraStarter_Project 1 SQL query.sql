USE [KoraStarter];
GO
-- Kora free starter. Your working query file.
-- Start by inspecting the tables, then write your own answers.
SELECT TOP (10) * FROM kora.orders;
SELECT TOP (10) * FROM kora.order_lines;
SELECT TOP (10) * FROM kora.deliveries;

-- Project 1: Summarize orders placed by month.
-- Next: separate cancelled order value from non-cancelled order value.
-- Next: calculate cancellation rate at order level.
-- Next: compare categories and calculate a weighted discount rate.

-- Project 2: Count delivered, failed and unresolved consignments separately.
-- Next: calculate on-time rate among Delivered consignments.
-- Next: find unresolved promises that were overdue at 2025-12-31.
-- Before joining order_lines to deliveries, aggregate each to order level.

CREATE database KoraStarter;

USE KoraStarter;

SELECT TOP (10) *
FROM branches;

SELECT TOP (10) *
FROM customers;

SELECT TOP (10) *
FROM deliveries;

SELECT *
FROM orders;

-- Project 1:
--- QUESTION 1: Summary of orders placed by month.

ALTER VIEW vw_monthly_order_analysis
AS
SELECT 
     MONTH(o.order_date) AS order_month,
	 COUNT (DISTINCT o.order_id) AS total_orders,
	 COUNT (DISTINCT CASE
	        WHEN o.status = 'Cancelled'
			 THEN o. order_id
			 END) AS Cancelled_orders,
     COUNT (DISTINCT CASE
			 WHEN o.status <> 'Cancelled'
			 THEN o. order_id
			 END) AS Non_cancelled_orders,
	 SUM(ol.net_order_value_ngn) AS all_order_value,
	 SUM(CASE
	         WHEN o.status = 'Cancelled'
			 THEN ol.net_order_value_ngn
			 ELSE 0
			 END) AS Cancelled_order_value,
	SUM(CASE
	         WHEN o.status <> 'Cancelled'
			 THEN ol.net_order_value_ngn
			 ELSE 0
			 END) AS Non_cancelled_order_value,
	CAST (100.0 * COUNT(DISTINCT CASE
	         WHEN o.status = 'Cancelled'
			 THEN o.order_id
	END)
	/NULLIF(COUNT(DISTINCT o.order_id),0)
	AS DECIMAL (10, 2)
	) AS cancellation_rate,
	CAST (100.0 * COUNT(DISTINCT CASE
	         WHEN o.status <> 'Cancelled'
			 THEN o.order_id
	END)
	/NULLIF(COUNT(DISTINCT o.order_id),0)
	AS DECIMAL (10, 2)
	) AS Non_cancellation_rate
FROM orders o
INNER JOIN order_lines ol
ON o. order_id = ol. order_id
WHERE o. order_date >= '2025-01-01'
AND o.order_date < '2026-01-01'
GROUP BY MONTH (o.order_date);

SELECT SUM (all_order_value) AS total_order_value,
       SUM (cancelled_order_value) AS total_cancelled_order_value,
	   SUM (non_cancelled_order_value) AS total_non_cancelled_order_value
FROM vw_monthly_order_analysis;
GROUP BY MONTH (o. order_date);

SELECT 
     CASE order_month
	     WHEN 1 THEN 'January'
		 WHEN 2 THEN 'February'
		 WHEN 3 THEN 'March'
		 WHEN 4 THEN 'April'
		 WHEN 5 THEN 'May'
		 WHEN 6 THEN 'June'
		 WHEN 7 THEN 'July'
		 WHEN 8 THEN 'August'
		 WHEN 9 THEN 'September'
		 WHEN 10 THEN 'October'
		 WHEN 11 THEN 'November'
		 WHEN 12 THEN 'December'
      END AS month_name, all_order_value, non_cancelled_order_value, cancellation_rate, non_cancellation_rate
FROM vw_monthly_order_analysis
ORDER BY order_month;

SELECT *
FROM products;

SELECT *
FROM order_lines;

USE KoraStarter;

--- QUESTION 2: Top 3 product categories by non-cancelled order value

SELECT TOP 3
      p.category, SUM (ol.net_order_value_ngn) AS non_cancelled_order_value
FROM products p
INNER JOIN order_lines ol
     ON p. product_id = ol. product_id
INNER JOIN orders o
     ON ol.order_id = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY p.category
ORDER BY non_cancelled_order_value DESC;

CREATE VIEW  vw_Top_3_product_categories AS
SELECT TOP 3
      p.category, SUM (ol.net_order_value_ngn) AS non_cancelled_order_value
FROM products p
INNER JOIN order_lines ol
     ON p. product_id = ol. product_id
INNER JOIN orders o
     ON ol.order_id = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY p.category
ORDER BY non_cancelled_order_value DESC;

SELECT *
FROM vw_Top_3_product_categories
ORDER BY non_cancelled_order_value DESC;


--- QUESTION 3: Which branches have the highest cancellation rate
SELECT *
FROM branches;

SELECT *
FROM order_lines;


SELECT 
      b.branch_name,
	  COUNT(DISTINCT o. order_id) AS total_orders,
	  COUNT(DISTINCT CASE
	       WHEN o.status = 'Cancelled'
	       THEN o.order_id
      END) AS cancelled_orders
FROM branches b
INNER JOIN orders o
     ON b.branch_id = o.branch_id
WHERE o. order_date >= CONVERT(DATE, '20250101', 112)
AND o. order_date < CONVERT(DATE, '20260101', 112)
GROUP BY b.branch_name
ORDER BY cancelled_orders DESC;


CREATE VIEW vw_branch_cancellation_rate AS
SELECT 
      b.branch_name,
	  COUNT(DISTINCT o. order_id) AS total_orders,
	  COUNT(DISTINCT CASE
	       WHEN o.status = 'Cancelled'
	       THEN o.order_id
      END) AS cancelled_orders,
	  CAST(
	  COUNT(DISTINCT CASE
	  WHEN o.status = 'Cancelled'
	  THEN o.order_id
	  END) * 100.0
	  /NULLIF(COUNT(DISTINCT
o.order_id), 0) AS DECIMAL(10, 2)
       ) AS cancellation_rate
FROM branches b
INNER JOIN orders o
     ON b.branch_id = o.branch_id
WHERE o. order_date >= CONVERT(DATE, '20250101', 112)
AND o. order_date < CONVERT(DATE, '20260101', 112)
GROUP BY b.branch_name;


SELECT *
FROM vw_branch_cancellation_rate
ORDER BY cancellation_rate DESC;


SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'orders' AND COLUMN_NAME = 'order_date';

SELECT TOP 10 order_date
FROM orders;

SELECT COUNT (*) AS total_orders
FROM orders
WHERE order_date >= CONVERT(DATE, '20250101', 112)
AND order_date < CONVERT(DATE, '20260101', 112);


--- QUESTION 4: What is the weighted discount rate for each category?

SELECT *
FROM order_lines;

SELECT *
FROM products;

SELECT *
FROM orders;


CREATE VIEW vw_weighted_product_by_category AS
SELECT p. category,
      SUM( ol. gross_order_value_ngn) AS total_gross_value,
	  SUM( ol. discount_value_ngn) AS total_discount_value,
CAST(
      SUM(ol. discount_value_ngn) * 100.0
	  /NULLIF(SUM(ol. gross_order_value_ngn), 0) AS DECIMAL (10,2)
	  ) AS weighted_discount_rate
FROM products p
INNER JOIN order_lines ol
      ON p. product_id = ol. product_id
INNER JOIN orders o
      ON ol. order_id = o. order_id
WHERE o. status <> 'Cancelled'
GROUP BY p.category;

SELECT *
FROM vw_weighted_product_by_category
ORDER BY weighted_discount_rate DESC;



--- QUESTION 5: Distinguish customer location from the fulfilling branch

SELECT *
FROM customers;

SELECT *
FROM regions;

SELECT *
FROM branches;


CREATE VIEW vw_customer_fulfilling_branch AS
SELECT cr. region_name AS Customer_region, br. region_name AS Fulfiling_branch_region, b.branch_name,
       COUNT(DISTINCT o. order_id ) AS total_orders,
	   CASE 
	        WHEN c. region_id = b. region_id
			THEN 'Same Region'
			ELSE 'Different Region'
	   END AS Location_Comparison
FROM orders o
INNER JOIN customers c
      ON o.customer_id = c.customer_id
INNER JOIN branches b
      ON o.branch_id = b.branch_id
INNER JOIN regions cr
      ON c.region_id = cr.region_id
INNER JOIN regions br
      ON b.region_id = br.region_id
GROUP BY cr.region_name, br.region_name, b.branch_name, c.region_id, b.region_id;

    
SELECT *
FROM vw_customer_fulfilling_branch
ORDER BY total_orders DESC;


SELECT
     cr.region_name AS customer_region, br.region_name AS Fulfilling_branch_region,
	 COUNT (DISTINCT o.order_id) AS total_orders
FROM orders o
INNER JOIN customers c
     ON o.customer_id = c.customer_id
INNER JOIN regions cr
     ON c.region_id = cr.region_id
INNER JOIN branches b
     ON o.branch_id = b.branch_id
INNER JOIN regions br
     ON b.region_id = br.region_id
GROUP BY cr.region_name, br.region_name
ORDER BY cr.region_name, br.region_name;


SELECT
      COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
INNER JOIN customers c
      ON o.customer_id = c.customer_id
INNER JOIN regions cr
      ON c.region_id = cr.region_id
INNER JOIN branches b
      ON o.branch_id = b.branch_id
INNER JOIN regions br
      ON b.region_id = br.region_id;