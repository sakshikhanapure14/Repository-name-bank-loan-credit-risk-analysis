-- ============================================================================
-- Project 2 - Step 2A: Create Database & Load Credit Risk CSV in MySQL
-- ============================================================================

CREATE DATABASE IF NOT EXISTS credit_risk_db;
USE credit_risk_db;

DROP TABLE IF EXISTS loan_applications;

CREATE TABLE loan_applications (
    application_id INT AUTO_INCREMENT PRIMARY KEY,
    person_age INT NULL,
    person_income INT NULL,
    person_home_ownership VARCHAR(20),
    person_emp_length DECIMAL(5, 2) NULL,
    loan_intent VARCHAR(40),
    loan_grade CHAR(1),
    loan_amnt INT NULL,
    loan_int_rate DECIMAL(5, 2) NULL,
    loan_status TINYINT NOT NULL, -- 0 = Repaid / Non-Default, 1 = Default
    loan_percent_income DECIMAL(5, 2) NULL,
    cb_person_default_on_file CHAR(1),
    cb_person_cred_hist_length INT NULL,
    INDEX idx_grade (loan_grade),
    INDEX idx_intent (loan_intent),
    INDEX idx_status (loan_status)
);

-- Fast CSV Load (ensure OPT_LOCAL_INFILE=1 is enabled on your MySQL connection)
SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/Users/Anand Computers/Desktop/Python Class/DA/Major projects/p2/credit_risk_dataset.csv'
INTO TABLE loan_applications
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(@age, @income, person_home_ownership, @emp_len, loan_intent, loan_grade,
 @amnt, @int_rate, @status, @pct_inc, cb_person_default_on_file, @cred_hist)
SET
    person_age                 = NULLIF(@age, ''),
    person_income              = NULLIF(@income, ''),
    person_emp_length          = NULLIF(@emp_len, ''),
    loan_amnt                  = NULLIF(@amnt, ''),
    loan_int_rate              = NULLIF(@int_rate, ''),
    loan_status                = NULLIF(@status, ''),
    loan_percent_income        = NULLIF(@pct_inc, ''),
    cb_person_cred_hist_length = NULLIF(REPLACE(@cred_hist, '\r', ''), '');

-- Verify load
SELECT COUNT(*) AS total_rows, SUM(loan_status) AS total_defaults FROM loan_applications;
SELECT * FROM loan_applications LIMIT 10;
