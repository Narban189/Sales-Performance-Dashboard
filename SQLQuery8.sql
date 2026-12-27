CREATE DATABASE SalesPerformanceDB;
GO

USE SalesPerformanceDB;
GO

USE SalesPerformanceDB;
GO

SELECT COUNT(*) AS Total_Rows
FROM dbo.Sales_Performance_Dataset;

SELECT TOP 10 *
FROM dbo.Sales_Performance_Dataset;

SELECT
    Order_ID,
    COUNT(*) AS Duplicate_Count
FROM dbo.Sales_Performance_Dataset
GROUP BY Order_ID
HAVING COUNT(*) > 1;

USE SalesPerformanceDB;
GO

SELECT
    SUM(CASE WHEN Order_ID IS NULL THEN 1 ELSE 0 END) AS Missing_Order_ID,
    SUM(CASE WHEN Product_Name IS NULL THEN 1 ELSE 0 END) AS Missing_Product,
    SUM(CASE WHEN Sales_Amount IS NULL THEN 1 ELSE 0 END) AS Missing_Sales,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS Missing_Profit
FROM dbo.Sales_Performance_Dataset;

SELECT *
FROM dbo.Sales_Performance_Dataset
WHERE Quantity < 0
   OR Sales_Amount < 0
   OR Profit < 0;

   SELECT
    SUM(Sales_Amount) AS Total_Sales
FROM dbo.Sales_Performance_Dataset;

SELECT
    SUM(Profit) AS Total_Profit
FROM dbo.Sales_Performance_Dataset;

SELECT
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM dbo.Sales_Performance_Dataset;

SELECT
    SUM(Sales_Amount) /
    NULLIF(COUNT(DISTINCT Order_ID), 0)
    AS Average_Order_Value
FROM dbo.Sales_Performance_Dataset;

SELECT
    Region,
    SUM(Sales_Amount) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Sales_Performance_Dataset
GROUP BY Region
ORDER BY Total_Sales DESC;

SELECT
    YEAR(Order_Date) AS Sales_Year,
    MONTH(Order_Date) AS Sales_Month,
    SUM(Sales_Amount) AS Monthly_Sales
FROM dbo.Sales_Performance_Dataset
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date)
ORDER BY
    Sales_Year,
    Sales_Month;

	SELECT TOP 10
    Product_Name,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales_Amount) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Sales_Performance_Dataset
GROUP BY Product_Name
ORDER BY Total_Sales DESC;


SELECT
    Sales_Channel,
    SUM(Sales_Amount) AS Total_Sales,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM dbo.Sales_Performance_Dataset
GROUP BY Sales_Channel
ORDER BY Total_Sales DESC;
