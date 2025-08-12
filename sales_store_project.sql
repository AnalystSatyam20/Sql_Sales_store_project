--CREATING DATABASE
CREATE DATABASE Store;
--Creating Table 
CREATE TABLE sales_store_info(
transaction_id VARCHAR(15),
customer_id VARCHAR(15),
customer_name VARCHAR(30),
customer_age INT,
gender VARCHAR(15),
product_id VARCHAR(15),
product_name VARCHAR(15),
product_category VARCHAR(15),
quantiy INT,
prce FLOAT,
payment_mode VARCHAR(15),
purchase_date DATE,
time_of_purchase TIME,
status VARCHAR(15)
)

SELECT * from sales_store_info
SELECT * INTO sales_store from sales_store_info
-- DATA CLEANING

--Step-1->Finding Duplicates and deleting them
WITH CTE AS (
SELECT ctid,
ROW_NUMBER() OVER(PARTITION BY transaction_id ORDER BY transaction_id)
AS row_num 
from sales_store
)
DELETE FROM sales_store
USING CTE
WHERE sales_store.ctid = CTE.ctid
  AND CTE.row_num > 1;

/*Duplicate Values
"TXN240646"
"TXN342128"
"TXN855235"
"TXN981773"
*/
--step-2->Correction of Headers
ALTER TABLE sales_store
RENAME COLUMN quantiy to quantity;

ALTER TABLE sales_store
RENAME COLUMN prce to price;

-- Step-3->To check Null values
WITH Filtered AS(
SELECT * FROM sales_store
)
SELECT 'transaction_id' AS column_name,count(*) FILTER(WHERE transaction_id is null)
AS Null_count from Filtered
UNION ALL
SELECT 'customer_id', COUNT(*) FILTER(WHERE customer_id is null) FROM Filtered
UNION ALL
SELECT 'customer_name', COUNT(*) FILTER(WHERE customer_name is null) FROM Filtered
UNION ALL
SELECT 'customer_age', COUNT(*) FILTER(WHERE customer_age is null) FROM Filtered
UNION ALL
SELECT 'gender', COUNT(*) FILTER(WHERE gender is null) FROM Filtered
UNION ALL
SELECT 'product_id', COUNT(*) FILTER(WHERE product_id is null) FROM Filtered
UNION ALL
SELECT 'product_name', COUNT(*) FILTER(WHERE product_name is null) FROM Filtered
UNION ALL
SELECT 'product_category', COUNT(*) FILTER(WHERE product_category is null) FROM Filtered
UNION ALL
SELECT 'quantity', COUNT(*) FILTER(WHERE quantity is null) FROM Filtered
UNION ALL
SELECT 'price', COUNT(*) FILTER(WHERE price is null) FROM Filtered
UNION ALL
SELECT 'payment_mode', COUNT(*) FILTER(WHERE payment_mode is null) FROM Filtered
UNION ALL 
SELECT 'purchase_date', COUNT(*) FILTER(WHERE purchase_date is null) FROM Filtered
UNION ALL
SELECT 'time_of_purchase', COUNT(*) FILTER(WHERE time_of_purchase is null) FROM Filtered
UNION ALL
SELECT 'status', COUNT(*) FILTER(WHERE status is null) FROM Filtered

--treating Null values
SELECT * FROM sales_store
WHERE transaction_id is null --in this row we have null values in half of columns so we will drop it
Or
customer_id is null
or 
customer_name is null
or
customer_age is null
or
gender is null
or
payment_mode is null
or
purchase_date is null
or
time_of_purchase is null
or
status is null

DELETE FROM sales_store
WHERE transaction_id is null

SELECT * from sales_store
WHERE customer_name='Ehsaan Ram'

UPDATE sales_store
SET customer_id='CUST9494'
WHERE transaction_id='TXN977900'

SELECT * from sales_store
WHERE customer_name='Damini Raju'

UPDATE sales_store
SET customer_id='CUST1401'
WHERE transaction_id='TXN985663'

SELECT * FROM sales_store
WHERE customer_id='CUST1003'

UPDATE sales_store
SET customer_name='Mahika Saini'
WHERE transaction_id='TXN432798'

UPDATE sales_store
SET customer_age=35,gender='Male'
WHERE transaction_id='TXN432798'

--Step-5->Data Cleaning
SELECT DISTINCT(gender)
from sales_store --There are some rows where gender is given 'Male' and 'Female'

UPDATE sales_store --Set 'M' where gender is 'Male'
SET gender='M'
WHERE gender='Male' 

UPDATE sales_store --Set 'F' where gender is 'Female'
SET gender='F'
WHERE gender='Female'

SELECT DISTINCT(payment_mode) 
from sales_store
/*in output we have given a mode 'CC' Which is Credit Card 
  so we will fix this and set 'Credit Card' where 'CC' is given */
UPDATE sales_store
SET payment_mode='Credit Card'
WHERE payment_mode='CC'

--End of Data cleaning

--Project Questions of Data Analysis
--1-> What are the top 5 most selling products by quantity
SELECT product_name,SUM(Quantity) AS total_quantity_sold 
from sales_store
WHERE status='delivered'
GROUP BY product_name
ORDER BY SUM(Quantity) DESC LIMIT 5

--Business Problem: We don't know which products are most in demand
--Business Impact: Helps Prioritize stock and boost sales through targeted promotions

--2-> Which products are most frequently cancelled
SELECT product_name,COUNT(quantity)
from sales_store
WHERE status='cancelled'
GROUP BY product_name
ORDER BY COUNT(quantity) DESC LIMIT 5

--Business Problem: Frequent Cancellations affect revenue and customer support
--Business Impact: Identify poor performing products to improve quality or remove from catalog

--3-> What time of the day has the highest number of order
SELECT CASE
           WHEN EXTRACT(HOUR FROM time_of_purchase) BETWEEN 0 AND 5 Then 'Night'
		   WHEN EXTRACT(HOUR FROM time_of_purchase) BETWEEN 6 AND 11 Then 'Morning'
		   WHEN EXTRACT(HOUR FROM time_of_purchase) BETWEEN 12 AND 17 Then 'After Noon'
		   WHEN EXTRACT(HOUR FROM time_of_purchase) BETWEEN 18 AND 23 Then 'Evening'
		   END AS time_of_day,
		   COUNT(*) as total_orders
		   from sales_store
		   GROUP BY
		           CASE				   
				   WHEN EXTRACT(HOUR FROM time_of_purchase) BETWEEN 0 AND 5 Then 'Night'
		   WHEN EXTRACT(HOUR FROM time_of_purchase) BETWEEN 6 AND 11 Then 'Morning'
		   WHEN EXTRACT(HOUR FROM time_of_purchase) BETWEEN 12 AND 17 Then 'After Noon'
		   WHEN EXTRACT(HOUR FROM time_of_purchase) BETWEEN 18 AND 23 Then 'Evening'
		   END

--Business problem solved: Find peak sales time
--Business Impact: Optimize staffing,promotions and server loads

--4-> Who are the top 5 Highest spending Customers
SELECT customer_name,'₹' || TO_CHAR(SUM(price*quantity), 'FM999,99,99,990') AS Total_spend
from sales_store
GROUP BY customer_name
ORDER BY SUM(price*quantity) desc limit 5

--Business problem solved: Identify VIP customers
--Business Impact : Personalized offers,loyality rewards and retention

--5-> Which product categories generate the highest revenue?
SELECT product_category,'₹' || TO_CHAR(SUM(price*quantity), 'FM999,99,99,990') as total_revenue
FROM sales_store
GROUP BY product_category
ORDER BY SUM(price*quantity) desc 

--Business problem solved: Identify top-performing product categories
/*Business Impact: Refine product strategy,supply chain and promotions
allowing the business to invest more in high-margin or high demand categories*/

--6-> What is the return/cancellation rate per product category
SELECT product_category,
ROUND(
COUNT(CASE WHEN status='cancelled' then 1 end)*100.0/count(*),2) ||'%'  as cancelled_percent,
ROUND
(COUNT(CASE WHEN status='returned' then 1 end)*100.0/count(*),2) ||'%'  as return_percent
from sales_store
group by product_category
order by cancelled_percent desc

--Business Problem solved: Monitor dissatisfaction trends per category.
/*Business Impact: Reduce returns ,improve product descriptions/expectations
                   Helps identify and fix product or logistics isues */

--7-> What is the most prefered payment mode
SELECT payment_mode,COUNT(*) FROM sales_store
Group by payment_mode
order by COUNT(*) DESC LIMIT 1

--Business problem solved: Know which payment options customers prefer
--Business impact: Streamline payment processing,priortize popular mode

--8-> How does age group affect purchasing behaviour
SELECT * FROM sales_store

SELECT
      CASE
	      WHEN customer_age BETWEEN 18 AND 25 THEN '18-25'
		  WHEN customer_age BETWEEN 26 AND 35 THEN '26-35'
		  WHEN customer_age BETWEEN 36 AND 50 THEN '36-50'
		  ELSE '51+'
	  END AS customer_age_GROUP,
		  '₹' || TO_CHAR(SUM(price * quantity), '999,99,99,999') AS total_purchase
FROM sales_store
GROUP BY 
       CASE
	      WHEN customer_age BETWEEN 18 AND 25 THEN '18-25'
		  WHEN customer_age BETWEEN 26 AND 35 THEN '26-35'
		  WHEN customer_age BETWEEN 36 AND 50 THEN '36-50'
		  ELSE '51+'
	END 
ORDER BY Total_purchase desc;

--Business problem solved: Understand customer demographics
--Business impact: Targeted marketing and product recommendations by age group

--9-> What's the monthly sales trend
SELECT TO_CHAR(purchase_date,'YYYY-MM') AS Month_year,
       '₹' || TO_CHAR(SUM(price * quantity), '999,99,99,999') AS total_sales,
	   SUM(quantity) AS total_quantity
	   FROM sales_store
	   GROUP BY TO_CHAR(purchase_date,'YYYY-MM'),EXTRACT(YEAR FROM purchase_date),EXTRACT(MONTH FROM purchase_date)
	   ORDER BY EXTRACT(YEAR FROM purchase_date),EXTRACT(MONTH FROM purchase_date);

--Business problem: Sales fluctuations go unnoticed.
--Business impact: Plan inventory and marketing according to seasonal trends

--10-> Are certain genders buying more specific product categories.
SELECT 
    product_category,
    COUNT(CASE WHEN gender = 'M' THEN 1 END) AS male_count,
    COUNT(CASE WHEN gender = 'F' THEN 1 END) AS female_count
FROM sales_store
GROUP BY product_category
ORDER BY male_count DESC;

--Business problem solved: Gender-based product preferences
--Business impact: Personalized ads,gender-focused campaign

