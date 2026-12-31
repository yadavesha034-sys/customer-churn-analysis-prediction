CREATE DATABASE CustomerChurnDB;
GO

USE CustomerChurnDB;
GO

SELECT COUNT(*) AS TotalCustomers
FROM dbo.customer_churn;

SELECT TOP 5 *
FROM dbo.customer_churn;

/*** Find churned and retained customers ***/
SELECT
    Churn,
    COUNT(*) AS CustomerCount
FROM dbo.customer_churn
GROUP BY Churn;

/***  find which contract type has the highest number of churned customers. ***/
SELECT
    Contract,
    COUNT(*) AS TotalCustomers,
    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS ChurnedCustomers,
    CAST(
        SUM(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*) AS DECIMAL(5,2)
    ) AS ChurnRate
FROM dbo.customer_churn
GROUP BY Contract
ORDER BY ChurnRate DESC;

/*** Identify which payment method has the highest churn rate***/
SELECT
    PaymentMethod,
    COUNT(*) AS TotalCustomers,
    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS ChurnedCustomers,
    CAST(
        SUM(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*) AS DECIMAL(5,2)
    ) AS ChurnRate
FROM dbo.customer_churn
GROUP BY PaymentMethod
ORDER BY ChurnRate DESC;

/*** Find whether customers using different internet services have different churn rates.***/
SELECT
    InternetService,
    COUNT(*) AS TotalCustomers,
    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS ChurnedCustomers,
    CAST(
        SUM(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*) AS DECIMAL(5,2)
    ) AS ChurnRate
FROM dbo.customer_churn
GROUP BY InternetService
ORDER BY ChurnRate DESC;

/*** Investigate whether customers who have stayed longer are less likely to leave.***/
SELECT
    CASE
        WHEN Tenure <= 12 THEN '0-12 Months'
        WHEN Tenure <= 24 THEN '13-24 Months'
        WHEN Tenure <= 48 THEN '25-48 Months'
        ELSE '49+ Months'
    END AS TenureGroup,
    COUNT(*) AS TotalCustomers,
    SUM(CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END) AS ChurnedCustomers,
    CAST(
        SUM(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*) AS DECIMAL(5,2)
    ) AS ChurnRate
FROM dbo.customer_churn
GROUP BY
    CASE
        WHEN Tenure <= 12 THEN '0-12 Months'
        WHEN Tenure <= 24 THEN '13-24 Months'
        WHEN Tenure <= 48 THEN '25-48 Months'
        ELSE '49+ Months'
    END
ORDER BY MIN(Tenure);
