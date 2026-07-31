use retail;
select * from sales;

# CHANGE COLUMN NAME
ALTER TABLE sales
CHANGE COLUMN `ï»¿Order ID` `Order ID` text;
ALTER TABLE sales
CHANGE COLUMN CustomerName Customer_Name text;
ALTER TABLE sales
CHANGE COLUMN `Sub-Category` Sub_Category text;
ALTER TABLE sales
CHANGE COLUMN`Order ID` Order_ID TEXT;
ALTER TABLE sales
CHANGE COLUMN`Order Date` Order_Date Date;

# Date type change
UPDATE sales
SET `Order Date` = STR_TO_DATE(`Order Date`, '%m/%d/%Y');

ALTER TABLE sales
MODIFY COLUMN `Order Date` DATE;

# Data validation
# DUBLICATE VALUES check
SELECT 
    Order_ID,
    COUNT(*) AS duplicate_count
FROM sales
GROUP BY Order_ID
HAVING COUNT(*) > 1;

#NULL values check
SELECT *
FROM sales
WHERE Order_ID IS NULL
   OR Order_Date IS NULL
   OR Quantity IS NULL
   OR Amount IS NULL
   OR Profit IS NULL
   OR Category IS NULL
   OR Sub_Category IS NULL
   OR state IS NULL
   OR City IS NULL
   OR PaymentMode IS NULL
   OR Customer_Name IS NULL;   
   
# INVALID VALUE CHECKING
SELECT *
FROM sales
WHERE Quantity <= 0
   OR Amount < 0;
   #TOTAL ROW
   SELECT COUNT(*) AS total_rows
FROM sales;

#Inconsistent spelling checking
select distinct PaymentMode
from sales
order by PaymentMode;
# data type check
desc sales;

# Blank column check
SELECT COUNT(*) AS blank_count
FROM sales
WHERE Category IS NULL
   OR TRIM(Category) = '';
   
# ANALYSIS
#1. Which categories and sub-categories generate the highest sales and profit?
SELECT 
    Category,
    Sub_Category,
    SUM(Amount) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY Category, Sub_Category
ORDER BY Total_Sales DESC;

# 2.Which customers generate the highest total sales and profit?
SELECT 
    Customer_Name,
    SUM(Amount) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;

#3.Which states and cities generate the highest sales and profit?
SELECT 
    State,
    City,
    SUM(Amount) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY State, City
ORDER BY Total_Sales DESC;

#4️.Which payment methods are most commonly used by customers, and which generate the highest sales?
SELECT 
    PaymentMode,
    COUNT(*) AS Total_Orders,
    SUM(Amount) AS Total_Sales
FROM sales
GROUP BY PaymentMode
ORDER BY Total_Sales DESC;

#5️.Which months and years have the highest and lowest sales and profit performance?
SELECT 
    YEAR(Order_Date) AS Order_Year,
    MONTH(Order_Date) AS Order_Month,
    SUM(Amount) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY 
    YEAR(Order_Date),
    MONTH(Order_Date)
ORDER BY 
    Order_Year,
    Order_Month;