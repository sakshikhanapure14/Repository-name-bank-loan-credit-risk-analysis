# Bank Loan Default Risk & Credit Scoring Analysis

An end-to-end Credit Risk & Predictive Analytics project analyzing ~32,500 loan applications using **MySQL**, **Python (Scikit-learn)**, **Microsoft Excel**, and **Power BI**.

---

## Business Problem
Banks face financial losses when borrowers default on loans. The goal of this project is to identify key risk drivers (loan grade, debt-to-income ratio, loan purpose, home ownership) and build a machine learning risk-scoring model to flag high-risk applications before approval.

## Tech Stack
* **SQL (MySQL):** Risk cohort queries across loan grades, income tiers, DTI buckets & `DENSE_RANK()` risk combinations
* **Python:** `Pandas`, `NumPy`, `Matplotlib`, `Seaborn`, `Scikit-learn` (Logistic Regression & Random Forest with class balancing + ROC-AUC evaluation)
* **Excel:** Formula-driven risk audit (`COUNTIFS`, `SUMIF`, `AVERAGEIF`) & chart validation
* **Power BI:** 2-page interactive Credit Risk Dashboard with custom DAX KPIs

---

## Project Structure
```text
├── sql/
│   ├── 01_create_and_load_credit_risk.sql   # MySQL table schema & fast load
│   └── 02_credit_risk_analysis.sql          # 7 credit risk & underwriting SQL queries
├── notebooks/
│   └── 01_credit_risk_eda_and_model.ipynb   # Cleaning, EDA, Logistic Regression & Random Forest
├── excel/
│   ├── build_excel_audit.py                 # Automated Excel formula & chart builder
│   └── credit_risk_audit.xlsx               # Live formula risk audit workbook
├── powerbi/
│   ├── credit_risk_dashboard.pbix           # 2-page interactive Power BI report
│   └── dax_measures.txt                     # Custom DAX measures
└── images/
    ├── page1_portfolio_risk.png
    └── page2_ml_borrower_risk.png
```

---

## Power BI Dashboard Previews

### 1. Portfolio Risk Overview
![Portfolio Risk Overview](images/page1_portfolio_risk.png)

### 2. Borrower Profile & ML Risk Insights
![ML & Borrower Risk](images/page2_ml_borrower_risk.png)

---

## Key Insights & Recommendations

* **Portfolio Exposure:** Analyzed 106 loan applications totaling 1M with an overall default rate of 0.31.
* **Key Risk Drivers:** Higher loan grades and critical Debt-to-Income ratios (`loan_percent_income > 30%`) show sharply elevated default rates.
* **ML Risk Scoring:** Trained a balanced **Random Forest** classifier achieving ROC-AUC to bucket applicants into *Low*, *Medium*, and *High Risk* tiers for stricter underwriting review.

---

## Dataset Source
[Credit Risk Dataset (Kaggle)](https://www.kaggle.com/datasets/laotse/credit-risk-dataset)
