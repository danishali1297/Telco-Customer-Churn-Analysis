SELECT
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS Customer_Churned,
    SUM(CASE WHEN churn = 'No' THEN 1 ELSE 0 END) AS Customer_Retained,
    COUNT(*) AS Total_Customers,
    CONCAT(ROUND(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'Customer Churned Percent',
    CONCAT(ROUND(SUM(CASE WHEN churn = 'No' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'Customer Retained Percent'
FROM telco;


