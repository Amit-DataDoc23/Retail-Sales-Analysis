-- Project :-Retail Sales Analysis
-- Project Execution:
-- Database Creation i:e Retail_Sales_db
-- Table Creation


Drop table if exists retails_sales;
create table  if not exists retails_sales
(
	transactions_id int primary key,
	sale_date date,
	sale_time time,
	customer_id int,
	gender varchar(15),
	age int,
	category varchar(50),
	quantiy int,
	price_per_unit numeric(10,2),
	cogs numeric(10,2),
	total_sale numeric(10,2)
);                                   -- table structue created 

 
-- Calling created table

select * from retails_sales;
select count(*) as total_records from retails_sales;      -- 2000

-- Renaming table & column names

alter table retails_sales
rename to retail_sales;

select * from retail_sales;    -- validated

alter table retail_sales
rename column quantiy to quantity;   -- validated


--Validating records

select count(*) as total_records from retail_sales;      -- 2000

-- Validating table structure

select 
	column_name, 
	data_type
from information_schema.columns
where table_name = 'retail_sales';

-- Validating category

select distinct category
from retail_sales;             -- 3 "Electronics , Beauty ,Clothing"

--Validating  date range

select
	min(sale_date) as First_sale_date,
	max(sale_date) as last_sale_date
from retail_sales;                     -- 2 Years 

-------------------------------------------------------------------

-- Data Cleaning Steps:

select * from retail_sales;

-- Validating if table has null values

select * from retail_sales
where
    transactions_id is null
	or sale_date is null
	or sale_time is null
	or customer_id is null
    or gender is null
	or age is null
	or category is null
	or quantity is null
	or price_per_unit is null
	or cogs is null
	or total_sale is null;          -- rows extracted

--  Validating total nulls

select count(*)as total_null_values from retail_sales
where
    transactions_id is null
	or sale_date is null
	or sale_time is null
	or customer_id is null
    or gender is null
	or age is null
	or category is null
	or quantity is null
	or price_per_unit is null
	or cogs is null
	or total_sale is null;        -- 13

-- Removing  nulls

delete from retail_sales
where
    transactions_id is null
	or sale_date is null
	or sale_time is null
	or customer_id is null
    or gender is null
	or age is null
	or category is null
	or quantity is null
	or price_per_unit is null
	or cogs is null
	or total_sale is null;


-- Validating rows count after removing null

Select * from retail_sales   
Select count(*) as no_of_rows 
from retail_sales;               --1987

-- Check for duplicates

select 
	transactions_id ,
	count(*) as duplicate_value
from retail_sales
group by transactions_id
having count(*)>1;           -- No duplicates

---------------------------------------------------------
-- Basic Queries:
-- 1. Find Total Transactions

select count(*) as Total_Transactions
from retail_sales;                          -- 1987

-- 2. Find Total Revenue

select sum(total_sale) as Total_Revenue
from retail_sales;                          -- 908230.00


-- 3. Find Total Unique Customers


select  count(distinct(customer_id)) as Unique_Customer
from  retail_sales;                              -- 155

-- 4. Find Total Quantity Sold

select sum(quantity) as Total_Quantity_Sold
from retail_sales;                               -- 4995

-- 5. Find Highest and Lowest Transaction

select 
	max(total_sale) as Highest_Transaction,
	min(total_sale) as Lowest_Transaction
from retail_sales;                               -- 2000 & 25

-------------------------------------------------------------
-------------------------------------------------------------

-- 35 BUSINESS QUESTIONS


-- LEVEL 1: BASIC DATA EXPLORATION

-- Question 1: Retrieve all records

select * from retail_sales;

-- Question 2: Find the total number of transactions

select count(*) as Total_Transactions
from retail_sales;                         -- 1987

-- Question 3: Find all unique product categories

select distinct category
from retail_sales;                         -- 3 

-- Question 4: Find the total number of unique customers

select  count(distinct(customer_id)) as Unique_Customer
from  retail_sales;                                       -- 155

-- Question 5: Find the minimum and maximum customer age

select 
	min(age)as Minimun_Age_of_Customer,
	max(age)as Maximum_Age_of_Customer
from retail_sales;                                       -- 18 & 64

-- Question 6: Find the first and last sale date

select
	min(sale_date) as First_Sale_Date,
	max(sale_date) as last_Sale_Date
from retail_sales;                                      -- "2022-01-01"	"2023-12-31"

-- Question 7: Find the highest transaction amount

select
max(total_sale) as Highest_Transaction_Amount
from retail_sales;                                      -- 2000

-- Question 8: Find the lowest transaction amount

select
min(total_sale) as Lowest_Transaction_Amount
from retail_sales;                                      --25

-------------------------------------------------------------------------------------

-- LEVEL 2: FILTERING AND SORTING

-- Question 9: Find all transactions from the Beauty category

select * from retail_sales 
where category = 'Beauty';                              -- 611 rows ( case sensitive)

-- Question 10: Find customers older than 40

select * from retail_sales 
where age > 40;                                         -- 1059 rows

-- Question 11: Find transactions where total sale is greater than 1,000

select * from retail_sales 
where total_sale > 1000;                                 -- 306 Rows

-- Question 12: Find transactions between two specific dates (2022-11-01 to 2022-11-30)

select * from retail_sales 
where sale_date between '2022-11-01' and '2022-11-30';    -- 109 rows

-- Question 13: Find the top 10 highest-value transactions

select * from retail_sales
order by total_sale desc
limit 10;

-- Question 14: Find transactions where customers purchased more than 3 items

select * from retail_sales
where quantity >3;                                         -- 523 rows

-----------------------------------------------------------------------------------------------
-- LEVEL 3: AGGREGATION AND ANALYSIS


-- Question 15: Find the total revenue

select sum(total_sale) as Total_Revenue
from retail_sales;                                        --908230.00

-- Question 16: Find total revenue by category

select 
	category,
	sum(total_sale) as Total_Revenue
	from retail_sales
group by category;                                       --Electronics:-311445.00,Clothing:-309995.00,Beauty:-286790.00 

-- Question 17: Find the number of transactions by gender

select 
	gender,
	count(transactions_id) as No_of_Transactions
	from retail_sales
group by gender;                                         -- "Female" 1012 : "Male" 975

-- Question 18: Find the average sale amount by category

select 
	category,
	round(avg(total_sale),2) as Average_Sale_Amount
	from retail_sales
group by category
order by Average_Sale_Amount desc;

-- Question 19: Find the top 5 customers based on total spending

select 
	customer_id,
	sum(total_sale) as Total_Spending
	from retail_sales
group by customer_id
order by Total_Spending Desc
limit 5;

-- Question 20: Find the total profit by category
-- Ref: Here Total Sale - COGS = Profit

select 
	category,
    sum(total_sale - cogs) as Total_Profit
	from retail_sales
group by category
order by Total_Profit desc;

------------------------------------------------------------------------
-- LEVEL 4: CASE WHEN AND BUSINESS ANALYSIS

--Question 21: Categorize transactions as High, Medium, or Low value
-- Rules:
	-- High: ₹1,000 or above
	-- Medium: ₹500 to ₹999
	-- Low: Below ₹500

select
	transactions_id,
	total_sale,
	case 
		when total_sale>=1000 then 'high'
		when total_sale>=500 then 'medium'
		else 'low'
	end as Transactions_Category
from retail_sales;


-- Question 22: Find which age group generates the highest sales
-- Rules:
	--Young: Below 30
	-- Adult: 30 to 50
	--Senior: Above 50
	
select
	case 
		when age > 50 then 'senior'
		when age >= 30 then 'Adult'
		else 'young'
	end as Age_Group,
	sum(total_sale)as Sales_Generated
from retail_sales 
group by Age_Group
order by Sales_Generated desc;                     --"Adult" :398905.00

--other method

SELECT 
	CASE
		WHEN age < 30 THEN 'young'
		WHEN age BETWEEN 30 AND 50 THEN 'adult'
		ELSE 'senior'
	END AS age_group,
	SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY age_group
ORDER BY total_sales DESC
;

-- Question 23: Find which time of day generates the highest revenue
-- Rules:
	-- Morning: Before 12 PM
	-- Afternoon: 12 PM to before 5 PM
	-- Evening: 5 PM onwards

SELECT 
	CASE
		WHEN sale_time < '12:00:00' THEN 'Morning'
		WHEN sale_time BETWEEN '12:00:00' AND '17:00:00' THEN 'Afternoon'
		ELSE 'Evening'
	END AS Time_of_day,
	SUM(total_sale) AS Sales_Generated
FROM retail_sales
GROUP BY Time_of_day
ORDER BY Sales_Generated DESC;                           --"Evening" :572420.00

-- Question 24: Analyze sales based on order size
-- Rules:
	--Small Order: 1–2 items
	--Medium Order: 3–4 items
	--Large Order: 5 or more items

select
	case
		when quantity between 1 and 2 then 'Small Order'
		when quantity between 3 and 4 then 'Medium Order'
		else 'Large Order'
	end as Order_Size,
	sum(total_sale) as Total_Sales
from retail_sales
group by Order_Size
order by Total_Sales desc;

select max(quantity) from retail_sales; -- There is no order >= 5 quantity 

-- Question 25: Identify the most profitable product category

select
	category,
	sum(total_sale - cogs) as profit
from retail_sales
group by category
order by profit desc;                     --"Clothing":245945.25


-----------------------------------------------------------------------------------
------BONUS BUSINESS ANALYSIS

-- Question 26: Find categories with more than 500 transactions

select
	category,
	count(*) as Transactions
from retail_sales
group by category
having count(*) > 500
order by Transactions desc;

-- Question 27: Find customers whose total spending is greater than ₹5,000

select
	customer_id,
	sum(total_sale)as Total_Spending
from retail_sales
group by customer_id
having sum(total_sale) > 5000
order by Total_Spending desc ;                          -- 72 Customers 

-- Question 28: Find monthly sales performance
-- Method 1.
select
	to_char (sale_date,'Month') as Month_Name,
	sum(total_sale) as Total_Sales
from retail_sales
group by Month_Name
order by min(sale_date);

-- Method 2.
select
    extract(month from sale_date) as Month_Name,
	--to_char (sale_date,'Month') as Month_Name,
	sum(total_sale) as Total_Sales
from retail_sales
group by Month_Name
order by Month_Name;

-- Question 29: Find the average quantity purchased by each gender

select
	gender,
	round(avg(quantity),2) as Average_Quantity_Purchased
from retail_sales
group by gender;                               --"Female":2.54 , "Male"	2.48

-- Question 30: Find the top 3 highest-selling categories

select 
	category,
	sum(total_sale) as Total_Revenue
from retail_sales
group by category
order by Total_Revenue desc
limit 3;

-- Question 31: Find total revenue generated each year

select
    extract(year from sale_date) as Year,
	sum(total_sale) as Total_Revenue
from retail_sales
group by year
order by Total_Revenue desc;                        --2023: 458895.00 , 2022: 449335.00

-- Question 32: Find the most popular category based on quantity sold

select 
	category,
	sum(quantity) as Total_Quantity_Sold
from retail_sales
group by category
order by Total_Quantity_Sold desc
limit 3;                                            --  "Clothing": 1780

-- Question 33: Find the average profit per transaction by category

select
	category,
	round(avg(total_sale - cogs),2) as Average_Profit
from retail_sales
group by category
order by Average_Profit desc;                       --"Beauty": 374.12 , "Electronics" :361.01 , "Clothing": 352.36

-- Question 34: Find transactions where profit is above the average profit

select
	transactions_id,
	category,
	total_sale,
	cogs,
	total_sale - cogs as Profit
from retail_sales
where (total_sale - cogs) > ( select avg(total_sale-cogs) from retail_sales)
order by Profit desc;                                                       -- 589 rows


-- Question 35: Create a complete sales summary

select
	count(*) as Total_Transactions,
	count(distinct customer_ID) as Unique_Customers,
	sum(quantity) as Total_Quantiy,
	sum(total_sale) as Total_Revenue,
	sum(total_sale - cogs) as Total_Profit,
	round(avg(total_sale),2) as Average_Sale
from retail_sales;
	

















	


