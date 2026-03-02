SELECT *
FROM dbo.distribution_centers --dimension table

SELECT TOP 100 *
FROM dbo.events --hoạt động của người dùng trên trình duyệt, fact table

SELECT TOP 100 *
FROM dbo.inventory_events_new --hoạt động của sản phẩm trong kho, fact table

SELECT TOP 100 *
FROM dbo.orders --người dùng mua hàng, fact table

SELECT TOP 100 *
FROM dbo.order_items --những item trong cart mua hàng, dimension table

SELECT TOP 100 *
FROM dbo.products_new --thông tin về sản phẩm như giá, phân loại, nơi phân phối, dimension table

SELECT TOP 100* 
FROM dbo.users --thông tin người dùng, dimension table

--check null
SELECT
    SUM(CASE WHEN user_id IS NULL OR LOWER(user_id) IN ('null','na','') THEN 1 ELSE 0 END) AS user_id_null --1124527 nulls
    , SUM(CASE WHEN LOWER(session_id) IN ('null','na','') THEN 1 ELSE 0 END) AS session_id_null
    , SUM(CASE WHEN LOWER(created_at) IN ('null','na','') THEN 1 ELSE 0 END) AS created_at_null
    , SUM(CASE WHEN LOWER(ip_address) IN ('null','na','') THEN 1 ELSE 0 END) AS ip_address_null
    , SUM(CASE WHEN LOWER(city) IN ('null','na','') THEN 1 ELSE 0 END) AS city_null --22537 nulls
    , SUM(CASE WHEN LOWER([state]) IN ('null','na','') THEN 1 ELSE 0 END) AS state_null
    , SUM(CASE WHEN LOWER(postal_code) IN ('null','na','') THEN 1 ELSE 0 END) AS postal_code_null
    , SUM(CASE WHEN LOWER(browser) IN ('null','na','') THEN 1 ELSE 0 END) AS browser_null
    , SUM(CASE WHEN LOWER(traffic_source) IN ('null','na','') THEN 1 ELSE 0 END) AS traffic_source_null
    , SUM(CASE WHEN LOWER(uri) IN ('null','na','') THEN 1 ELSE 0 END) AS uri_null
    , SUM(CASE WHEN LOWER(event_type) IN ('null','na','') THEN 1 ELSE 0 END) AS event_type_null
FROM events

SELECT
    SUM(CASE WHEN LOWER(created_at) IN ('null','na','') THEN 1 ELSE 0 END) AS created_at_null
    , SUM(CASE WHEN sold_at IS NULL OR LOWER(sold_at) IN ('null','na','') THEN 1 ELSE 0 END) AS sold_at_null --307284 nulls
    , SUM(CASE WHEN LOWER(product_category) IN ('null','na','') THEN 1 ELSE 0 END) AS product_category_null
    , SUM(CASE WHEN LOWER(product_name) IN ('null','na','') THEN 1 ELSE 0 END) AS product_name_null
    , SUM(CASE WHEN LOWER(product_brand) IN ('null','na','') THEN 1 ELSE 0 END) AS product_brand_null
    , SUM(CASE WHEN LOWER(product_department) IN ('null','na','') THEN 1 ELSE 0 END) AS product_department_null
    , SUM(CASE WHEN LOWER(product_sku) IN ('null','na','') THEN 1 ELSE 0 END) AS product_sku_null
FROM inventory_events_new

SELECT
    SUM(CASE WHEN LOWER([status]) IN ('null','na','') THEN 1 ELSE 0 END) AS status_null
    , SUM(CASE WHEN LOWER(gender) IN ('null','na','') THEN 1 ELSE 0 END) AS gender_null
    , SUM(CASE WHEN LOWER(created_at) IN ('null','na','') THEN 1 ELSE 0 END) AS created_at_null
    , SUM(CASE WHEN returned_at IS NULL OR LOWER(returned_at) IN ('null','na','') THEN 1 ELSE 0 END) AS returned_at_null --112375 nulls
    , SUM(CASE WHEN shipped_at IS NULL OR LOWER(shipped_at) IN ('null','na','') THEN 1 ELSE 0 END) AS shipped_at_null --43360 nulls
    , SUM(CASE WHEN delivered_at IS NULL OR LOWER(delivered_at) IN ('null','na','') THEN 1 ELSE 0 END) AS delivered_at_null --80947 nulls
FROM orders

SELECT
    SUM(CASE WHEN LOWER([status]) IN ('null','na','') THEN 1 ELSE 0 END) AS status_null
    , SUM(CASE WHEN LOWER(created_at) IN ('null','na','') THEN 1 ELSE 0 END) AS created_at_null
    , SUM(CASE WHEN returned_at IS NULL OR LOWER(returned_at) IN ('null','na','') THEN 1 ELSE 0 END) AS returned_at_null --162821 nulls
    , SUM(CASE WHEN shipped_at IS NULL OR LOWER(shipped_at) IN ('null','na','') THEN 1 ELSE 0 END) AS shipped_at_null --62943 nulls
    , SUM(CASE WHEN delivered_at IS NULL OR LOWER(delivered_at) IN ('null','na','') THEN 1 ELSE 0 END) AS delivered_at_null --117399 nulls
FROM order_items

SELECT
    SUM(CASE WHEN LOWER(category) IN ('null','na','') THEN 1 ELSE 0 END) AS category_null
    , SUM(CASE WHEN LOWER([name]) IN ('null','na','') THEN 1 ELSE 0 END) AS name_null
    , SUM(CASE WHEN LOWER(brand) IN ('null','na','') THEN 1 ELSE 0 END) AS brand_null
    , SUM(CASE WHEN LOWER(department) IN ('null','na','') THEN 1 ELSE 0 END) AS department_null
    , SUM(CASE WHEN LOWER(sku) IN ('null','na','') THEN 1 ELSE 0 END) AS sku_null
FROM products_new

SELECT
    SUM(CASE WHEN LOWER(first_name) IN ('null','na','') THEN 1 ELSE 0 END) AS first_name_null
    , SUM(CASE WHEN LOWER(last_name) IN ('null','na','') THEN 1 ELSE 0 END) AS last_name_null
    , SUM(CASE WHEN LOWER(email) IN ('null','na','') THEN 1 ELSE 0 END) AS email_null
    , SUM(CASE WHEN LOWER(gender) IN ('null','na','') THEN 1 ELSE 0 END) AS gender_null
    , SUM(CASE WHEN LOWER(state) IN ('null','na','') THEN 1 ELSE 0 END) AS state_null
    , SUM(CASE WHEN LOWER(street_address) IN ('null','na','') THEN 1 ELSE 0 END) AS street_address_null
    , SUM(CASE WHEN LOWER(postal_code) IN ('null','na','') THEN 1 ELSE 0 END) AS postal_code_null
    , SUM(CASE WHEN LOWER(city) IN ('null','na','') THEN 1 ELSE 0 END) AS city_null --955 nulls
    , SUM(CASE WHEN LOWER(country) IN ('null','na','') THEN 1 ELSE 0 END) AS country_null
    , SUM(CASE WHEN LOWER(created_at) IN ('null','na','') THEN 1 ELSE 0 END) AS created_at_null
FROM users

--check distinct
SELECT
    COUNT(*)
    , sequence_number --từ 1 đến 13
FROM events
GROUP BY sequence_number

SELECT
    COUNT(*)
    , [browser] --Firefox, Safari, IE, Chrome, Other
FROM events
GROUP BY [browser]

SELECT
    COUNT(*)
    , traffic_source --YouTube, Facebook, Email, Adwords, Organic
FROM events
GROUP BY traffic_source

SELECT
    COUNT(*)
    , event_type --purchase, department, product, cancel, cart, home
FROM events
GROUP BY event_type

SELECT
    COUNT(*)
    , product_department --243227 Women, 244919	Men
FROM inventory_events_new
GROUP BY product_department

SELECT
    COUNT(*)
    , product_category --26 categories
FROM inventory_events_new
GROUP BY product_category

SELECT
    COUNT(*)
    , [status] --Complete, Returned, Processing, Cancelled, Shipped
FROM orders
GROUP BY [status]

SELECT DISTINCT
    SUBSTRING(email,CHARINDEX('@', email),20) --@example.org, @example.net, @example.com
FROM users

--check duplicate
SELECT
    COUNT(*)
    , id
    , user_id
FROM events
GROUP BY id, user_id
HAVING COUNT(*) > 1

SELECT
    COUNT(*)
    , id
    , product_id
FROM inventory_events_new
GROUP BY id, product_id
HAVING COUNT(*) > 1

SELECT
    COUNT(*)
    , order_id
    , user_id
FROM orders
GROUP BY order_id, user_id
HAVING COUNT(*) > 1

SELECT
    COUNT(*)
    , id 
    , order_id
    , user_id
    , product_id
FROM order_items
GROUP BY id, order_id, user_id, product_id
HAVING COUNT(*) > 1

SELECT
    COUNT(*)
    , id 
FROM products_new
GROUP BY id
HAVING COUNT(*) > 1

--check negative values
SELECT
    cost
    , product_retail_price
FROM inventory_events_new
WHERE cost < 0
OR product_retail_price < 0

SELECT
    cost
    , retail_price
FROM products_new
WHERE cost < 0
OR retail_price < 0

SELECT 
    age
FROM users
WHERE age < 0
--check data range constraint
SELECT
    latitude
FROM users
WHERE latitude > 90
OR latitude < -90

SELECT
    longitude
FROM users
WHERE longitude > 180
OR longitude < -180

--clean events done
GO
CREATE VIEW events_cleaned AS
SELECT 
    id
    ,user_id
    ,sequence_number
    ,session_id
    , CAST(CAST(REPLACE(created_at,' UTC','') AS datetime2) AS datetime) created_at
    , ip_address
    , CASE WHEN LOWER(city) IN ('null','na','') THEN 'unknown' ELSE city END AS city
    , [state]
    , postal_code
    , browser
    , traffic_source
    , uri
    , event_type
FROM events
GO

--clean inventory_events_new done
SELECT 
    id
    , product_id
    , CAST(CAST(REPLACE(created_at,' UTC','') AS datetime2) AS datetime) created_at
    , CAST(CAST(REPLACE(sold_at,' UTC','') AS datetime2) AS datetime) sold_at
    , CAST(ROUND(cost,2) AS DECIMAL(10,2)) cost
    , product_category
    , product_name
    , product_brand
    , CAST(ROUND(product_retail_price,2) AS DECIMAL(10,2)) product_retail_price
    , product_department
    , product_sku
    , product_distribution_center_id
FROM inventory_events_new

--clean orders done
SELECT 
    order_id
    , user_id
    , [status]
    , gender
    , CAST(CAST(REPLACE(created_at,' UTC','') AS datetime2) AS datetime) created_at
    , CAST(CAST(REPLACE(returned_at,' UTC','') AS datetime2) AS datetime) returned_at 
    , CAST(CAST(REPLACE(shipped_at,' UTC','') AS datetime2) AS datetime) shipped_at
    , CAST(CAST(REPLACE(delivered_at,' UTC','') AS datetime2) AS datetime) delivered_at
    , num_of_item
FROM orders

--clean order_items done
SELECT
    id
    , order_id
    , user_id
    , product_id
    , inventory_item_id
    , [status]
    , CAST(CAST(REPLACE(created_at,' UTC','') AS datetime2) AS datetime) created_at
    , CAST(CAST(REPLACE(returned_at,' UTC','') AS datetime2) AS datetime) returned_at 
    , CAST(CAST(REPLACE(shipped_at,' UTC','') AS datetime2) AS datetime) shipped_at
    , CAST(CAST(REPLACE(delivered_at,' UTC','') AS datetime2) AS datetime) delivered_at
    , CAST(ROUND(sale_price,2) AS DECIMAL(10,2)) sale_price
FROM order_items

--clean product done
GO
CREATE VIEW products_new_cleaned AS
SELECT
    id
    , CAST(ROUND(cost,2) AS DECIMAL(10,2)) cost
    , category
    , name
    , brand
    , CAST(ROUND(retail_price,2) AS DECIMAL(10,2)) retail_price
    , department
    , sku
    , distribution_center_id
FROM products_new

--clean user done
GO
CREATE VIEW users_cleaned AS
SELECT
    id
    , CONCAT(first_name,' ',last_name) full_name
    , email
    , CASE WHEN age < 20 THEN '0-19' WHEN age < 40 THEN '20-39' WHEN age < 60 THEN '40-59' ELSE '60+' END AS age_group
    , gender
    , [state]
    , street_address
    , postal_code
    , city
    , country
    , latitude
    , longitude
    , traffic_source
    , CAST(CAST(REPLACE(created_at,' UTC','') AS datetime2) AS datetime) created_at
FROM users;
GO

--event cuối cùng là 2024-05-13 17:53:48.103
WITH CTE AS (SELECT 
    id
    ,user_id
    ,sequence_number
    ,session_id
    , CAST(CAST(REPLACE(created_at,' UTC','') AS datetime2) AS datetime) created_at
    , ip_address
    , CASE WHEN LOWER(city) IN ('null','na','') THEN 'unknown' ELSE city END AS city
    , [state]
    , postal_code
    , browser
    , traffic_source
    , uri
    , event_type
FROM events )
SELECT TOP 1 created_at
FROM CTE
ORDER BY created_at DESC
-------
WITH CTE AS (
    SELECT 
    CASE WHEN age < 20 THEN '0-19' WHEN age < 40 THEN '20-39' WHEN age < 60 THEN '40-59' ELSE '60+' END AS age_group,
    id 
    FROM users
)
SELECT 
    COUNT(CASE WHEN [status]= 'Cancelled' THEN 1 END)*100.00/COUNT(*),
    age_group
FROM orders
LEFT JOIN CTE ON orders.user_id = CTE.id
GROUP BY age_group;

SELECT 
    COUNT(CASE WHEN [status]= 'Cancelled' THEN 1 END)*100.00/COUNT(*),
    users.gender
FROM orders
LEFT JOIN users ON orders.user_id = users.id
GROUP BY users.gender;
------------------------
----------so sánh metrics tính đến t5/2024 so với cùng kỳ năm trước
WITH order_new AS ( --161.788939946125 %, order24: 33043, order23: 12622
    SELECT 
    order_id
    , user_id
    , [status]
    , gender
    , CAST(CAST(REPLACE(created_at,' UTC','') AS datetime2) AS datetime) created_at
    , CAST(CAST(REPLACE(returned_at,' UTC','') AS datetime2) AS datetime) returned_at 
    , CAST(CAST(REPLACE(shipped_at,' UTC','') AS datetime2) AS datetime) shipped_at
    , CAST(CAST(REPLACE(delivered_at,' UTC','') AS datetime2) AS datetime) delivered_at
    , num_of_item
FROM orders
)
,ord_2024 AS (
    SELECT COUNT(order_id) order_24
    FROM order_new
    WHERE created_at >= '2024-01-01'
    AND created_at <  '2024-05-14'
)
,ord_2023 AS (
    SELECT COUNT(order_id) order_23
    FROM order_new
    WHERE created_at >= '2023-01-01'
    AND created_at <  '2023-05-14'
)
SELECT (order_24 - order_23)*100.0/order_23
FROM ord_2023
JOIN ord_2024 ON 1=1;
----------
WITH user_new AS ( --34.655966711249, 24: 9061, 23:6729
    SELECT 
    id
    , CAST(CAST(REPLACE(created_at,' UTC','') AS datetime2) AS datetime) created_at
FROM users
)
,users_2024 AS (
    SELECT COUNT(id) total_24
    FROM user_new
    WHERE created_at >= '2024-01-01'
    AND created_at <  '2024-05-14'
)
,users_2023 AS (
    SELECT COUNT(id) total_23
    FROM user_new
    WHERE created_at >= '2023-01-01'
    AND created_at <  '2023-05-14'
)
SELECT (total_24 - total_23)*100.0/total_23
FROM users_2023
JOIN users_2024 ON 1=1
----------
WITH events_new AS ( --54.131108281223, 24: 81093, 23:52613
    SELECT 
    session_id
    , CAST(CAST(REPLACE(created_at,' UTC','') AS datetime2) AS datetime) created_at
FROM events
)
,ss_2024 AS (
    SELECT COUNT(DISTINCT session_id) total_24
    FROM events_new
    WHERE created_at >= '2024-01-01'
    AND created_at <  '2024-05-14'
)
,ss_2023 AS (
    SELECT COUNT(DISTINCT session_id) total_23
    FROM events_new
    WHERE created_at >= '2023-01-01'
    AND created_at <  '2023-05-14'
)
SELECT (total_24 - total_23)*100.0/total_23
FROM ss_2023
JOIN ss_2024 ON 1=1;
------------
WITH events_total_ord AS ( 
    SELECT 
    orders.order_id
    , CAST(CAST(REPLACE(orders.created_at,' UTC','') AS datetime2) AS datetime) created_at
    , traffic_source
FROM orders
LEFT JOIN users ON users.id = orders.user_id
)
,tt_2024 AS (
    SELECT 
        COUNT(DISTINCT order_id) total_24
        , traffic_source
    FROM events_total_ord
    WHERE created_at >= '2024-01-01'
    AND created_at <  '2024-05-14'
    GROUP BY traffic_source
)
,tt_2023 AS (
    SELECT 
        COUNT(DISTINCT order_id) total_23
        ,traffic_source
    FROM events_total_ord
    WHERE created_at >= '2023-01-01'
    AND created_at <  '2023-05-14'
    GROUP BY traffic_source
)
SELECT 
    total_23
    , total_24
    , (total_24 - total_23)*100.0/total_23 yoy_growth
    , tt_2023.traffic_source
FROM tt_2023
JOIN tt_2024 ON tt_2023.traffic_source = tt_2024.traffic_source;
--------------------------
------------phân tích 
--cart abandonment rate by city
WITH session_level AS (
    SELECT
        session_id,
        city,
        MAX(CASE WHEN event_type = 'cart' THEN 1 ELSE 0 END) AS has_cart,
        MAX(CASE WHEN event_type = 'purchase' THEN 1 ELSE 0 END) AS has_purchase
    FROM events_cleaned
    WHERE city <> 'unknown'
    GROUP BY session_id, city
),
city_volume AS (
    SELECT
        city,
        COUNT(*) AS cart_session_cnt
    FROM session_level
    WHERE has_cart = 1
    GROUP BY city
),
top_city AS (
    SELECT TOP 10
        city
    FROM city_volume
    ORDER BY cart_session_cnt DESC
)
SELECT
    s.city,
    COUNT(CASE WHEN s.has_cart = 1 THEN 1 END) AS cart_sessions,
    COUNT(CASE WHEN s.has_cart = 1 AND s.has_purchase = 0 THEN 1 END)
        AS abandoned_sessions,
    CAST(
        COUNT(CASE WHEN s.has_cart = 1 AND s.has_purchase = 0 THEN 1 END) * 1.0
        / NULLIF(COUNT(CASE WHEN s.has_cart = 1 THEN 1 END), 0)
        AS DECIMAL(10,4)
    ) AS cart_abandonment_rate
FROM session_level s
JOIN top_city t
    ON s.city = t.city
GROUP BY s.city
HAVING COUNT(CASE WHEN s.has_cart = 1 THEN 1 END) > 0
ORDER BY cart_abandonment_rate DESC;
--------------------
--cart abandonment rate by state
WITH session_level AS (
    SELECT
        session_id,
        state,
        MAX(CASE WHEN event_type = 'cart' THEN 1 ELSE 0 END) AS has_cart,
        MAX(CASE WHEN event_type = 'purchase' THEN 1 ELSE 0 END) AS has_purchase
    FROM events_cleaned
    WHERE state IS NOT NULL
    GROUP BY session_id, state
),
state_volume AS (
    SELECT
        state,
        COUNT(*) AS cart_session_cnt
    FROM session_level
    WHERE has_cart = 1
    GROUP BY state
),
top_state AS (
    SELECT TOP 10
        state
    FROM state_volume
    ORDER BY cart_session_cnt DESC
)
SELECT
    s.state,
    COUNT(CASE WHEN s.has_cart = 1 THEN 1 END) AS cart_sessions,
    COUNT(CASE WHEN s.has_cart = 1 AND s.has_purchase = 0 THEN 1 END)
        AS abandoned_sessions,
    CAST(
        COUNT(CASE WHEN s.has_cart = 1 AND s.has_purchase = 0 THEN 1 END) * 1.0
        / NULLIF(COUNT(CASE WHEN s.has_cart = 1 THEN 1 END), 0)
        AS DECIMAL(10,4)
    ) AS cart_abandonment_rate
FROM session_level s
JOIN top_state t
    ON s.state = t.state
GROUP BY s.state
ORDER BY cart_abandonment_rate DESC;



