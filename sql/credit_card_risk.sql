
/*
===========================================================
PROJECT: BANKING CREDIT RISK & DEFAULT ANALYTICS
DATABASE: banking_credit_risk
TABLE: credit_card_default_clean
TOOLS: PostgreSQL, SQL, Power BI

OBJECTIVE:
Analyze credit card customer default behaviour,
demographic patterns and credit risk indicators.
===========================================================
*/


/*
===========================================================
SECTION 1: DATA VALIDATION
===========================================================
*/

-- 1.1 Total customer records
SELECT COUNT(*) AS total_customers
FROM credit_card_default_clean;

-- 1.2 Unique customer records
SELECT COUNT(DISTINCT id) AS unique_customers
FROM credit_card_default_clean;

-- 1.3 Identify duplicate customer IDs
SELECT id, COUNT(*) AS duplicate_count
FROM credit_card_default_clean
GROUP BY id
HAVING COUNT(*) > 1;


/*
===========================================================
SECTION 2: OVERALL KPI ANALYSIS
===========================================================
*/

-- 2.1 Total customers, defaulted customers and default rate
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (
        WHERE default_payment_next_month = 1
    ) AS total_defaulted,
    ROUND(
        AVG(default_payment_next_month) * 100,
        2
    ) AS default_rate
FROM credit_card_default_clean;


/*
===========================================================
SECTION 3: AGE-WISE DEFAULT ANALYSIS
===========================================================
*/

-- 3.1 Defaulted customers by age group
SELECT
    CASE
        WHEN age BETWEEN 21 AND 30 THEN '21-30'
        WHEN age BETWEEN 31 AND 40 THEN '31-40'
        WHEN age BETWEEN 41 AND 50 THEN '41-50'
        WHEN age BETWEEN 51 AND 60 THEN '51-60'
        ELSE 'Above 60'
    END AS age_group,
    COUNT(*) AS defaulted_customers
FROM credit_card_default_clean
WHERE default_payment_next_month = 1
GROUP BY 1
ORDER BY MIN(age);


/*
===========================================================
SECTION 4: GENDER-WISE DEFAULT ANALYSIS
===========================================================
*/

-- 4.1 Defaulted customers by gender
-- Dataset coding: 1 = Male, 2 = Female

SELECT
    CASE
        WHEN sex = 1 THEN 'Male'
        WHEN sex = 2 THEN 'Female'
        ELSE 'Other'
    END AS gender,
    COUNT(*) AS defaulted_customers
FROM credit_card_default_clean
WHERE default_payment_next_month = 1
GROUP BY sex
ORDER BY sex;


/*
===========================================================
SECTION 5: EDUCATION-WISE DEFAULT ANALYSIS
===========================================================
*/

-- 5.1 Default rate by education category

SELECT
    education,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (
        WHERE default_payment_next_month = 1
    ) AS defaulted_customers,
    ROUND(
        AVG(default_payment_next_month) * 100,
        2
    ) AS default_rate
FROM credit_card_default_clean
GROUP BY education
ORDER BY default_rate DESC;


/*
===========================================================
SECTION 6: MARRIAGE-WISE DEFAULT ANALYSIS
===========================================================
*/

-- 6.1 Default rate by marital status

SELECT
    marriage,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (
        WHERE default_payment_next_month = 1
    ) AS defaulted_customers,
    ROUND(
        AVG(default_payment_next_month) * 100,
        2
    ) AS default_rate
FROM credit_card_default_clean
GROUP BY marriage
ORDER BY default_rate DESC;


/*
===========================================================
SECTION 7: CREDIT LIMIT ANALYSIS
===========================================================
*/

-- 7.1 Default analysis by credit limit segment

SELECT
    CASE
        WHEN limit_bal < 50000 THEN 'Below 50K'
        WHEN limit_bal < 100000 THEN '50K-100K'
        WHEN limit_bal < 200000 THEN '100K-200K'
        WHEN limit_bal < 300000 THEN '200K-300K'
        ELSE 'Above 300K'
    END AS credit_limit_segment,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE default_payment_next_month = 1
    ) AS defaulted_customers,

    ROUND(
        AVG(default_payment_next_month) * 100,
        2
    ) AS default_rate

FROM credit_card_default_clean
GROUP BY 1
ORDER BY MIN(limit_bal);


/*
===========================================================
SECTION 8: REPAYMENT STATUS ANALYSIS
===========================================================
*/

-- 8.1 Default rate by latest repayment status

SELECT
    pay_0 AS repayment_status,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE default_payment_next_month = 1
    ) AS defaulted_customers,

    ROUND(
        AVG(default_payment_next_month) * 100,
        2
    ) AS default_rate

FROM credit_card_default_clean
GROUP BY pay_0
ORDER BY pay_0;


/*
===========================================================
SECTION 9: AVERAGE BILL AMOUNT ANALYSIS
===========================================================
*/

-- 9.1 Average bill amount across six months

SELECT
    ROUND(AVG(bill_amt1), 2) AS avg_bill_month_1,
    ROUND(AVG(bill_amt2), 2) AS avg_bill_month_2,
    ROUND(AVG(bill_amt3), 2) AS avg_bill_month_3,
    ROUND(AVG(bill_amt4), 2) AS avg_bill_month_4,
    ROUND(AVG(bill_amt5), 2) AS avg_bill_month_5,
    ROUND(AVG(bill_amt6), 2) AS avg_bill_month_6
FROM credit_card_default_clean;


/*
===========================================================
SECTION 10: AVERAGE PAYMENT AMOUNT ANALYSIS
===========================================================
*/

-- 10.1 Average payment amount across six months

SELECT
    ROUND(AVG(pay_amt1), 2) AS avg_payment_month_1,
    ROUND(AVG(pay_amt2), 2) AS avg_payment_month_2,
    ROUND(AVG(pay_amt3), 2) AS avg_payment_month_3,
    ROUND(AVG(pay_amt4), 2) AS avg_payment_month_4,
    ROUND(AVG(pay_amt5), 2) AS avg_payment_month_5,
    ROUND(AVG(pay_amt6), 2) AS avg_payment_month_6
FROM credit_card_default_clean;


/*
===========================================================
SECTION 11: HIGH-RISK CUSTOMER ANALYSIS
===========================================================
*/

-- 11.1 Customers with delayed repayment in latest month

SELECT
    id,
    limit_bal,
    age,
    pay_0,
    bill_amt1,
    pay_amt1,
    default_payment_next_month
FROM credit_card_default_clean
WHERE pay_0 > 0
ORDER BY pay_0 DESC, limit_bal DESC;


/*
===========================================================
SECTION 12: DELAYED VS NON-DELAYED CUSTOMER ANALYSIS
===========================================================
*/

-- 12.1 Compare default rates based on latest repayment behaviour

SELECT
    CASE
        WHEN pay_0 > 0 THEN 'Delayed Payment'
        ELSE 'No Positive Payment Delay'
    END AS repayment_category,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE default_payment_next_month = 1
    ) AS defaulted_customers,

    ROUND(
        AVG(default_payment_next_month) * 100,
        2
    ) AS default_rate

FROM credit_card_default_clean
GROUP BY 1
ORDER BY default_rate DESC;


/*
===========================================================
END OF SQL ANALYSIS
===========================================================
*/
