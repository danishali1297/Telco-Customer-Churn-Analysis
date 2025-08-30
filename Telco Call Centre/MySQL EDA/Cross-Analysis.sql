# Churn distribution by InternetService + Contract (combined).
SELECT 
    CONCAT(InternetService, ' + ', Contract) AS Internet_Contract_Group,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
    SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS Retained,
    COUNT(*) AS Total_Customers,
    CONCAT(ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS Churned_Percent,
    CONCAT(ROUND(SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS Retained_Percent
FROM telco
GROUP BY InternetService, Contract
ORDER BY InternetService, Contract;


# Average MonthlyCharges for churn vs non-churn customers.
SELECT 
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
    SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS Retained,
    CONCAT('$ ',ROUND(AVG(MonthlyCharges),2)) AS 'Avg Monthly Charges'
FROM telco;



# Average tenure for churn vs non-churn customers.
SELECT 
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
    SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS Retained,
    CONCAT (ROUND(AVG(tenure),2), ' Months') AS 'Average Tenure'
FROM telco;


# Top 5 PaymentMethods with highest churn percentage.
SELECT PaymentMethod, 
	CONCAT((SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)/COUNT(customerID))*100, '%') AS Churned_Percentage,
    CONCAT((SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END)/COUNT(customerID))*100, '%') AS Retained_Percentage
FROM telco
GROUP BY PaymentMethod
ORDER BY Retained_Percentage DESC