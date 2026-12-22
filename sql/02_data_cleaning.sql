-- 02_data_cleaning.sql
-- Cleans the date columns in the orders table and adds the
-- delivery delay column used in the analysis.

USE olist;
SET SQL_SAFE_UPDATES = 0;

-- 1. Blank dates become NULL (blank means the date is missing)
UPDATE olist_orders_dataset SET order_approved_at = NULL
WHERE CAST(order_approved_at AS CHAR) = '';

UPDATE olist_orders_dataset SET order_delivered_carrier_date = NULL
WHERE CAST(order_delivered_carrier_date AS CHAR) = '';

UPDATE olist_orders_dataset SET order_delivered_customer_date = NULL
WHERE CAST(order_delivered_customer_date AS CHAR) = '';

-- 2. Dates were imported as text, so convert them to DATETIME
ALTER TABLE olist_orders_dataset
  MODIFY order_purchase_timestamp DATETIME,
  MODIFY order_approved_at DATETIME,
  MODIFY order_delivered_carrier_date DATETIME,
  MODIFY order_delivered_customer_date DATETIME,
  MODIFY order_estimated_delivery_date DATETIME;

-- 3. Add delivery delay in days (positive = late, negative = early)
ALTER TABLE olist_orders_dataset ADD COLUMN delivery_delay_days INT;

UPDATE olist_orders_dataset
SET delivery_delay_days = DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date)
WHERE order_delivered_customer_date IS NOT NULL;

SET SQL_SAFE_UPDATES = 1;

-- 4. Check: 96,478 delivered, 6,534 late (6.8%), 8 missing dates
SELECT
  COUNT(*) AS delivered_orders,
  SUM(delivery_delay_days > 0) AS late_orders,
  ROUND(100 * AVG(delivery_delay_days > 0), 1) AS pct_late,
  SUM(order_delivered_customer_date IS NULL) AS missing_delivery_date
FROM olist_orders_dataset
WHERE order_status = 'delivered';