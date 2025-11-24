# End-to-End Fintech Credit Risk Pipeline

## Business Problem

A fintech lender needed to validate their risk grading system and identify high-loss borrower segments to minimize default rates.

## My Solution

I built a full-stack data pipeline to analyze over 1 million loan records, utilizing both SQL for warehousing, Python for statistical validation and powerBI to create an interactive dashboard.

1. **ETL & Automation:** Automated extraction of large datasets (1.6GB) using PowerShell and Python scripting.
2. **Warehousing:** Designed a PostgreSQL database schema to store and structure loan data.
3. **Statistical Validation (Python):** Used Pandas and Seaborn to generate correlation matrices, confirming that Interest Rate (0.31) is a stronger predictor of default than Income (-0.03).
4. **Interactive Dashboard (Power BI):** Developed a dynamic dashboard allowing executives to filter "Expected Loss" vs. "Actual Loss" across borrower profiles, and see through the insightful trend in the data.

## Key Insights

- **Risk Validation:** The default rate correlates perfectly with credit grades (Grade A: ~5% vs. Grade G: ~56%), validating the bank's pricing model.
- **Profitability Gap:** "Small Business" loans have the highest default rate (25%), suggesting a need for stricter lending criteria in that sector.
- **Home Ownership:** Renters are 15% more likely to default than homeowners.

## Tools & Technologies

- **Excel:** Preliminary data auditing and quality assurance.
- **PowerShell:** Automated chunking and ETL of large-scale CSV datasets (1.6GB).
- **PostgreSQL (SQL):** Data warehousing, schema design, and risk metric aggregation.
- **Python (Pandas, Seaborn, Matplotlib):** Statistical validation, correlation analysis, and advanced data visualization.
- **Power BI (DAX):** Development of interactive executive dashboards and business logic modeling.
