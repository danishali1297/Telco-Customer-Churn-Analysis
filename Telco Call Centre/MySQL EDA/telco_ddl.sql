CREATE Database telco
USE telco;
CREATE TABLE telco (
    customerID VARCHAR(20),
    gender VARCHAR(10),
    SeniorCitizen INT,
    Partner VARCHAR(5),
    Dependents VARCHAR(5),
    tenure INT,
    PhoneService VARCHAR(5),
    MultipleLines VARCHAR(20),
    InternetService VARCHAR(20),
    OnlineSecurity VARCHAR(20),
    OnlineBackup VARCHAR(20),
    DeviceProtection VARCHAR(20),
    TechSupport VARCHAR(20),
    StreamingTV VARCHAR(20),
    StreamingMovies VARCHAR(20),
    Contract VARCHAR(20),
    PaperlessBilling VARCHAR(5),
    PaymentMethod VARCHAR(50),
    MonthlyCharges FLOAT,
    TotalCharges FLOAT,
    Churn VARCHAR(5)
);

SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/telco.csv'
INTO TABLE telco
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(customerID, gender, SeniorCitizen, Partner, Dependents, tenure,
 PhoneService, MultipleLines, InternetService, OnlineSecurity, OnlineBackup,
 DeviceProtection, TechSupport, StreamingTV, StreamingMovies, Contract,
 PaperlessBilling, PaymentMethod, MonthlyCharges, TotalCharges, Churn)
SET
  SeniorCitizen = NULLIF(SeniorCitizen, ''),
  tenure = NULLIF(tenure, ''),
  MonthlyCharges = NULLIF(MonthlyCharges, ''),
  TotalCharges = NULLIF(TotalCharges, '');