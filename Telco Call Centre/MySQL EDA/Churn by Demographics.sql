# Churn Count split by Gender
SELECT
    SUM(CASE WHEN Gender = 'Male' THEN 1 ELSE 0 END) AS Male_Customer,
    SUM(CASE WHEN Gender = 'Female' THEN 1 ELSE 0 END) AS Female_Customer,
    COUNT(*) AS Total_Customers,
    CONCAT(ROUND(SUM(CASE WHEN Gender = 'Male' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%')AS 'Male Customer Percent',
    CONCAT(ROUND(SUM(CASE WHEN Gender = 'Female' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2),'%') AS 'Female Customer Percent'
FROM telco;

# Churn Count split by SeniorCitizen
SELECT
    SUM(CASE WHEN SeniorCitizen = 1 THEN 1 ELSE 0 END) AS SeniorCitizen,
    COUNT(*) AS Total_Customers,
    CONCAT(ROUND(SUM(CASE WHEN SeniorCitizen = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'Senior Citizen Percent'
FROM telco;

# Churn Count split by Partner
SELECT
    SUM(CASE WHEN Partner = "Yes" THEN 1 ELSE 0 END) AS Partners,
    SUM(CASE WHEN Partner = "No" THEN 1 ELSE 0 END) AS No_Partners,
    COUNT(*) AS Total_Customers,
    CONCAT(ROUND(SUM(CASE WHEN Partner = "Yes" THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'Partners Percent',
    CONCAT(ROUND(SUM(CASE WHEN Partner = "No" THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'No Partners Percent'
FROM telco;

# Churn Count split by Dependents
SELECT
    SUM(CASE WHEN Dependents = "Yes" THEN 1 ELSE 0 END) AS Dependents,
    SUM(CASE WHEN Dependents = "No" THEN 1 ELSE 0 END) AS No_Dependents,
    COUNT(*) AS Total_Customers,
    CONCAT(ROUND(SUM(CASE WHEN Dependents = "Yes" THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'Dependents Percent',
    CONCAT(ROUND(SUM(CASE WHEN Dependents = "No" THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'No Dependents Percent'
FROM telco;