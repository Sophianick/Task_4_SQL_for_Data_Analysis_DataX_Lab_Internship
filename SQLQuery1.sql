--displaying the first 10 rows
SELECT TOP 10 *
FROM [E-commerce sales]

--Displaying the full dataset
SELECT *
FROM [E-commerce sales]

--Product Category with the highest revenue
SELECT Category,
SUM(Final_Price_Rs) AS Total_Revenue
FROM [E-commerce sales]
GROUP BY Category
ORDER BY Total_Revenue DESC;

--Categories with the highest orders
SELECT  Category,
       COUNT(*) AS Total_Orders
FROM [E-commerce sales]
GROUP BY Category
ORDER BY Total_Orders DESC

--Most Used Mode of Payment
SELECT Payment_Method,
COUNT(*) AS No_of_Transactions
FROM [E-commerce sales]
GROUP BY Payment_Method
ORDER BY No_of_Transactions DESC

--Average selling price for each category
SELECT Category,
AVG(Final_Price_Rs) Average_price_sold
FROM [E-commerce sales]
GROUP BY Category
ORDER BY Average_price_sold DESC

--Payment Channel that contributes most to sales
SELECT Payment_Method,
SUM(Final_Price_Rs) AS Revenue_per_payment_channel
FROM [E-commerce sales]
GROUP BY Payment_Method
ORDER BY Revenue_per_payment_channel DESC

--Transaction above AverageS purchase value
SELECT
    User_ID,Category,Final_Price_Rs
FROM [E-commerce sales]
WHERE Final_Price_Rs >
(
    SELECT AVG(Final_Price_Rs)
    FROM [E-commerce sales]
)

--Monthly revenue trend
SELECT
    YEAR(Purchase_Date) AS Purchase_Year,
    MONTH(Purchase_Date) AS Purchase_Month,
    SUM(Final_Price_Rs) AS Monthly_Revenue
FROM [E-commerce sales]
GROUP BY
    YEAR(Purchase_Date),
    MONTH(Purchase_Date)
ORDER BY
    Purchase_Year,
    Purchase_Month;



