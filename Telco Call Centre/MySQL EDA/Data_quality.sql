#Total Rowss
select count(*) from telco

#Total Columnss
SELECT COUNT(*) AS column_count
FROM information_schema.columns
WHERE table_schema = 'telco'
  AND table_name = 'telco';
  
#Columns Datatype
describe telco

#Missing Values
SELECT 
    SUM(CASE WHEN customerID IS NULL OR customerID = '' THEN 1 ELSE 0 END) AS missing_customerID,
    SUM(CASE WHEN gender IS NULL OR gender = '' THEN 1 ELSE 0 END) AS missing_gender,
    SUM(CASE WHEN SeniorCitizen IS NULL OR SeniorCitizen = '' THEN 1 ELSE 0 END) AS missing_SeniorCitizen,
    SUM(CASE WHEN Partner IS NULL OR Partner = '' THEN 1 ELSE 0 END) AS missing_Partner,
    SUM(CASE WHEN Dependents IS NULL OR Dependents = '' THEN 1 ELSE 0 END) AS missing_Dependents,
    SUM(CASE WHEN tenure IS NULL OR tenure = '' THEN 1 ELSE 0 END) AS missing_tenure,
    SUM(CASE WHEN PhoneService IS NULL OR PhoneService = '' THEN 1 ELSE 0 END) AS missing_PhoneService,
    SUM(CASE WHEN MultipleLines IS NULL OR MultipleLines = '' THEN 1 ELSE 0 END) AS missing_MultipleLines,
    SUM(CASE WHEN InternetService IS NULL OR InternetService = '' THEN 1 ELSE 0 END) AS missing_InternetService,
    SUM(CASE WHEN OnlineSecurity IS NULL OR OnlineSecurity = '' THEN 1 ELSE 0 END) AS missing_OnlineSecurity,
    SUM(CASE WHEN OnlineBackup IS NULL OR OnlineBackup = '' THEN 1 ELSE 0 END) AS missing_OnlineBackup,
    SUM(CASE WHEN DeviceProtection IS NULL OR DeviceProtection = '' THEN 1 ELSE 0 END) AS missing_DeviceProtection,
    SUM(CASE WHEN TechSupport IS NULL OR TechSupport = '' THEN 1 ELSE 0 END) AS missing_TechSupport,
    SUM(CASE WHEN StreamingTV IS NULL OR StreamingTV = '' THEN 1 ELSE 0 END) AS missing_StreamingTV,
    SUM(CASE WHEN StreamingMovies IS NULL OR StreamingMovies = '' THEN 1 ELSE 0 END) AS missing_StreamingMovies,
    SUM(CASE WHEN Contract IS NULL OR Contract = '' THEN 1 ELSE 0 END) AS missing_Contract,
    SUM(CASE WHEN PaperlessBilling IS NULL OR PaperlessBilling = '' THEN 1 ELSE 0 END) AS missing_PaperlessBilling,
    SUM(CASE WHEN PaymentMethod IS NULL OR PaymentMethod = '' THEN 1 ELSE 0 END) AS missing_PaymentMethod,
    SUM(CASE WHEN MonthlyCharges IS NULL OR MonthlyCharges = '' THEN 1 ELSE 0 END) AS missing_MonthlyCharges,
    SUM(CASE WHEN TotalCharges IS NULL OR TotalCharges = '' THEN 1 ELSE 0 END) AS missing_TotalCharges,
    SUM(CASE WHEN Churn IS NULL OR Churn = '' THEN 1 ELSE 0 END) AS missing_Churn
FROM telco;

#Unique values per Column
SELECT
    COUNT(DISTINCT gender) AS unique_gender,
    COUNT(DISTINCT SeniorCitizen) AS unique_SeniorCitizen,
    COUNT(DISTINCT Partner) AS unique_Partner,
    COUNT(DISTINCT Dependents) AS unique_Dependents,
    COUNT(DISTINCT tenure) AS unique_tenure,
    COUNT(DISTINCT PhoneService) AS unique_PhoneService,
    COUNT(DISTINCT MultipleLines) AS unique_MultipleLines,
    COUNT(DISTINCT InternetService) AS unique_InternetService,
    COUNT(DISTINCT OnlineSecurity) AS unique_OnlineSecurity,
    COUNT(DISTINCT OnlineBackup) AS unique_OnlineBackup,
    COUNT(DISTINCT DeviceProtection) AS unique_DeviceProtection,
    COUNT(DISTINCT TechSupport) AS unique_TechSupport,
    COUNT(DISTINCT StreamingTV) AS unique_StreamingTV,
    COUNT(DISTINCT StreamingMovies) AS unique_StreamingMovies,
    COUNT(DISTINCT Contract) AS unique_Contract,
    COUNT(DISTINCT PaperlessBilling) AS unique_PaperlessBilling,
    COUNT(DISTINCT PaymentMethod) AS unique_PaymentMethod,
    COUNT(DISTINCT Churn) AS unique_Churn
FROM telco;
