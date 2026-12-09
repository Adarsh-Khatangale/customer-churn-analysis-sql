
CREATE TABLE customers (
    customerid VARCHAR(20) PRIMARY KEY,
    gender VARCHAR(10),
    seniorcitizen INTEGER,
    partner VARCHAR(5),
    dependents VARCHAR(5),
    tenure INTEGER,
    phoneservice VARCHAR(5),
    multiplelines VARCHAR(30),
    internetservice VARCHAR(30),
    onlinesecurity VARCHAR(30),
    onlinebackup VARCHAR(30),
    deviceprotection VARCHAR(30),
    techsupport VARCHAR(30),
    streamingtv VARCHAR(30),
    streamingmovies VARCHAR(30),
    contract VARCHAR(30),
    paperlessbilling VARCHAR(5),
    paymentmethod VARCHAR(50),
    monthlycharges NUMERIC(10,2),
    totalcharges VARCHAR(30),
    churn VARCHAR(5)
);

SELECT * FROM customers;

SELECT COUNT(*)
FROM customers;

SELECT * FROM customers
D 10;



