CREATE DATABASE ecommerce_project;
USE ecommerce_project;

SELECT Country,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    COUNT(DISTINCT CustomerID) AS Total_Customers,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM ecommerce
GROUP BY Country
ORDER BY Total_Revenue DESC
LIMIT 10;

SELECT Month,
    ROUND(SUM(Revenue), 2) AS Monthly_Revenue,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM ecommerce
GROUP BY Month
ORDER BY Month;

SELECT Description,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM ecommerce
GROUP BY Description
ORDER BY Total_Quantity DESC
LIMIT 10;

SELECT CustomerID,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM ecommerce
GROUP BY CustomerID
ORDER BY Total_Revenue DESC
LIMIT 10;

SELECT DayOfWeek,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM ecommerce
GROUP BY DayOfWeek
ORDER BY Total_Revenue DESC;

SELECT
    CASE
        WHEN Total_Orders = 1 THEN 'One-time Buyer'
        WHEN Total_Orders BETWEEN 2 AND 5 THEN 'Occasional Buyer'
        ELSE 'Loyal Customer'
    END AS Customer_Segment,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Total_Revenue), 2) AS Avg_Revenue
FROM (
    SELECT CustomerID,
        COUNT(DISTINCT InvoiceNo) AS Total_Orders,
        SUM(Revenue) AS Total_Revenue
    FROM ecommerce
    GROUP BY CustomerID
) AS summary
GROUP BY Customer_Segment
ORDER BY Avg_Revenue DESC;