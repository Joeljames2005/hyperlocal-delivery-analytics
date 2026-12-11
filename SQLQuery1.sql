-- Select the project database
USE hyperlocal_delivery;

-- 1. Check total number of records
SELECT COUNT(*) AS total_orders
FROM dbo.hyperlocal_delivery_orders_50000;


-- 2. Identify unwanted rows with missing order IDs
SELECT *
FROM dbo.hyperlocal_delivery_orders_50000
WHERE order_id IS NULL
   OR TRIM(order_id) = '';


-- 3. Delete unwanted rows
DELETE FROM dbo.hyperlocal_delivery_orders_50000
WHERE order_id IS NULL
   OR TRIM(order_id) = '';


-- 4. Verify row count after deletion
SELECT COUNT(*) AS total_orders
FROM dbo.hyperlocal_delivery_orders_50000;


-- 5. Check for duplicate order IDs
SELECT COUNT(*) AS total_orders,
       COUNT(DISTINCT order_id) AS unique_orders
FROM dbo.hyperlocal_delivery_orders_50000;


-- 6. Display records with missing customer ratings
SELECT *
FROM dbo.hyperlocal_delivery_orders_50000
WHERE customer_rating IS NULL
   OR TRIM(customer_rating) = '';


-- 7. Count missing customer ratings
SELECT COUNT(*) AS missing_ratings
FROM dbo.hyperlocal_delivery_orders_50000
WHERE customer_rating IS NULL
   OR TRIM(customer_rating) = '';


-- 8. Inspect table structure
EXEC sp_help 'dbo.hyperlocal_delivery_orders_50000';


-- 9. Check column names and data types
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'hyperlocal_delivery_orders_50000';


  SELECT COUNT(*) AS invalid_items
FROM dbo.hyperlocal_delivery_orders_50000
WHERE TRY_CAST(NULLIF(TRIM(items_count), '') AS INT) IS NULL;


-- 9. Validate numerical value ranges

SELECT
    MIN(CAST(distance_km AS DECIMAL(5,2))) AS min_distance,
    MAX(CAST(distance_km AS DECIMAL(5,2))) AS max_distance,

    MIN(CAST(items_count AS INT)) AS min_items,
    MAX(CAST(items_count AS INT)) AS max_items,

    MIN(CAST(order_value AS DECIMAL(10,2))) AS min_order_value,
    MAX(CAST(order_value AS DECIMAL(10,2))) AS max_order_value,

    MIN(CAST(prep_time_min AS DECIMAL(5,2))) AS min_prep_time,
    MAX(CAST(prep_time_min AS DECIMAL(5,2))) AS max_prep_time,

    MIN(CAST(delivery_time_min AS DECIMAL(5,2))) AS min_delivery_time,
    MAX(CAST(delivery_time_min AS DECIMAL(5,2))) AS max_delivery_time

FROM dbo.hyperlocal_delivery_orders_50000;


-- 10. Create clean delivery orders table

SELECT
    TRIM(order_id) AS order_id,

    CONVERT(DATE, order_date, 105) AS order_date,

    CAST(order_time AS TIME) AS order_time,

    TRIM(store_id) AS store_id,

    TRIM(customer_area) AS customer_area,

    CAST(distance_km AS DECIMAL(5,2)) AS distance_km,

    CAST(items_count AS INT) AS items_count,

    CAST(order_value AS DECIMAL(10,2)) AS order_value,

    CAST(prep_time_min AS DECIMAL(5,2)) AS prep_time_min,

    CAST(delivery_time_min AS DECIMAL(5,2)) AS delivery_time_min,

    TRIM(weather) AS weather,

    TRIM(peak_hour) AS peak_hour,

    TRIM(day_of_week) AS day_of_week,

    TRIM(delivery_status) AS delivery_status,

    CAST(NULLIF(TRIM(customer_rating), '') AS DECIMAL(3,2)) AS customer_rating

INTO dbo.delivery_orders_clean

FROM dbo.hyperlocal_delivery_orders_50000;


-- 11. Verify clean table row count

SELECT COUNT(*) AS total_orders
FROM dbo.delivery_orders_clean;

-- 12. Verify clean table data types

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
AND TABLE_NAME = 'delivery_orders_clean';