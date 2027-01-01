create database day11;
use day11;

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    signup_date DATE
);
INSERT INTO users (user_id, signup_date)
VALUES
(101, '2026-01-05'),
(102, '2026-01-10'),
(103, '2026-02-01'),
(104, '2026-02-15'),
(105, '2026-03-01');

CREATE TABLE user_activity (
    user_id INT,
    activity_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
INSERT INTO user_activity (user_id, activity_date)
VALUES
(101, '2026-01-05'),
(101, '2026-01-06'),
(101, '2026-01-07'),
(102, '2026-01-10'),
(102, '2026-01-12'),
(103, '2026-02-01'),
(103, '2026-02-02'),
(104, '2026-02-15');

CREATE TABLE events (
    user_id INT,
    event_name VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
INSERT INTO events (user_id, event_name)
VALUES
(101, 'visit'),
(101, 'product_view'),
(101, 'add_to_cart'),
(101, 'purchase'),
(102, 'visit'),
(102, 'product_view'),
(103, 'visit');

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    email VARCHAR(100)
);
INSERT INTO customers (customer_id, email)
VALUES
(1, 'a@gmail.com'),
(2, 'b@gmail.com'),
(3, 'a@gmail.com'),
(4, 'c@gmail.com'),
(5, 'b@gmail.com');

SELECT * FROM users;
SELECT * FROM user_activity;
SELECT * FROM events;
SELECT * FROM customers;

-- Practicals:
-- 1. Find users who returned the day after their first signup date.
SELECT DISTINCT
    u.user_id,
    u.signup_date,
    a.activity_date
FROM users u
JOIN user_activity a
ON u.user_id = a.user_id
WHERE a.activity_date = DATE_ADD(u.signup_date, INTERVAL 1 DAY);

-- 2. Calculate the number of active users for each signup cohort and activity month.
SELECT
    DATE_FORMAT(u.signup_date, '%Y-%m') AS signup_cohort,
    DATE_FORMAT(a.activity_date, '%Y-%m') AS activity_month,
    COUNT(DISTINCT a.user_id) AS active_users
FROM users u
JOIN user_activity a
ON u.user_id = a.user_id
GROUP BY
    DATE_FORMAT(u.signup_date, '%Y-%m'),
    DATE_FORMAT(a.activity_date, '%Y-%m')
ORDER BY signup_cohort, activity_month;

-- 3. Calculate the number of users at each funnel stage.
SELECT
    event_name,
    COUNT(DISTINCT user_id) AS total_users
FROM events
GROUP BY event_name
ORDER BY
    CASE event_name
        WHEN 'visit' THEN 1
        WHEN 'product_view' THEN 2
        WHEN 'add_to_cart' THEN 3
        WHEN 'purchase' THEN 4
    END;
    
    -- 4. Calculate the conversion percentage from visit to purchase.
    SELECT
    ROUND(
        COUNT(DISTINCT CASE
            WHEN event_name = 'purchase' THEN user_id
        END) * 100.0
        /
        COUNT(DISTINCT CASE
            WHEN event_name = 'visit' THEN user_id
        END),
        2
    ) AS conversion_percentage
FROM events;

-- 5. Identify duplicate email addresses and their occurrence counts.
SELECT
    email,
    COUNT(*) AS occurrence_count
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;

-- 6. Use ROW_NUMBER() to identify duplicate customer records.
WITH duplicate_customers AS (
    SELECT
        customer_id,
        email,
        ROW_NUMBER() OVER (
            PARTITION BY email
            ORDER BY customer_id
        ) AS row_num
    FROM customers
)
SELECT *
FROM duplicate_customers
WHERE row_num > 1;

-- 7. Use LAG() to identify missing dates between consecutive activity records.
WITH activity_dates AS (
    SELECT
        user_id,
        activity_date,
        LAG(activity_date) OVER (
            PARTITION BY user_id
            ORDER BY activity_date
        ) AS previous_date
    FROM user_activity
)
SELECT
    user_id,
    previous_date,
    activity_date
FROM activity_dates
WHERE DATEDIFF(activity_date, previous_date) > 1;

-- 8. Find users who performed activities on at least three consecutive days.
WITH activity_groups AS (
    SELECT
        user_id,
        activity_date,
        DATE_SUB(
            activity_date,
            INTERVAL ROW_NUMBER() OVER (
                PARTITION BY user_id
                ORDER BY activity_date
            ) DAY
        ) AS date_group
    FROM user_activity
),
consecutive_days AS (
    SELECT
        user_id,
        COUNT(*) AS consecutive_days
    FROM activity_groups
    GROUP BY user_id, date_group
    HAVING COUNT(*) >= 3
)
SELECT
    user_id,
    MAX(consecutive_days) AS consecutive_days
FROM consecutive_days
GROUP BY user_id;
