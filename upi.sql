USE upi_analytics;

SELECT COUNT(*) FROM transactions;
SELECT COUNT(*) AS Total_Transactions
FROM transactions;
SELECT SUM(Amount) AS Total_Amount
FROM transactions;
SELECT ROUND(AVG(Amount), 2) AS Average_Amount
FROM transactions;
SELECT Status, COUNT(*) AS Total
FROM transactions
GROUP BY Status;

SELECT
    Payment_Method,
    COUNT(*) AS Total_Transactions,
    SUM(Amount) AS Total_Amount
FROM transactions
GROUP BY Payment_Method
ORDER BY Total_Transactions DESC;

SELECT
    City,
    COUNT(*) AS Total_Transactions,
    SUM(Amount) AS Total_Amount
FROM transactions
GROUP BY City
ORDER BY Total_Amount DESC;
SELECT
    Month_Name,
    COUNT(*) AS Total_Transactions,
    SUM(Amount) AS Total_Amount
FROM transactions
GROUP BY Month, Month_Name
ORDER BY Month;

SELECT
    COUNT(*) AS Successful_Transactions,
    SUM(Amount) AS Successful_Amount
FROM transactions
WHERE Status = 'Success';
SELECT
    City,
    COUNT(*) AS Failed_Transactions
FROM transactions
WHERE Status = 'Failed'
GROUP BY City
ORDER BY Failed_Transactions DESC;
SELECT
    Transaction_ID,
    Customer_ID,
    City,
    Amount
FROM transactions
ORDER BY Amount DESC
LIMIT 5;
SELECT
    Customer_ID,
    COUNT(*) AS Total_Transactions,
    SUM(Amount) AS Total_Spending
FROM transactions
WHERE Status = 'Success'
GROUP BY Customer_ID
ORDER BY Total_Spending DESC
LIMIT 10;

SELECT
    Payment_Method,
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN Status = 'Success' THEN 1 ELSE 0 END) AS Successful,
    ROUND(
        SUM(CASE WHEN Status = 'Success' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Success_Rate
FROM transactions
GROUP BY Payment_Method;

SELECT
    Quarter,
    COUNT(*) AS Total_Transactions,
    SUM(Amount) AS Total_Amount
FROM transactions
GROUP BY Quarter
ORDER BY Quarter;

SELECT
    Day_Name,
    COUNT(*) AS Total_Transactions
FROM transactions
GROUP BY Day_Name
ORDER BY Total_Transactions DESC;
SELECT *
FROM transactions
WHERE Amount > 8000
ORDER BY Amount DESC;
SELECT
    City,
    COUNT(*) AS Successful_Transactions,
    SUM(Amount) AS Total_Amount
FROM transactions
WHERE Status = 'Success'
GROUP BY City
ORDER BY Total_Amount DESC
LIMIT 1;
SELECT
    Transaction_ID,
    Customer_ID,
    City,
    Amount
FROM transactions
WHERE Amount > (
    SELECT AVG(Amount)
    FROM transactions
)
ORDER BY Amount DESC;
SELECT
    Transaction_ID,
    Amount,
    CASE
        WHEN Amount >= 7000 THEN 'High'
        WHEN Amount >= 3000 THEN 'Medium'
        ELSE 'Low'
    END AS Transaction_Category
FROM transactions
LIMIT 20;
SELECT
    Customer_ID,
    Payment_Method,
    COUNT(*) AS Total_Transactions,
    SUM(Amount) AS Total_Amount
FROM transactions
GROUP BY Customer_ID, Payment_Method
ORDER BY Total_Amount DESC
LIMIT 20;
SELECT
    Month_Name,
    SUM(CASE WHEN Status = 'Success' THEN 1 ELSE 0 END) AS Success,
    SUM(CASE WHEN Status = 'Failed' THEN 1 ELSE 0 END) AS Failed
FROM transactions
GROUP BY Month, Month_Name
ORDER BY Month;



