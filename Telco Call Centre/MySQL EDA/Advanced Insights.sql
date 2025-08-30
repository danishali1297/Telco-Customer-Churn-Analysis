# Does higher tenure mean lower churn ? 
SELECT
    CASE 
        WHEN tenure BETWEEN 0 AND 12 THEN '0–12 months'
        WHEN tenure BETWEEN 13 AND 24 THEN '13–24 months'
        WHEN tenure BETWEEN 25 AND 48 THEN '25–48 months'
        WHEN tenure > 48 THEN '>48 months'
        ELSE 'Unknown'
    END AS Tenure_Group,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
    CONCAT(ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS Churn_Percent
FROM telco
GROUP BY Tenure_Group
ORDER BY MIN(tenure);


# Service Bundles with Highest Churn
SELECT 
    InternetService,
    OnlineSecurity,
    TechSupport,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
    CONCAT(ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS Churn_Percent
FROM telco
GROUP BY InternetService, OnlineSecurity, TechSupport
ORDER BY Churn_Percent DESC
LIMIT 5;

# Average Lifetime Revenue (MonthlyCharges × tenure)
SELECT
    Churn,
    CONCAT('$ ', ROUND(AVG(MonthlyCharges * tenure), 2)) AS Avg_Revenue
FROM telco
GROUP BY Churn;


# Paperless Billing vs Churn
SELECT 
    PaperlessBilling,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
    CONCAT(ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS Churn_Percent
FROM telco
GROUP BY PaperlessBilling;


# Streaming Services vs Churn
SELECT 
    StreamingTV,
    StreamingMovies,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
    CONCAT(ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS Churn_Percent
FROM telco
GROUP BY StreamingTV, StreamingMovies
ORDER BY Churn_Percent DESC;
