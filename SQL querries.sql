SELECT *
FROM [E-commerce sales]

--Total Revenue
SELECT SUM(Final_Price_Rs) AS Total_Revenue
 FROM [E-commerce sales]

 --Total Orders
SELECT COUNT(*) AS Total_Orders
 FROM [E-commerce sales]

  --Total No of Customers
SELECT COUNT(DISTINCT(User_ID)) AS Total_Customers
 FROM [E-commerce sales]

 --Average Order Value
SELECT
AVG(Final_Price_Rs) AS Average_Order_Value
FROM [E-commerce sales]
