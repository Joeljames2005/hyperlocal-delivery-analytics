USE hyperlocal_delivery;

-- 1. Order distribution

SELECT
    delivery_status,
    COUNT(*) AS total_orders
FROM dbo.delivery_orders_clean
GROUP BY delivery_status;

-- 2. Overall business KPIs

SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN delivery_status = 'On Time'
        THEN 1 ELSE 0 END) AS on_time_orders,
    SUM(CASE WHEN delivery_status = 'Delayed'
        THEN 1 ELSE 0 END) AS delayed_orders,
    SUM(CASE WHEN delivery_status = 'Cancelled'
        THEN 1 ELSE 0 END) AS cancelled_orders,
    SUM(CASE WHEN delivery_status IN ('On Time', 'Delayed')
        THEN 1 ELSE 0 END) AS completed_orders
FROM dbo.delivery_orders_clean;


-- 3. Delivery performance rates

SELECT
    ROUND(
        100.0 * SUM(CASE WHEN delivery_status = 'On Time'
        THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2
    ) AS on_time_rate,

    ROUND(
        100.0 * SUM(CASE WHEN delivery_status = 'Delayed'
        THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2
    ) AS delayed_rate

FROM dbo.delivery_orders_clean
WHERE delivery_status IN ('On Time', 'Delayed');

-- 4. Average operational metrics

SELECT
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time,
    ROUND(AVG(prep_time_min), 2) AS avg_prep_time,
    ROUND(AVG(distance_km), 2) AS avg_distance,
    ROUND(AVG(order_value), 2) AS avg_order_value,
    ROUND(AVG(customer_rating), 2) AS avg_rating
FROM dbo.delivery_orders_clean
WHERE delivery_status IN ('On Time', 'Delayed');


-- 5. Average delay beyond the 30-minute target

SELECT
    ROUND(AVG(
        CASE
            WHEN delivery_time_min > 30
            THEN delivery_time_min - 30
            ELSE 0
        END
    ), 2) AS avg_delay_minutes
FROM dbo.delivery_orders_clean
WHERE delivery_status IN ('On Time', 'Delayed');

-- 6. Compare delivery performance

SELECT
    delivery_status,
    COUNT(*) AS total_orders,
    ROUND(AVG(distance_km), 2) AS avg_distance,
    ROUND(AVG(prep_time_min), 2) AS avg_prep_time,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time,
    ROUND(AVG(customer_rating), 2) AS avg_rating
FROM dbo.delivery_orders_clean
WHERE delivery_status IN ('On Time', 'Delayed')
GROUP BY delivery_status;

-- 7. Peak-hour performance

SELECT
    peak_hour,
    COUNT(*) AS completed_orders,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time,
    ROUND(
        100.0 * SUM(CASE WHEN delivery_status = 'On Time'
        THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS on_time_rate
FROM dbo.delivery_orders_clean
WHERE delivery_status IN ('On Time', 'Delayed')
GROUP BY peak_hour;

-- 8. Weather impact analysis

SELECT
    weather,
    COUNT(*) AS completed_orders,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time,
    ROUND(
        100.0 * SUM(CASE WHEN delivery_status = 'On Time'
        THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS on_time_rate
FROM dbo.delivery_orders_clean
WHERE delivery_status IN ('On Time', 'Delayed')
GROUP BY weather
ORDER BY on_time_rate DESC;

-- 9. Store-wise performance

SELECT
    store_id,
    COUNT(*) AS completed_orders,
    ROUND(AVG(prep_time_min), 2) AS avg_prep_time,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time,
    ROUND(
        100.0 * SUM(CASE WHEN delivery_status = 'On Time'
        THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS on_time_rate
FROM dbo.delivery_orders_clean
WHERE delivery_status IN ('On Time', 'Delayed')
GROUP BY store_id
ORDER BY on_time_rate DESC;

-- 10. Area-wise delivery performance

SELECT
    customer_area,
    COUNT(*) AS completed_orders,
    ROUND(AVG(distance_km), 2) AS avg_distance,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time,
    ROUND(
        100.0 * SUM(CASE WHEN delivery_status = 'Delayed'
        THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS delayed_rate
FROM dbo.delivery_orders_clean
WHERE delivery_status IN ('On Time', 'Delayed')
GROUP BY customer_area
ORDER BY delayed_rate DESC;

-- 11. Distance category analysis

SELECT
    CASE
        WHEN distance_km <= 3 THEN 'Short Distance'
        WHEN distance_km <= 6 THEN 'Medium Distance'
        ELSE 'Long Distance'
    END AS distance_category,

    COUNT(*) AS completed_orders,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time,
    ROUND(
        100.0 * SUM(CASE WHEN delivery_status = 'Delayed'
        THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS delayed_rate

FROM dbo.delivery_orders_clean
WHERE delivery_status IN ('On Time', 'Delayed')

GROUP BY
    CASE
        WHEN distance_km <= 3 THEN 'Short Distance'
        WHEN distance_km <= 6 THEN 'Medium Distance'
        ELSE 'Long Distance'
    END

ORDER BY delayed_rate DESC;

-- 12.-- 12. Preparation time analysis

SELECT
    CASE
        WHEN prep_time_min <= 10 THEN 'Fast'
        WHEN prep_time_min <= 15 THEN 'Moderate'
        ELSE 'Slow'
    END AS prep_category,

    COUNT(*) AS completed_orders,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time,
    ROUND(
        100.0 * SUM(CASE WHEN delivery_status = 'Delayed'
        THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS delayed_rate

FROM dbo.delivery_orders_clean
WHERE delivery_status IN ('On Time', 'Delayed')

GROUP BY
    CASE
        WHEN prep_time_min <= 10 THEN 'Fast'
        WHEN prep_time_min <= 15 THEN 'Moderate'
        ELSE 'Slow'
    END

ORDER BY delayed_rate DESC;

SELECT
    CASE
        WHEN prep_time_min <= 10 THEN 'Fast'
        WHEN prep_time_min <= 15 THEN 'Moderate'
        ELSE 'Slow'
    END AS prep_category,

    COUNT(*) AS completed_orders,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time,
    ROUND(
        100.0 * SUM(CASE WHEN delivery_status = 'Delayed'
        THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS delayed_rate

FROM dbo.delivery_orders_clean
WHERE delivery_status IN ('On Time', 'Delayed')

GROUP BY
    CASE
        WHEN prep_time_min <= 10 THEN 'Fast'
        WHEN prep_time_min <= 15 THEN 'Moderate'
        ELSE 'Slow'
    END

ORDER BY delayed_rate DESC;

-- 13. Customer satisfaction analysis

SELECT
    delivery_status,
    COUNT(customer_rating) AS rated_orders,
    ROUND(AVG(customer_rating), 2) AS avg_rating,
    MIN(customer_rating) AS min_rating,
    MAX(customer_rating) AS max_rating
FROM dbo.delivery_orders_clean
WHERE delivery_status IN ('On Time', 'Delayed')
GROUP BY delivery_status;

-- 14. Monthly order trends

SELECT
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    COUNT(*) AS total_orders,
    SUM(order_value) AS total_order_value
FROM dbo.delivery_orders_clean
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY order_year, order_month;


-- 15. Hourly order demand

SELECT
    DATEPART(HOUR, order_time) AS order_hour,
    COUNT(*) AS total_orders
FROM dbo.delivery_orders_clean
GROUP BY DATEPART(HOUR, order_time)
ORDER BY total_orders DESC;

-- 16. Day-of-week performance

SELECT
    day_of_week,
    COUNT(*) AS completed_orders,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time,
    ROUND(
        100.0 * SUM(CASE WHEN delivery_status = 'On Time'
        THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS on_time_rate
FROM dbo.delivery_orders_clean
WHERE delivery_status IN ('On Time', 'Delayed')
GROUP BY day_of_week
ORDER BY on_time_rate DESC;

-- 17. Identify high-delay stores

SELECT
    store_id,
    COUNT(*) AS delayed_orders
FROM dbo.delivery_orders_clean
WHERE delivery_status = 'Delayed'
GROUP BY store_id
HAVING COUNT(*) > 3000
ORDER BY delayed_orders DESC;

-- 18. Store performance using CTE

;WITH store_performance AS
(
    SELECT
        store_id,
        COUNT(*) AS completed_orders,
        ROUND(
            100.0 * SUM(CASE WHEN delivery_status = 'On Time'
            THEN 1 ELSE 0 END) / COUNT(*), 2
        ) AS on_time_rate
    FROM dbo.delivery_orders_clean
    WHERE delivery_status IN ('On Time', 'Delayed')
    GROUP BY store_id
)

SELECT *
FROM store_performance
ORDER BY on_time_rate DESC;

-- 19. Rank stores by delivery performance

;WITH store_performance AS
(
    SELECT
        store_id,
        COUNT(*) AS completed_orders,
        100.0 * SUM(CASE WHEN delivery_status = 'On Time'
        THEN 1 ELSE 0 END) / COUNT(*) AS on_time_rate
    FROM dbo.delivery_orders_clean
    WHERE delivery_status IN ('On Time', 'Delayed')
    GROUP BY store_id
)

SELECT
    store_id,
    completed_orders,
    ROUND(on_time_rate, 2) AS on_time_rate,
    DENSE_RANK() OVER (
        ORDER BY on_time_rate DESC
    ) AS performance_rank
FROM store_performance
ORDER BY performance_rank;

-- 20. Monthly running total of orders

;WITH monthly_orders AS
(
    SELECT
        YEAR(order_date) AS order_year,
        MONTH(order_date) AS order_month,
        COUNT(*) AS total_orders
    FROM dbo.delivery_orders_clean
    GROUP BY YEAR(order_date), MONTH(order_date)
)

SELECT
    order_year,
    order_month,
    total_orders,
    SUM(total_orders) OVER (
        ORDER BY order_year, order_month
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS cumulative_orders
FROM monthly_orders
ORDER BY order_year, order_month;

-- 12. Preparation time analysis

SELECT
    CASE
        WHEN prep_time_min <= 10 THEN 'Fast'
        WHEN prep_time_min <= 15 THEN 'Moderate'
        ELSE 'Slow'
    END AS prep_category,

    COUNT(*) AS completed_orders,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time,
    ROUND(
        100.0 * SUM(CASE WHEN delivery_status = 'Delayed'
        THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS delayed_rate

FROM dbo.delivery_orders_clean
WHERE delivery_status IN ('On Time', 'Delayed')

GROUP BY
    CASE
        WHEN prep_time_min <= 10 THEN 'Fast'
        WHEN prep_time_min <= 15 THEN 'Moderate'
        ELSE 'Slow'
    END

ORDER BY delayed_rate DESC;




-- Final dataset verification

SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(*) - COUNT(customer_rating) AS missing_ratings,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time,
    ROUND(AVG(prep_time_min), 2) AS avg_prep_time
FROM dbo.delivery_orders_clean;