# Loan Default and Risk Analytics (Power BI)

A three-page Power BI report on a loan-default dataset of 255,347 loans (2013-2018). It looks at who borrows, how much, and which borrower groups default more often.

> **Course context:** this report was built while following a Power BI / DAX course. <!-- Edit: add what you did yourself, e.g. extra measures, layout changes, the SQL/dataflow setup. -->

## Business question
Which borrower characteristics (employment type, age, credit score, co-signer, and so on) are associated with higher default rates, and how do loan volumes and defaults change year over year?

## Data
- **Source:** see `documentation/loan_dataset_source.xlsx` for the download link. The CSV is not stored in this repo because of its size (about 26 MB) and to avoid redistributing data without confirmed permission.
- **Size:** 255,347 rows, 19 columns, 6 years of loans (Jan 2013 - Dec 2018).
- **Key columns:** `LoanID`, `Age`, `Income`, `LoanAmount`, `CreditScore`, `MonthsEmployed`, `InterestRate`, `LoanTerm`, `DTIRatio`, `Education`, `EmploymentType`, `MaritalStatus`, `HasMortgage`, `HasDependents`, `LoanPurpose`, `HasCoSigner`, `Default` (0/1), loan date.
- **Data note:** the date column is headed `Loan Date (DD/MM/YYYY)` but the values are month-first (for example `10/15/2018`). Parse it as `M/D/YYYY`.

## What the report contains
**Page 1 - Loan Default & overview**
Default Rate by Year, Loan Amount by Purpose, Default Rate by Employment Type, Average Loan by Age Group, Average Income by Employment Type.

**Page 2 - Applicant Demographics & Financial Profile**
Total Loan (Adults) by Credit Score, Median Loan Amount by Credit Score Category, Total Loan (Middle-Age Adults) by Has Mortgage / Has Dependents, Average Loan Amount (High Credit) by Age Group and Marital Status, Number of Loans by Education.

**Page 3 - Financial Risk Metrics**
Year-over-year loan amount change, year-over-year default loans change, YTD loan amount by credit score category and marital status, and a decomposition tree (Employment Type > Income Bracket > Loan Amount).

**Derived fields and measures used:** `Year`, `Age Groups`, `Credit Score Category`, `Income Bracket`, Default Rate (by year / employment type), Average Loan by Age Group, Average Income by Employment Type, Total Loan Adults, Median Loan Amount, Average Loan Amt High Credit, Number of Loans, YOY Loan Amount Change, YOY Default Loans Change, YTD Loan Amount.

## Findings computed from the dataset
Calculated directly from `loan_default.csv`. These come from the data, not from reading dashboard cards.

| Metric | Value |
|---|---|
| Loans / defaults | 255,347 / 29,653 |
| Overall default rate | 11.61% |
| Average loan amount | 127,579 |
| Average income | 82,499 |
| Average credit score | 574 |

**Default rate by group** (associations only, not causes):

| Group | Default rate |
|---|---|
| Unemployed | 13.55% |
| Part-time | 11.97% |
| Self-employed | 11.46% |
| Full-time | 9.46% |
| Has co-signer: No / Yes | 12.87% / 10.36% |
| Age 18-25 | 20.76% |
| Age 26-35 | 16.08% |
| Age 36-45 | 11.55% |
| Age 46-55 | 8.45% |
| Age 56-69 | 5.50% |
| Credit score 300-500 | 12.77% |
| Credit score 701-850 | 10.21% |

Default rate is highest for younger borrowers and for unemployed borrowers, and lowest for full-time employed borrowers. Loans with a co-signer default less often.

## Limitations
- Default rate is almost flat by year (11.50% to 11.75% from 2013 to 2018), so year-over-year trends in this dataset are weak. The data looks like a sample or synthetic dataset, so results illustrate the method and do not describe a real lender.
- Differences between groups are associations in one dataset and do not show cause.
- The report was built following a course.

## Repository structure
```
power-bi/        Power BI report (.pbix)
sql/             credentials template only (no real credentials)
documentation/   dataset source link
```

## How to open
1. Download the dataset from the link in `documentation/loan_dataset_source.xlsx`.
2. Open `power-bi/loan_default_risk_dashboard.pbix` in Power BI Desktop.
3. Point the data source to your local copy of the CSV, then refresh.

## Security note
The SQL file here is a template with placeholders. No passwords, server names or connection strings are stored in this repo.

## Author
Paras Shinkar
