Create DATABASE Project;
USE Project; 
SELECT *FROM salesdata; -- to see all the records
ALTER TABLE salesdata MODIFY Order_Date DATE;

SELECT DISTINCT COUNT(*) FROM salesdata;

SELECT DISTINCT Region FROM salesdata;

-- Total sales by region
SELECT Region,SUM(Sales) as Total_sales FROM salesdata GROUP BY Region ORDER BY Total_sales DESC;
-- 'South' Region is making more Sales

-- Sales by category
SELECT Category,SUM(Sales) Category_TotalSales FROM salesdata GROUP BY Category ORDER BY Category_TotalSales DESC;
-- Technology is generating more Sales

-- Top 5 product by sales
SELECT Product ,SUM(Sales) Product_TotalSales FROM salesdata GROUP BY Product ORDER BY  Product_TotalSales DESC LIMIT 5 ;
-- Laptop,Mobile,Sofa,Table,Tablet are performing well

-- Profit by region 
SELECT Region,SUM(Profit) Total_profit FROM salesdata GROUP BY Region ORDER BY Total_profit DESC;
-- 'South' Region is generating more Profit 

-- Profit by Product 
SELECT Product,SUM(Profit) Total_profit FROM salesdata GROUP BY Product ORDER BY Total_profit DESC;
-- laptop, mobile giving pretty much profit

-- Profit by category
SELECT Category,SUM(Profit) Total_profit FROM salesdata GROUP BY Category ORDER BY Total_profit DESC;
-- Technology is generating more Profit than other 

-- Monthly sales trend
SELECT Date_Format(Order_Date,'%Y-%M') as month ,SUM(Sales) as total_Sales FROM salesdata 
  GROUP BY month ORDER BY total_sales DESC;
-- In January month business performance was good


-- Rank products by sales
SELECT Product,SUM(sales) as Total_sales,
DENSE_RANK() OVER(ORDER BY SUM(sales) DESC) as rnk_products
FROM salesdata 
GROUP BY Product; 
-- Laptop,Mobile are top two ranked product performed well in sales

-- Find loss-making products
SELECT Product FROM salesdata WHERE Profit <0;
-- there is no such loss making products


-- Insights
-- 'South' Region is making more Sales
-- Technology category generating most revenue
-- laptop,mobile are giving good revenue




