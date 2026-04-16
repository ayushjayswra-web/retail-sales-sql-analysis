-- ================================
-- DATABASE CREATION
-- ================================
CREATE DATABASE retails;

USE retails;

-- ================================
-- TABLE CREATION
-- ================================
CREATE TABLE retail_sales (
    transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(15),
    age INT,
    category VARCHAR(20),
    quantity INT,
    price_per_unit FLOAT,
    cogs INT,
    total_sale FLOAT
);

-- ================================
-- DATA CHECKING
-- ================================
SELECT * FROM retail_sales;

SELECT COUNT(*) AS total_rows FROM retail_sales;

SELECT DISTINCT customer_id FROM retail_sales;

SELECT DISTINCT category FROM retail_sales;

-- ================================
-- NULL VALUE CHECK
-- ================================
SELECT *
FROM retail_sales
WHERE transactions_id IS NULL 
   OR sale_date IS NULL 
   OR sale_time IS NULL 
   OR customer_id IS NULL 
   OR gender IS NULL 
   OR age IS NULL 
   OR category IS NULL 
   OR quantity IS NULL 
   OR price_per_unit IS NULL 
   OR cogs IS NULL  
   OR total_sale IS NULL;

-- ================================
-- DELETE NULL VALUES
-- ================================
DELETE FROM retail_sales
WHERE transactions_id IS NULL 
   OR sale_date IS NULL 
   OR sale_time IS NULL 
   OR customer_id IS NULL 
   OR gender IS NULL 
   OR age IS NULL 
   OR category IS NULL 
   OR quantity IS NULL 
   OR price_per_unit IS NULL 
   OR cogs IS NULL  
   OR total_sale IS NULL;

-- VERIFY CLEAN DATA
SELECT COUNT(*) AS cleaned_rows FROM retail_sales;

-- ================================
-- DATA ANALYSIS
-- ================================

-- Q1: Sales on specific date
SELECT *
FROM retail_sales
WHERE sale_date = '2023-11-06';

-- Q2: Clothing transactions with quantity >= 4 in Nov 2023
SELECT sale_date, category
FROM retail_sales
WHERE category = 'Clothing'
  AND DATE_FORMAT(sale_date, '%Y-%m') = '2023-11'
  AND quantity >= 4;

-- Q3: Total sales per category
SELECT category, ROUND(SUM(total_sale), 2) AS net_sale
FROM retail_sales
GROUP BY category;

-- Q4: Average age of customers (Clothing category)
SELECT ROUND(AVG(age)) AS avg_age
FROM retail_sales
WHERE category = 'Clothing';

-- Q5: Transactions with total_sale > 1000
SELECT transactions_id, total_sale AS net_sales
FROM retail_sales
WHERE total_sale > 1000;

-- Q6: Total transactions by gender in each category
SELECT category, gender, COUNT(*) AS total_transactions
FROM retail_sales
GROUP BY category, gender
ORDER BY category;

-- Q7: Best selling month in each year
SELECT *
FROM (
    SELECT 
        EXTRACT(YEAR FROM sale_date) AS year,
        EXTRACT(MONTH FROM sale_date) AS month,
        SUM(total_sale) AS total_sales,
        RANK() OVER (
            PARTITION BY EXTRACT(YEAR FROM sale_date)
            ORDER BY SUM(total_sale) DESC
        ) AS rank_no
    FROM retail_sales
    GROUP BY year, month
) ranked_data
WHERE rank_no = 1;

-- Q8: Top 5 customers by total sales
SELECT customer_id, ROUND(SUM(total_sale)) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;

-- Q9: Unique customers per category
SELECT category, COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales
GROUP BY category;

-- Q10: Orders by shift (Morning, Afternoon, Evening)
SELECT 
    CASE 
        WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
    COUNT(*) AS total_orders
FROM retail_sales
GROUP BY shift;