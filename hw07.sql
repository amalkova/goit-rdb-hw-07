-- Extracting year, month, and day from the 'date' column in the 'orders'

SELECT
    id,
    `date`,
    YEAR(`date`)  AS year,
    MONTH(`date`) AS month,
    DAY(`date`)   AS day
FROM orders;

-- Adding one day to the 'date' column in the 'orders'
SELECT
    id,
    `date`,
    DATE_ADD(`date`, INTERVAL 1 DAY) AS date_plus_one_day
FROM orders;

-- Converting the 'date' column to a Unix timestamp in seconds
SELECT
    id,
    `date`,
    UNIX_TIMESTAMP(`date`) AS ts_seconds
FROM orders;

-- Counting orders between '1996-07-10 00:00:00' and '1996-10-08 00:00:00'
SELECT
    COUNT(*) AS orders_count
FROM orders
WHERE `date` BETWEEN '1996-07-10 00:00:00'
                 AND '1996-10-08 00:00:00';

-- Creating a JSON object for each order with 'id' and 'date'
SELECT
    id,
    `date`,
    JSON_OBJECT(
        'id',   id,
        'date', `date`
    ) AS order_json
FROM orders;