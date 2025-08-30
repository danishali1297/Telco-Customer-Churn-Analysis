SELECT 
    CONCAT('$ ', ROUND(AVG(tenure), 2)) AS Avg_Tenure,
    MIN(tenure) AS Min_Tenure,
    MAX(tenure) AS Max_Tenure
FROM telco;

SELECT 
    CONCAT('$ ', ROUND(AVG(MonthlyCharges), 2)) AS Avg_MonthlyCharges,
    CONCAT('$ ', MIN(MonthlyCharges)) AS Min_MonthlyCharges,
    CONCAT('$ ', MAX(MonthlyCharges)) AS Max_MonthlyCharges
FROM telco;


SELECT 
    CONCAT('$ ', ROUND(AVG(TotalCharges), 2)) AS Avg_TotalCharges,
    CONCAT('$ ', MIN(TotalCharges)) AS Min_TotalCharges,
    CONCAT('$ ', MAX(TotalCharges)) AS Max_TotalCharges
FROM telco;
