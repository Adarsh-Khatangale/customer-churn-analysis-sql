
CREATE OR REPLACE VIEW vw_churn_summary AS
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    COUNT(*) FILTER (WHERE churn = 'No') AS retained_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM customers_clean;

SELECT *
FROM vw_churn_summary;


--Create a contract-wise churn view

CREATE OR REPLACE VIEW vw_contract_churn AS
SELECT
    contract,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM customers_clean
GROUP BY contract;

SELECT *
FROM vw_contract_churn
ORDER BY churn_rate_percentage DESC;


--Create a customer segmentation view

CREATE OR REPLACE VIEW vw_customer_segments AS
SELECT
    customerid,
    tenure,
    monthlycharges,
    contract,
    internetservice,
    churn,
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS tenure_segment
FROM customers_clean;


SELECT
    tenure_segment,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM vw_customer_segments
GROUP BY tenure_segment
ORDER BY MIN(tenure);


--Create a monthly charges analysis view

CREATE OR REPLACE VIEW vw_charges_analysis AS
SELECT
    churn,
    COUNT(*) AS total_customers,
    ROUND(AVG(monthlycharges), 2) AS average_monthly_charges,
    ROUND(SUM(monthlycharges), 2) AS total_monthly_charges
FROM customers_clean
GROUP BY churn;


SELECT *
FROM vw_charges_analysis
ORDER BY churn;

--Check that all views were created

SELECT table_name
FROM information_schema.views
WHERE table_schema = 'public'
  AND table_name IN (
      'vw_churn_summary',
      'vw_contract_churn',
      'vw_customer_segments',
      'vw_charges_analysis'
  )
ORDER BY table_name;

