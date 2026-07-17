SELECT COUNT(*) FROM ecommerce_churn.customers;

SELECT CustomerID, Churn, Tenure, SatisfactionScore, Complain
FROM ecommerce_churn.customers
LIMIT 20;

SELECT CustomerID, Churn, Tenure, SatisfactionScore, Complain
FROM ecommerce_churn.customers
WHERE Churn = 1
LIMIT 20;

SELECT Churn, COUNT(*) AS TotalCustomers
FROM ecommerce_churn.customers
GROUP BY Churn;

SELECT 
    Complain,
    COUNT(*) AS TotalCustomers,
    SUM(Churn) AS ChurnedCustomers,
    SUM(Churn) / COUNT(*) AS ChurnRate
FROM ecommerce_churn.customers
GROUP BY Complain;

SELECT 
    Churn,
    AVG(Tenure) AS AverageTenure
FROM ecommerce_churn.customers
GROUP BY Churn;

SELECT 
    Churn,
    ROUND(AVG(Tenure), 2) AS AverageTenure
FROM ecommerce_churn.customers
GROUP BY Churn;

SELECT 
    MaritalStatus,
    COUNT(*) AS TotalCustomers,
    SUM(Churn) AS ChurnedCustomers,
    SUM(Churn) / COUNT(*) AS ChurnRate
FROM ecommerce_churn.customers
GROUP BY MaritalStatus;

SELECT 
    COUNT(*) AS TotalCustomers,
    SUM(Churn) AS ChurnedCustomers,
    SUM(Churn) / COUNT(*) AS ChurnRate
FROM ecommerce_churn.customers
WHERE MaritalStatus = 'Single' AND Complain = 1;

SELECT 
    CustomerID,
    MaritalStatus,
    Complain,
    Churn,
    CASE 
        WHEN MaritalStatus = 'Single' AND Complain = 1 THEN 'High Risk'
        WHEN Complain = 1 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS RiskCategory
FROM ecommerce_churn.customers
LIMIT 20;

SELECT 
    CASE 
        WHEN MaritalStatus = 'Single' AND Complain = 1 THEN 'High Risk'
        WHEN Complain = 1 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS RiskCategory,
    COUNT(*) AS TotalCustomers,
    SUM(Churn) AS ChurnedCustomers,
    ROUND(SUM(Churn) / COUNT(*), 4) AS ChurnRate
FROM ecommerce_churn.customers
GROUP BY RiskCategory;