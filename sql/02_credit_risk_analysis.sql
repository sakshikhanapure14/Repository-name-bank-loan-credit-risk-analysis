-- ============================================================================
-- Project 2 - Step 2B: Credit Risk & Loan Default SQL Analysis
-- ============================================================================
USE credit_risk_db;

-- 1. Executive Portfolio KPI Summary
SELECT
    COUNT(*) AS total_applications,
    SUM(loan_amnt) AS total_loan_exposure,
    ROUND(AVG(loan_amnt), 2) AS avg_loan_amount,
    ROUND(AVG(loan_int_rate), 2) AS avg_interest_rate_pct,
    SUM(loan_status) AS total_defaults,
    ROUND(SUM(loan_status) * 100.0 / COUNT(*), 2) AS overall_default_rate_pct
FROM loan_applications;


-- 2. Default Rate & Exposure by Loan Grade (A = Lowest Risk -> G = Highest Risk)
SELECT
    loan_grade,
    COUNT(*) AS total_loans,
    SUM(loan_status) AS defaulted_loans,
    ROUND(SUM(loan_status) * 100.0 / COUNT(*), 2) AS default_rate_pct,
    ROUND(AVG(loan_int_rate), 2) AS avg_interest_rate,
    SUM(CASE WHEN loan_status = 1 THEN loan_amnt ELSE 0 END) AS defaulted_amount
FROM loan_applications
GROUP BY loan_grade
ORDER BY loan_grade;


-- 3. Default Rate by Loan Purpose (Intent)
SELECT
    loan_intent,
    COUNT(*) AS total_loans,
    SUM(loan_status) AS defaulted_loans,
    ROUND(SUM(loan_status) * 100.0 / COUNT(*), 2) AS default_rate_pct,
    ROUND(AVG(loan_amnt), 2) AS avg_loan_amount
FROM loan_applications
GROUP BY loan_intent
ORDER BY default_rate_pct DESC;


-- 4. Default Rate by Home Ownership Status
SELECT
    person_home_ownership,
    COUNT(*) AS total_loans,
    SUM(loan_status) AS defaulted_loans,
    ROUND(SUM(loan_status) * 100.0 / COUNT(*), 2) AS default_rate_pct,
    ROUND(AVG(person_income), 2) AS avg_applicant_income
FROM loan_applications
GROUP BY person_home_ownership
ORDER BY default_rate_pct DESC;


-- 5. Debt-to-Income (Loan Percent of Income) Risk Thresholds
WITH dti_buckets AS (
    SELECT
        *,
        CASE
            WHEN loan_percent_income < 0.15 THEN '1. Low (<15%)'
            WHEN loan_percent_income < 0.30 THEN '2. Moderate (15%-30%)'
            WHEN loan_percent_income < 0.45 THEN '3. High (30%-45%)'
            ELSE '4. Critical (45%+)'
        END AS dti_tier
    FROM loan_applications
)
SELECT
    dti_tier,
    COUNT(*) AS total_loans,
    SUM(loan_status) AS defaulted_loans,
    ROUND(SUM(loan_status) * 100.0 / COUNT(*), 2) AS default_rate_pct
FROM dti_buckets
GROUP BY dti_tier
ORDER BY dti_tier;


-- 6. Default Rate by Applicant Income Tier & Prior Historical Default
SELECT
    CASE
        WHEN person_income < 35000 THEN '1. Low (<35K)'
        WHEN person_income < 75000 THEN '2. Middle (35K-75K)'
        WHEN person_income < 150000 THEN '3. High (75K-150K)'
        ELSE '4. Very High (150K+)'
    END AS income_tier,
    cb_person_default_on_file AS prior_default_flag,
    COUNT(*) AS total_loans,
    ROUND(SUM(loan_status) * 100.0 / COUNT(*), 2) AS default_rate_pct
FROM loan_applications
GROUP BY income_tier, cb_person_default_on_file
ORDER BY income_tier, cb_person_default_on_file;


-- 7. Highest-Risk Grade + Intent Combinations (DENSE_RANK Window Function)
WITH segment_risk AS (
    SELECT
        loan_grade,
        loan_intent,
        COUNT(*) AS total_loans,
        ROUND(SUM(loan_status) * 100.0 / COUNT(*), 2) AS default_rate_pct
    FROM loan_applications
    GROUP BY loan_grade, loan_intent
    HAVING COUNT(*) >= 50
)
SELECT
    DENSE_RANK() OVER (ORDER BY default_rate_pct DESC) AS risk_rank,
    loan_grade,
    loan_intent,
    total_loans,
    default_rate_pct
FROM segment_risk
ORDER BY risk_rank
LIMIT 10;
