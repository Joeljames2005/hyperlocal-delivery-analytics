-- Select the project database
USE hyperlocal_delivery;

-- 1. Test distance conversion from VARCHAR to DECIMAL
SELECT TOP 10
    distance_km,
    TRY_CAST(distance_km AS DECIMAL(5,2)) AS converted_distance
FROM dbo.hyperlocal_delivery_orders_50000;


-- 2. Test item count conversion from VARCHAR to INT
SELECT TOP 10
    items_count,
    TRY_CAST(items_count AS INT) AS converted_items
FROM dbo.hyperlocal_delivery_orders_50000;


-- 3. Check for invalid item count conversions
SELECT COUNT(*) AS invalid_items
FROM dbo.hyperlocal_delivery_orders_50000
WHERE TRY_CAST(NULLIF(TRIM(items_count), '') AS INT) IS NULL;

-- 4. Validate numerical columns

SELECT
    COUNT(*) - COUNT(TRY_CAST(NULLIF(TRIM(distance_km), '') AS DECIMAL(5,2))) AS invalid_distance,

    COUNT(*) - COUNT(TRY_CAST(NULLIF(TRIM(order_value), '') AS DECIMAL(10,2))) AS invalid_order_value,

    COUNT(*) - COUNT(TRY_CAST(NULLIF(TRIM(prep_time_min), '') AS DECIMAL(5,2))) AS invalid_prep_time,

    COUNT(*) - COUNT(TRY_CAST(NULLIF(TRIM(delivery_time_min), '') AS DECIMAL(5,2))) AS invalid_delivery_time

FROM dbo.hyperlocal_delivery_orders_50000;

-- 5. Validate date and time conversions

SELECT
    COUNT(*) - COUNT(
        TRY_CONVERT(DATE, NULLIF(TRIM(order_date), ''), 105)
    ) AS invalid_dates,

    COUNT(*) - COUNT(
        TRY_CAST(NULLIF(TRIM(order_time), '') AS TIME)
    ) AS invalid_times

FROM dbo.hyperlocal_delivery_orders_50000;


-- 6. Check invalid customer rating conversions

SELECT COUNT(*) AS invalid_ratings
FROM dbo.hyperlocal_delivery_orders_50000
WHERE NULLIF(TRIM(customer_rating), '') IS NOT NULL
AND TRY_CAST(customer_rating AS DECIMAL(3,2)) IS NULL;

-- 7. Verify unique order IDs

SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(*) - COUNT(DISTINCT order_id) AS duplicate_records
FROM dbo.hyperlocal_delivery_orders_50000;


SELECT *
FROM dbo.hyperlocal_delivery_orders_50000
WHERE TRY_CAST(customer_rating AS DECIMAL(3,2))
BETWEEN 1 AND 5;

-- 8. Check customer rating range

SELECT COUNT(*) AS out_of_range_ratings
FROM dbo.hyperlocal_delivery_orders_50000
WHERE TRY_CAST(
    NULLIF(TRIM(customer_rating), '') AS DECIMAL(3,2)
) NOT BETWEEN 1 AND 5;