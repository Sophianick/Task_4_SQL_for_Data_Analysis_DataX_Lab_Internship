--Creating a lookup table
CREATE TABLE PaymentInfo
(
    Payment_Method NVARCHAR(50) PRIMARY KEY,
    Payment_Type NVARCHAR(30)
);

INSERT INTO PaymentInfo VALUES
('Credit Card','Card'),
('Debit Card','Card'),
('UPI','Digital Wallet'),
('Net Banking','Bank Transfer');

--left join
-- Use aliases for clarity
SELECT
    e.User_ID,
    e.Category,
    e.Payment_Method,
    p.Payment_Type
FROM [E-commerce sales] AS e
LEFT JOIN PaymentInfo AS p
    ON e.Payment_Method = p.Payment_Method;

--Inner join
SELECT
    e.User_ID,
    e.Category,
    e.Final_Price_Rs,
    e.Payment_Method,
    p.Payment_Type
FROM [E-commerce sales] e
INNER JOIN PaymentInfo p
ON e.Payment_Method = p.Payment_Method;