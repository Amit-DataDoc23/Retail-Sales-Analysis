# Retail Sales Analysis using SQL

An end-to-end SQL project built on **PostgreSQL**. It covers table design, data cleaning, and 35 business questions that move from basic exploration to segmentation and profitability analysis.

## Project Animated view
![Demo](https://github.com/Amit-DataDoc23/Retail-Sales-Analysis/blob/9f7cb9cb9c219b711853b5b43b14e7ce4943dc76/Retail_Sales_Analysis_Animated_View.gif)
---

## Table of Contents

- [Project Overview](#project-overview)
- [Objectives](#objectives)
- [Dataset](#dataset)
- [Project Structure](#project-structure)
- [Data Preparation](#data-preparation)
- [Business Questions](#business-questions)
- [Sample Queries](#sample-queries)
- [Key Findings](#key-findings)
- [SQL Concepts Used](#sql-concepts-used)
- [Author](#author)
---

## Project Overview

This project analyses retail transaction data to answer common business questions about revenue, profit, customer behaviour and sales patterns. The whole workflow is written in SQL, from creating the database table to producing a summary report.

## Objectives

- Design a table and load retail sales data into PostgreSQL
- Clean the data by handling null values and checking for duplicates
- Explore and filter the data to understand its structure
- Measure revenue, profit and customer value by category
- Segment transactions by value, customer age, time of day and order size
- Answer 35 structured business questions with reusable SQL

## Dataset

The table `retail_sales` contains **2,000 raw records**. After cleaning, **1,987 records** remain, covering January 2022 to December 2023 across three categories: Electronics, Beauty and Clothing.
Source: SkillCourse

| Column | Data Type | Description |
|---|---|---|
| `transactions_id` | INT (Primary Key) | Unique transaction identifier |
| `sale_date` | DATE | Date of sale |
| `sale_time` | TIME | Time of sale |
| `customer_id` | INT | Customer identifier |
| `gender` | VARCHAR(15) | Customer gender |
| `age` | INT | Customer age |
| `category` | VARCHAR(50) | Product category |
| `quantity` | INT | Units sold in the transaction |
| `price_per_unit` | NUMERIC(10,2) | Price of one unit |
| `cogs` | NUMERIC(10,2) | Cost of goods sold |
| `total_sale` | NUMERIC(10,2) | Total revenue for the transaction |

Profit is calculated as `total_sale - cogs`.

## Project Structure

```
retail-sales-analysis/
|-- Retail_Sales_Analysis.sql      # Full SQL script
|-- README.md                      # Project documentation
```

The script runs in this order:

1. Table creation and validation
2. Data cleaning
3. Basic KPI queries
4. Level 1: Basic data exploration (Q1-Q8)
5. Level 2: Filtering and sorting (Q9-Q14)
6. Level 3: Aggregation and analysis (Q15-Q20)
7. Level 4: CASE WHEN and business analysis (Q21-Q25)
8. Bonus business analysis (Q26-Q35)

## Data Preparation

### 1. Create the table

```sql
DROP TABLE IF EXISTS retail_sales;
CREATE TABLE IF NOT EXISTS retail_sales
(
    transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(15),
    age INT,
    category VARCHAR(50),
    quantity INT,
    price_per_unit NUMERIC(10,2),
    cogs NUMERIC(10,2),
    total_sale NUMERIC(10,2)
);
```

### 2. Validate the structure

```sql
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'retail_sales';
```

### 3. Check and remove null values

```sql
-- Count rows containing a null in any column
SELECT COUNT(*) AS total_null_values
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

-- Remove them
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
```

The cleaning step removed 13 rows, leaving 1,987.

### 4. Check for duplicates

```sql
SELECT transactions_id, COUNT(*) AS duplicate_value
FROM retail_sales
GROUP BY transactions_id
HAVING COUNT(*) > 1;
```

No duplicate transaction IDs were found.

## Business Questions

| Level | Focus | Questions |
|---|---|---|
| Level 1 | Basic data exploration | Q1-Q8 |
| Level 2 | Filtering and sorting | Q9-Q14 |
| Level 3 | Aggregation and analysis | Q15-Q20 |
| Level 4 | CASE WHEN and business analysis | Q21-Q25 |
| Bonus | HAVING, date functions, subqueries, summary | Q26-Q35 |

## Sample Queries

### Total revenue by category

```sql
SELECT category,
       SUM(total_sale) AS total_revenue
FROM retail_sales
GROUP BY category
ORDER BY total_revenue DESC;
```

### Total and average profit by category

```sql
SELECT category,
       SUM(total_sale - cogs)          AS total_profit,
       ROUND(AVG(total_sale - cogs),2) AS average_profit
FROM retail_sales
GROUP BY category
ORDER BY total_profit DESC;
```

### Top 5 customers by total spending

```sql
SELECT customer_id,
       SUM(total_sale) AS total_spending
FROM retail_sales
GROUP BY customer_id
ORDER BY total_spending DESC
LIMIT 5;
```

### Categorise transactions by value

```sql
SELECT transactions_id,
       total_sale,
       CASE
           WHEN total_sale >= 1000 THEN 'High'
           WHEN total_sale >= 500  THEN 'Medium'
           ELSE 'Low'
       END AS transaction_category
FROM retail_sales;
```

### Sales by age group

```sql
SELECT CASE
           WHEN age < 30 THEN 'Young'
           WHEN age BETWEEN 30 AND 50 THEN 'Adult'
           ELSE 'Senior'
       END AS age_group,
       SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY age_group
ORDER BY total_sales DESC;
```

### Sales by time of day

```sql
SELECT CASE
           WHEN sale_time < '12:00:00' THEN 'Morning'
           WHEN sale_time < '17:00:00' THEN 'Afternoon'
           ELSE 'Evening'
       END AS time_of_day,
       SUM(total_sale) AS sales_generated
FROM retail_sales
GROUP BY time_of_day
ORDER BY sales_generated DESC;
```

### Customers with total spending above 5,000

```sql
SELECT customer_id,
       SUM(total_sale) AS total_spending
FROM retail_sales
GROUP BY customer_id
HAVING SUM(total_sale) > 5000
ORDER BY total_spending DESC;
```

### Monthly sales performance

```sql
SELECT TO_CHAR(sale_date, 'Month') AS month_name,
       SUM(total_sale)             AS total_sales
FROM retail_sales
GROUP BY month_name
ORDER BY MIN(sale_date);
```

### Transactions with above-average profit

```sql
SELECT transactions_id,
       category,
       total_sale,
       cogs,
       total_sale - cogs AS profit
FROM retail_sales
WHERE (total_sale - cogs) > (SELECT AVG(total_sale - cogs) FROM retail_sales)
ORDER BY profit DESC;
```

### Complete sales summary

```sql
SELECT COUNT(*)                     AS total_transactions,
       COUNT(DISTINCT customer_id)  AS unique_customers,
       SUM(quantity)                AS total_quantity,
       SUM(total_sale)              AS total_revenue,
       SUM(total_sale - cogs)       AS total_profit,
       ROUND(AVG(total_sale),2)     AS average_sale
FROM retail_sales;
```

## Key Findings

- The cleaned dataset holds 1,987 transactions from 155 unique customers, with total revenue of 908,230.
- Electronics has the highest revenue, followed closely by Clothing.
- Clothing has the highest total profit and the most units sold.
- Adults aged 30 to 50 form the highest-selling age group.
- Evening is the strongest time of day for revenue.
- Revenue in 2023 was slightly higher than in 2022.
- No order contains five or more items, so the "Large Order" segment is empty.

## SQL Concepts Used

- **Data definition:** `CREATE`, `ALTER`, `DROP`, `information_schema`
- **Data cleaning:** `IS NULL` filters, `DELETE`, duplicate detection with `GROUP BY` and `HAVING`
- **Filtering and sorting:** `WHERE`, `BETWEEN`, `ORDER BY`, `LIMIT`
- **Aggregation:** `SUM`, `AVG`, `COUNT`, `COUNT(DISTINCT ...)`, `MIN`, `MAX`, `ROUND`
- **Conditional logic:** `CASE WHEN` for segmentation
- **Date functions:** `EXTRACT`, `TO_CHAR`
- **Subqueries:** scalar subquery for above-average comparisons


## Author

**Amit Mohan Srivastav**
Connect on [LinkedIn](https://www.linkedin.com/in/amit-mohan-srivastav/) | [Portfolio](https://amit-mohan-srivastav.lovable.app/#home)
