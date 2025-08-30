# Churn distribution by InternetService type.
SELECT
    SUM(CASE WHEN InternetService = "DSL" THEN 1 ELSE 0 END) AS DSL,
    SUM(CASE WHEN InternetService = "Fiber optic" THEN 1 ELSE 0 END) AS Fibre_Optic,
    SUM(CASE WHEN InternetService = "No" THEN 1 ELSE 0 END) AS No_InternetService,
    COUNT(*) AS Total_Customers,
    CONCAT(ROUND(SUM(CASE WHEN InternetService = "DSL" THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'DSL Percent',
    CONCAT(ROUND(SUM(CASE WHEN InternetService = "Fiber optic" THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'Fibre Optic Percent',
    CONCAT(ROUND(SUM(CASE WHEN InternetService = "No" THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'Fibre Optic Percent'
FROM telco;


# Churn distribution by Contract type.
SELECT
    SUM(CASE WHEN Contract = "Month-to-month" THEN 1 ELSE 0 END) AS Month_to_month,
    SUM(CASE WHEN Contract = "One year" THEN 1 ELSE 0 END) AS One_year,
    SUM(CASE WHEN Contract = "Two year" THEN 1 ELSE 0 END) AS Two_year,
    COUNT(*) AS Total_Customers,
    CONCAT(ROUND(SUM(CASE WHEN Contract = "Month-to-month" THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'Month-to-month Percent',
    CONCAT(ROUND(SUM(CASE WHEN Contract = "One year" THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'One year Percent',
    CONCAT(ROUND(SUM(CASE WHEN Contract = "Two year" THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'Two year Percent'
FROM telco;


# Churn distribution by PaymentMethod.
SELECT
    SUM(CASE WHEN PaymentMethod = 'Electronic check' THEN 1 ELSE 0 END) AS Electronic_check,
    SUM(CASE WHEN PaymentMethod = 'Credit card (automatic)' THEN 1 ELSE 0 END) AS Credit_card_automatic,
    SUM(CASE WHEN PaymentMethod = 'Mailed check' THEN 1 ELSE 0 END) AS Mailed_check,
    SUM(CASE WHEN PaymentMethod = 'Bank transfer (automatic)' THEN 1 ELSE 0 END) AS Bank_transfer_automatic,
    COUNT(*) AS Total_Customers,
    CONCAT(ROUND(SUM(CASE WHEN PaymentMethod = 'Electronic check' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'Electronic check Percent',
    CONCAT(ROUND(SUM(CASE WHEN PaymentMethod = 'Credit card (automatic)' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'Credit card Auto Percent ',
    CONCAT(ROUND(SUM(CASE WHEN PaymentMethod = 'Mailed check' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'Mailed check Percent',
    CONCAT(ROUND(SUM(CASE WHEN PaymentMethod = 'Bank transfer (automatic)' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'Bank transfer Auto Percent'
FROM telco;



# Churn distribution by TechSupport availability.
SELECT
    SUM(CASE WHEN TechSupport = 'Yes' THEN 1 ELSE 0 END) AS Yes_support,
    SUM(CASE WHEN TechSupport = 'No' THEN 1 ELSE 0 END) AS No_support,
    SUM(CASE WHEN TechSupport = 'No internet service' THEN 1 ELSE 0 END) AS No_internet_service,
    COUNT(*) AS Total_Customers,
    CONCAT(ROUND(SUM(CASE WHEN TechSupport = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'Support Percent',
    CONCAT(ROUND(SUM(CASE WHEN TechSupport = 'No' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'No support Percent',
    CONCAT(ROUND(SUM(CASE WHEN TechSupport = 'No internet service' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'No Internet Service Percent'
FROM telco;



# Churn distribution by OnlineSecurity availability.
SELECT
    SUM(CASE WHEN OnlineSecurity = 'Yes' THEN 1 ELSE 0 END) AS Yes_security,
    SUM(CASE WHEN OnlineSecurity = 'No' THEN 1 ELSE 0 END) AS No_security,
    SUM(CASE WHEN OnlineSecurity = 'No internet service' THEN 1 ELSE 0 END) AS No_internet_service,
    COUNT(*) AS Total_Customers,
    CONCAT(ROUND(SUM(CASE WHEN OnlineSecurity = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'With Security Percent',
    CONCAT(ROUND(SUM(CASE WHEN OnlineSecurity = 'No' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'No security Percent',
    CONCAT(ROUND(SUM(CASE WHEN OnlineSecurity = 'No internet service' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2), '%') AS 'No internet service Percent'
FROM telco;
