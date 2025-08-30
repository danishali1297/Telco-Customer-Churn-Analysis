# Group customers by tenure buckets (0–12, 13–24, 25–48, >48 months) and check churn in each group.
SELECT
    CASE 
        WHEN tenure BETWEEN 0 AND 12 THEN '0 – 12 months'
        WHEN tenure BETWEEN 13 AND 24 THEN '13 – 24 months'
        WHEN tenure BETWEEN 25 AND 48 THEN '25 – 48 months'
        WHEN tenure > 48 THEN '> 48 months'
        ELSE 'Unknown'
    END AS Tenure_Between,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
    SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS Retained,
    COUNT(*) AS Total_Customers,
    CONCAT(ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS Churned_percent,
    CONCAT(ROUND(SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS Retained_percent
FROM telco
GROUP BY Tenure_Between
ORDER BY 
    CASE 
        WHEN Tenure_Between = '0–12 months' THEN 1
        WHEN Tenure_Between = '13–24 months' THEN 2
        WHEN Tenure_Between = '25–48 months' THEN 3
        WHEN Tenure_Between = '>48 months' THEN 4
        ELSE 5
    END;


# Group customers by MonthlyCharges buckets (Low, Medium, High) and check churn in each group.
SELECT 
    CASE 
        WHEN CAST(MonthlyCharges AS DECIMAL(10,2)) BETWEEN 0 AND 40 THEN 'Low ($ 0–40)'
        WHEN CAST(MonthlyCharges AS DECIMAL(10,2)) BETWEEN 41 AND 80 THEN  'Medium ($ 41–80)'
        ELSE 'High ($ 80<)'
    END AS MonthlyCharges_Range,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
    SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS Retained,
    COUNT(*) AS Total_Customers,
    CONCAT(ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS Churned_percent,
    CONCAT(ROUND(SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS Retained_percent
FROM telco
GROUP BY MonthlyCharges_Range
ORDER BY FIELD(MonthlyCharges_Range, 'Low (0–40)', 'Medium (41–80)', 'High (81+)');




# Group customers by TotalCharges buckets and check churn in each group.
SELECT 
    CASE 
        WHEN CAST(TotalCharges AS DECIMAL(10,2)) BETWEEN 0 AND 1000 THEN 'Very Low ($ 0–1000)'
        WHEN CAST(TotalCharges AS DECIMAL(10,2)) BETWEEN 1001 AND 2000 THEN 'Low ($ 1001–2000)'
        WHEN CAST(TotalCharges AS DECIMAL(10,2)) BETWEEN 2001 AND 4000 THEN 'Medium ($ 2001–4000)'
        WHEN CAST(TotalCharges AS DECIMAL(10,2)) BETWEEN 4001 AND 6000 THEN 'High ($ 4001–6000)'
        ELSE 'Very High ($ 6001+)' 
    END AS TotalCharges_Range,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
    SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS Retained,
    COUNT(*) AS Total_Customers,
    CONCAT(ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS Churned_Percent,
    CONCAT(ROUND(SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS Retained_Percent
FROM telco
WHERE TotalCharges IS NOT NULL
GROUP BY TotalCharges_Range
ORDER BY MIN(CAST(TotalCharges AS DECIMAL(10,2)));




