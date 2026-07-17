# E-Commerce Customer Churn Detector

SQL-based analysis of 5,630 e-commerce customers to identify which behavioral factors most strongly predict churn, culminating in a risk-segmentation model that isolates a customer group churning at 3x the company average.

## Business Question

Which customers are showing signs of churn risk, and what behavioral patterns distinguish customers who churn from those who stay?

## Dataset

This project uses a publicly available E-Commerce Customer Churn dataset containing 5,630 customer records across 20 attributes, including tenure, satisfaction scores, complaint history, marital status, and whether the customer churned (`Churn`).

Of the 5,630 customers, 948 (16.84%) churned. The dataset originally contained 1,856 missing values spread across 7 numeric columns.

The original, unmodified file is included as `E Commerce Dataset.xlsx` (contains a data dictionary sheet alongside the raw data).

## Tools Used

- **MySQL / MySQL Workbench** — database creation, data import, and all SQL analysis
- **Microsoft Excel** — light preprocessing before database import
- **Microsoft Power BI Desktop** — connected live to MySQL as a data source; dashboard, DAX measures, and calculated columns

## Process

1. Verified the dataset's structure and confirmed 1,856 missing values across 7 columns before import.
2. Created a MySQL database (`ecommerce_churn`) and imported the customer data into a `customers` table.
3. **Caught and fixed a data-loss bug during import**: MySQL's import wizard was silently skipping any row containing a blank cell, dropping 1,856 of 5,630 rows (33%) instead of importing them with proper `NULL` values. Diagnosed the cause, converted blank cells to literal `NULL` text in the source file, and re-imported — recovering all 5,630 rows.
4. Wrote a series of SQL queries using `SELECT`, `WHERE`, `GROUP BY`, `SUM()`, `COUNT()`, `AVG()`, and `ROUND()` to calculate churn rates across multiple factors (see `churn_analysis_queries.sql`).
5. Combined two factors using a `CASE WHEN` statement to build a three-tier customer risk model (High / Medium / Low Risk).
6. Connected Power BI directly to the live MySQL database and rebuilt the risk logic as a DAX calculated column, plus a DAX measure for overall churn rate — cross-verifying that both tools produced identical results.

## Key Findings

- **Overall churn rate is 16.84%** across all 5,630 customers.
- **Customers who filed a complaint churn at 31.67%**, compared to 10.93% for those who didn't — roughly 3 times higher.
- **Churned customers have far shorter tenure**: an average of 3.38 months, compared to 11.5 months for retained customers.
- **Single customers churn at 26.73%**, more than double the rate of Married customers (11.52%).
- **Combined risk finding**: customers who are both Single and have filed a complaint churn at **50.98%** — roughly 3 times the overall baseline. This "High Risk" segment represents 510 customers, a focused, addressable group.
- A three-tier risk model built directly in SQL cleanly separates customers: **High Risk (50.98% churn, n=510) → Medium Risk (22.67% churn, n=1,094) → Low Risk (10.93% churn, n=4,026)** — each tier roughly doubling the churn rate of the tier below it.

## Dashboard

![E-Commerce Churn Dashboard](dashboard-screenshot.png)

The full interactive file (`ecommerce-churn-dashboard.pbix`), connected live to the MySQL database, is included in this repository. All SQL queries used in the analysis are available in `churn_analysis_queries.sql`.

## Recommendation

Customers who are single and have filed a complaint are the highest-risk group for churn, leaving at a rate of 51% — roughly three times the company's overall churn rate of 16.84%. This group represents 510 customers out of the full customer base, a small enough segment for focused, targeted action.

The company should launch a targeted retention campaign aimed specifically at customers matching this "Single + Complained" profile — for example, priority customer support follow-up, personalized discounts, or a proactive check-in call after a complaint is filed. Since churned customers also tend to leave early (averaging 3.38 months of tenure vs. 11.5 months for retained customers), this outreach should happen quickly, ideally within a customer's first few months.

## Limitations

This analysis shows correlation, not proof of cause — we can't say for certain that being single or filing a complaint directly causes someone to churn. A small controlled test (offering the retention outreach to some at-risk customers but not others, then comparing results) would help confirm whether this intervention actually reduces churn before rolling it out company-wide.
