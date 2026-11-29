-- ============================================================
-- PROJECT: RETAIL SALES ANALYSIS
-- DATABASE: PostgreSQL
-- ============================================================

-- ============================================================
-- 1. TABLE CREATION
-- ============================================================

DROP TABLE IF EXISTS retail_sales;

CREATE TABLE retail_sales
(
    transaction_id   INT PRIMARY KEY,
    sale_date        DATE,
    sale_time        TIME,
    customer_id      INT,
    gender           VARCHAR(15),
    age              INT,
    category          VARCHAR(15),
    price_per_unit    FLOAT,
    quantity          INT,
    cogs              FLOAT,
    total_sales       FLOAT
);

-- ============================================================
-- 2. DATA EXPLORATION
-- ============================================================

-- View all records in the dataset

SELECT *
FROM retail_sales;


-- ============================================================
-- 3. DATA QUALITY CHECK: IDENTIFY NULL VALUES
-- ============================================================

SELECT *
FROM retail_sales
WHERE transaction_id IS NULL
    OR sale_date IS NULL
    OR sale_time IS NULL
    OR customer_id IS NULL
    OR gender IS NULL
    OR age IS NULL
    OR category IS NULL
    OR price_per_unit IS NULL
    OR quantity IS NULL
    OR cogs IS NULL
    OR total_sales IS NULL;


-- ============================================================
-- 4. DATA CLEANING: REMOVE RECORDS WITH NULL VALUES
-- ============================================================

-- Run this DELETE statement only if you want to remove
-- records containing NULL values from the dataset.

-- DELETE FROM retail_sales
-- WHERE transaction_id IS NULL
--     OR sale_date IS NULL
--     OR sale_time IS NULL
--     OR customer_id IS NULL
--     OR gender IS NULL
--     OR age IS NULL
--     OR category IS NULL
--     OR price_per_unit IS NULL
--     OR quantity IS NULL
--     OR cogs IS NULL
--     OR total_sales IS NULL;


-- ============================================================
-- 5. DATA CLEANING: STANDARDIZE GENDER VALUES
-- ============================================================

-- Check distinct gender values

SELECT DISTINCT gender
FROM retail_sales;


-- Replace 'M' with 'Male'

UPDATE retail_sales
SET gender = 'Male'
WHERE gender = 'M';


-- Replace 'F' with 'Female'

UPDATE retail_sales
SET gender = 'Female'
WHERE gender = 'F';


-- Verify updated gender values

SELECT DISTINCT gender
FROM retail_sales;


-- ============================================================
-- BUSINESS ANALYSIS
-- ============================================================


-- ============================================================
-- Q1. RETRIEVE ALL SALES MADE ON NOVEMBER 5, 2022
-- ============================================================

SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';


-- ============================================================
-- Q2. RETRIEVE CLOTHING TRANSACTIONS
-- WHERE QUANTITY SOLD IS GREATER THAN 2
-- DURING NOVEMBER 2022
-- ============================================================

SELECT *
FROM retail_sales
WHERE category = 'Clothing'
    AND quantity > 2
    AND sale_date >= '2022-11-01'
    AND sale_date < '2022-12-01';


-- ============================================================
-- Q3. CALCULATE TOTAL SALES REVENUE AND TRANSACTIONS
-- FOR EACH PRODUCT CATEGORY
-- ============================================================

SELECT
    category,
    SUM(total_sales) AS sales_revenue,
    COUNT(*) AS total_transactions
FROM retail_sales
GROUP BY category;


-- ============================================================
-- Q4. CALCULATE THE AVERAGE AGE OF CUSTOMERS
-- WHO PURCHASED PRODUCTS FROM THE BEAUTY CATEGORY
-- ============================================================

SELECT
    ROUND(AVG(age), 0) AS average_age
FROM retail_sales
WHERE category = 'Beauty';


-- ============================================================
-- Q5. RETRIEVE TRANSACTIONS WHERE TOTAL SALES EXCEEDED 1000
-- ============================================================

SELECT *
FROM retail_sales
WHERE total_sales > 1000;


-- ============================================================
-- Q6. CALCULATE TOTAL TRANSACTIONS BY GENDER
-- FOR EACH PRODUCT CATEGORY
-- ============================================================

SELECT
    category,
    gender,
    COUNT(transaction_id) AS total_transactions
FROM retail_sales
GROUP BY category, gender
ORDER BY category;


-- ============================================================
-- Q7. CALCULATE MONTHLY SALES FOR EACH YEAR
-- AND IDENTIFY THE BEST-SELLING MONTH
-- ============================================================

WITH monthly_sales AS
(
    SELECT
        EXTRACT(YEAR FROM sale_date) AS year_sale,
        EXTRACT(MONTH FROM sale_date) AS month_sale,
        SUM(total_sales) AS total_sales,

        RANK() OVER
        (
            PARTITION BY EXTRACT(YEAR FROM sale_date)
            ORDER BY SUM(total_sales) DESC
        ) AS sales_rank

    FROM retail_sales
    GROUP BY
        EXTRACT(YEAR FROM sale_date),
        EXTRACT(MONTH FROM sale_date)
)

SELECT *
FROM monthly_sales
WHERE sales_rank = 1
ORDER BY year_sale;


-- ============================================================
-- Q8. IDENTIFY THE TOP 5 CUSTOMERS
-- BASED ON THEIR TOTAL SALES
-- ============================================================

WITH high_sale_customers AS
(
    SELECT
        customer_id,
        SUM(total_sales) AS total_sale,

        RANK() OVER
        (
            ORDER BY SUM(total_sales) DESC
        ) AS sales_rank

    FROM retail_sales
    GROUP BY customer_id
)

SELECT *
FROM high_sale_customers
WHERE sales_rank <= 5
ORDER BY sales_rank;


-- ============================================================
-- Q9. CALCULATE THE NUMBER OF UNIQUE CUSTOMERS
-- WHO PURCHASED PRODUCTS FROM EACH CATEGORY
-- ============================================================

SELECT
    category,
    COUNT(DISTINCT customer_id) AS total_customers
FROM retail_sales
GROUP BY category
ORDER BY total_customers DESC;


-- ============================================================
-- Q10. CATEGORIZE TRANSACTIONS BY SALES SHIFT
-- AND COUNT THE NUMBER OF TRANSACTIONS IN EACH SHIFT
--
-- MORNING:   Before 12:00 PM
-- AFTERNOON: 12:00 PM to before 6:00 PM
-- EVENING:   6:00 PM onward
-- ============================================================

SELECT
    CASE
        WHEN sale_time < '12:00:00'
            THEN 'Morning'

        WHEN sale_time < '18:00:00'
            THEN 'Afternoon'

        ELSE 'Evening'
    END AS shift,

    COUNT(*) AS total_transactions

FROM retail_sales
GROUP BY shift
ORDER BY shift;


-- ============================================================
-- END OF RETAIL SALES ANALYSIS
-- ============================================================
