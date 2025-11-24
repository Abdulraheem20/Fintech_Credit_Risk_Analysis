/* 
Project Title: Credit Risk & Pricing Analysis by Grade
By Abdul-Raheem Taiwo Raimi
*/

/* 
The code below is to create a table which contains the column  names 
in the table in the order in which it is contained in the data, which will 
be imported.
*/
CREATE TABLE loan_portfolio (
    id VARCHAR(50),
    loan_amnt DECIMAL(15, 2),
    int_rate DECIMAL(10, 2),
    grade VARCHAR(10),
    home_ownership VARCHAR(50),
    annual_inc DECIMAL(15, 2),
    loan_status VARCHAR(50),
    purpose VARCHAR(100),
    dti DECIMAL(10, 2),
    fico_range_low INT,
    fico_range_high INT
);
/*
Having created the table successfully, I imported the data by navigating
to the already created table name, right-clicked on it, and then 
left-clicked on "import/export Data..." 
*/

/*
This query summarizes loan performance by grade.

It calculates:
- total_loans: count of all loans within each grade
- avg_interest_rate: average interest rate per grade
- defaulted_loans: number of loans marked as 'Charged Off'
- default_rate_percent: (defaulted_loans / total_loans) * 100

The results help in assessing credit risk behavior across grades. 
*/
SELECT 
    grade, 
    COUNT(id) as total_loans,
    AVG(int_rate) as avg_interest_rate,
    SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END) as defaulted_loans,
    ROUND(
        (SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END)::decimal / COUNT(id)) * 100, 
    2) as default_rate_percent
FROM loan_portfolio
GROUP BY grade
ORDER BY grade;