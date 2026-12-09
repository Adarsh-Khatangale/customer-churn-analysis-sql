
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

SELECT COUNT(*) AS TOTAL_CUCTOMERS
FROM customers;

SELECT * FROM customers
LIMIT 10;

SELECT customerid, gender, tenure, churn
FROM customers
LIMIT 10;

SELECT DISTINCT paymentmethod , COUNT(paymentmethod)
FROM customers
GROUP BY paymentmethod;

SELECT churn, COUNT(*) AS total_customers
FROM customers
GROUP BY churn;

SELECT contract, COUNT(*) AS total_customers
FROM customers
GROUP BY contract
ORDER BY total_customers DESC;

SELECT round(avg(monthlycharges),2) AS average_monthly_charges
FROM customers;


SELECT max(tenure) AS maximum_avg , min(tenure) AS minimum_avg ,
   round(avg(tenure),2) AS average_tenure
FROM customers;

SELECT * FROM customers
WHERE tenure = 0;

--CHECK MISSING VALUES
SELECT
    COUNT(*) AS total_records,
    COUNT(customerid) AS customerid_count,
    COUNT(gender) AS gender_count,
    COUNT(tenure) AS tenure_count,
    COUNT(monthlycharges) AS monthlycharges_count,
    COUNT(totalcharges) AS totalcharges_count
FROM customers;

--CREATE BACKUP TABLR -- COPY TABLE
CREATE TABLE customers_backup AS
SELECT *
FROM customers;

SELECT * FROM customers_backup;


SELECT COUNT(*)
FROM customers_backup;


--CHECK DUPLICATE VALUES--
SELECT
    customerid,
    COUNT(*) AS duplicate_count
FROM customers
GROUP BY customerid
HAVING COUNT(*) > 1;

--CHECK NULL VALUE--
SELECT
    COUNT(*) FILTER (
        WHERE gender IS NULL
    ) AS missing_gender,

    COUNT(*) FILTER (
        WHERE tenure IS NULL
    ) AS missing_tenure,

    COUNT(*) FILTER (
        WHERE monthlycharges IS NULL
    ) AS missing_monthlycharges,

    COUNT(*) FILTER (
        WHERE totalcharges IS NULL
    ) AS missing_totalcharges,

    COUNT(*) FILTER (
        WHERE churn IS NULL
    ) AS missing_churn
FROM customers;

SELECT churn ,COUNT(churn) As  MISSING_VALUE
FROM customers_backup
GROUP BY churn
HAVING churn is NULL;

SELECT COUNT(churn) AS missing_churn
FROM customers
WHERE churn IS NULL ;

SELECT customerid , totalcharges ,
    COUNT(*) AS blank_totalcharges
FROM customers
GROUP BY customerid
HAVING TRIM(totalcharges) = '';


SELECT
    COUNT(*) AS blank_totalcharges
FROM customers
WHERE TRIM(GENDER) = '';


SELECT
    customerid,
    totalcharges AS original_value,

    CAST(
        NULLIF(TRIM(totalcharges), '')
        AS NUMERIC(10,2)
    ) AS cleaned_value

FROM customers
LIMIT 15;


SELECT
    gender,
    COUNT(*) AS total_customers
FROM customers
GROUP BY gender
ORDER BY total_customers DESC;


SELECT
    churn,
    COUNT(*) AS total_customers
FROM customers
GROUP BY churn;


SELECT
    contract,
    COUNT(*) AS total_customers
FROM customers
GROUP BY contract;

--CHECK INVALID VALUE--
SELECT
    COUNT(*) FILTER (
        WHERE gender NOT IN ('Male', 'Female')
    ) AS invalid_gender,

    COUNT(*) FILTER (
        WHERE churn NOT IN ('Yes', 'No')
    ) AS invalid_churn,

    COUNT(*) FILTER (
        WHERE contract NOT IN (
            'Month-to-month',
            'One year',
            'Two year'
        )
    ) AS invalid_contract
FROM customers;


--CREATE CLEANED TABLE
CREATE TABLE customers_clean AS
SELECT
    customerid,
    gender,
    seniorcitizen,
    partner,
    dependents,
    tenure,
    phoneservice,
    multiplelines,
    internetservice,
    onlinesecurity,
    onlinebackup,
    deviceprotection,
    techsupport,
    streamingtv,
    streamingmovies,
    contract,
    paperlessbilling,
    paymentmethod,
    monthlycharges,

    CAST(
        NULLIF(TRIM(totalcharges), '')
        AS NUMERIC(10,2)
    ) AS totalcharges,

    churn

FROM customers;


ALTER TABLE customers_clean
ADD PRIMARY KEY (customerid);


SELECT *
FROM customers_clean;


SELECT COUNT(*) AS total_customers
FROM customers_clean;

--NOT RUNNNNN
SELECT customerid , totalcharges ,
    COUNT(*) AS blank_totalcharges
FROM customers_clean
GROUP BY customerid
HAVING TRIM(totalcharges) = '';

--NULL VALUES
SELECT  COUNT(*) FILTER (WHERE totalcharges IS NULL) AS null_value
FROM customers_clean;



SELECT
    COUNT(*) AS total_records,
    COUNT(totalcharges) AS valid_totalcharges,
    COUNT(*) - COUNT(totalcharges) AS missing_totalcharges
FROM customers_clean;


SELECT  count(*) AS total_records ,count(totalcharges) AS total_totalchargesrecord
FROM customers_clean;


--PHASE 5 -- ADAVANCED SQL ANALYASIS
SELECT
    customerid,
    tenure,
    CASE
        WHEN tenure <= 12 THEN 'New Customer'
        WHEN tenure <= 36 THEN 'Medium-Term Customer'
        ELSE 'Long-Term Customer'
    END AS customer_segment
FROM customers_clean
ORDER BY tenure DESC
LIMIT 10;



SELECT COUNT(*) AS total_customers,
    CASE
        WHEN tenure <= 12 THEN 'New Customer'
        WHEN tenure <= 36 THEN 'Medium-Term Customer'
        ELSE 'Long-Term Customer'
    END AS customer_segment
FROM customers_clean
GROUP BY  customer_SEGMENT
ORDER BY total_customers DESC;


SELECT avg(monthlycharges) AS avg_mon
FROM customers_clean;


SELECT
    customerid,
    monthlycharges,
    contract,
    churn
FROM customers_clean
WHERE monthlycharges > (
    SELECT AVG(monthlycharges)
    FROM customers_clean
)
ORDER BY monthlycharges DESC
LIMIT 20;


SELECT
    c.customerid,
    c.contract,
    c.monthlycharges

FROM customers_clean c

WHERE c.monthlycharges > (
    SELECT AVG(c2.monthlycharges)
    FROM customers_clean c2
    WHERE c2.contract = c.contract
)

ORDER BY c.monthlycharges DESC
LIMIT 20;




--churn rate analyasis

SELECT
    contract,
    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    ROUND(
        COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customers_clean
GROUP BY contract
ORDER BY churn_rate_percentage DESC;

--CTE -- CUSTOMER SEGMENT ANALYASIS

WITH customer_segments AS (

    SELECT
        customerid,
        tenure,
        churn,

        CASE
            WHEN tenure <= 12 THEN 'New Customer'
            WHEN tenure <= 36 THEN 'Medium-Term Customer'
            ELSE 'Long-Term Customer'
        END AS segment

    FROM customers_clean
)

SELECT
    segment,
    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    ROUND(
        COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM customer_segments
GROUP BY segment
ORDER BY churn_rate DESC;

SELECT  customerid ,monthlycharges , contract ,
ROW_NUMBER() OVER(PARTITION BY contract ORDER BY monthlycharges DESC) AS row_numbers
FROM customers_clean
;


--divide in groups
SELECT
    customerid,
    monthlycharges,contract ,

    NTILE(4) OVER ( partition by contract
        ORDER BY monthlycharges DESC
    ) AS customer_quartile

FROM customers_clean;


SELECT
    customerid,
    monthlycharges,

    SUM(monthlycharges) OVER (
        ORDER BY customerid
    ) AS running_total

FROM customers_clean
LIMIT 20;

--cte
WITH contract_summary AS (

    SELECT
        contract,
        COUNT(*) AS total_customers,

        SUM(monthlycharges) AS total_monthly_revenue,

        AVG(monthlycharges) AS avg_monthly_charges,

        COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) AS churned_customers

    FROM customers_clean
    GROUP BY contract
),

final_report AS (

    SELECT
        contract,
        total_customers,

        ROUND(total_monthly_revenue, 2)
            AS total_monthly_revenue,

        ROUND(avg_monthly_charges, 2)
            AS avg_monthly_charges,

        churned_customers,

        ROUND(
            churned_customers * 100.0
            / total_customers,
            2
        ) AS churn_rate

    FROM contract_summary
)

SELECT *
FROM final_report
ORDER BY churn_rate DESC;


--BUSINESS ANALYASIS

SELECT
    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    COUNT(*) FILTER (
        WHERE churn = 'No'
    ) AS retained_customers,

    ROUND(
        COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customers_clean;

--Which contract type has the highest churn rate?
SELECT
    contract,
    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    ROUND(
        COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM customers_clean
GROUP BY contract
ORDER BY churn_rate DESC;


SELECT gender, count(*) AS total_customer,
  count(*) FILTER (
WHERE churn = 'Yes'
  ) AS churned_customers,

  count(*) FILTER (
WHERE churn = 'No'
  ) AS notchurned_customers,
  
   count(*) FILTER (
  WHERE churn = 'No'
  )*100.0/count(*) AS percentage_of_notchurned_rate,

  count(*) FILTER (
  WHERE churn = 'Yes'
  )*100.0/count(*) AS percentage_of_churned_rate

  FROM customers_clean
  GROUP BY gender
  order by percentage_of_churned_rate ;

--How much monthly revenue is associated with customers who have churned?
SELECT
    churn,

    COUNT(*) AS total_customers,

    ROUND(
        SUM(monthlycharges), 2
    ) AS total_monthly_charges,

    ROUND(
        AVG(monthlycharges), 2
    ) AS average_monthly_charges

FROM customers_clean
GROUP BY churn;



SELECT
    COUNT(*) AS churned_customers,

    ROUND(
        SUM(monthlycharges), 2
    ) AS monthly_revenue_at_risk,

    ROUND(
        AVG(monthlycharges), 2
    ) AS average_monthly_charge

FROM customers_clean
WHERE churn = 'Yes';

--Which internet service category has the highest customer churn?
SELECT
    internetservice,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    ROUND(
        COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM customers_clean
GROUP BY internetservice
ORDER BY churn_rate DESC;

--Are customers without technical support more likely to leave?
SELECT
    techsupport,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    ROUND(
        COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM customers_clean
GROUP BY techsupport
ORDER BY churn_rate DESC;

--Which payment methods are associated with higher customer churn?
SELECT
    paymentmethod,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    ROUND(
        COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM customers_clean
GROUP BY paymentmethod
ORDER BY churn_rate DESC;


--At what stage of the customer relationship are customers leaving?
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS tenure_group,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE churn = 'Yes'
    ) AS churned_customers,

    ROUND(
        COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) * 100.0 / COUNT(*),
        2
    ) AS churn_rate

FROM customers_clean
GROUP BY tenure_group
ORDER BY MIN(tenure);


--Can we identify customers who have a combination of high monthly charges, short tenure and month-to-month contracts?
SELECT
    customerid,
    tenure,
    contract,
    monthlycharges,
    churn,

    CASE
        WHEN tenure <= 12
             AND contract = 'Month-to-month'
             AND monthlycharges > 70
        THEN 'High Risk Profile'

        WHEN tenure <= 24
             AND contract = 'Month-to-month'
        THEN 'Medium Risk Profile'

        ELSE 'Other Profile'
    END AS risk_category

FROM customers_clean

ORDER BY
    CASE
        WHEN tenure <= 12
             AND contract = 'Month-to-month'
             AND monthlycharges > 70
        THEN 1
        WHEN tenure <= 24
             AND contract = 'Month-to-month'
        THEN 2
        ELSE 3
    END,
    monthlycharges DESC;


--Create the final business summary

WITH business_metrics AS (

    SELECT
        COUNT(*) AS total_customers,

        COUNT(*) FILTER (
            WHERE churn = 'Yes'
        ) AS churned_customers,

        COUNT(*) FILTER (
            WHERE churn = 'No'
        ) AS retained_customers,

        SUM(monthlycharges) AS total_monthly_charges,

        SUM(monthlycharges) FILTER (
            WHERE churn = 'Yes'
        ) AS churned_monthly_charges

    FROM customers_clean
)

SELECT
    total_customers,
    churned_customers,
    retained_customers,

    ROUND(
        churned_customers * 100.0
        / total_customers,
        2
    ) AS churn_rate,

    ROUND(
        total_monthly_charges, 2
    ) AS total_monthly_charges,

    ROUND(
        churned_monthly_charges, 2
    ) AS monthly_charges_at_risk

FROM business_metrics;


SELECT * FROM customers_clean;
