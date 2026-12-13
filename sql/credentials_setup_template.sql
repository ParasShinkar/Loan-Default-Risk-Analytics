-- SAFE TEMPLATE ONLY: configure credentials securely in your own environment.
-- Never commit real passwords or grant sysadmin access for a reporting account.
-- Use a dedicated least-privilege login and store its secret outside source control.

-- Example (replace placeholders locally; do not commit populated values):
-- CREATE LOGIN [reporting_user] WITH PASSWORD = '<USE_A_SECRET_FROM_A_SECURE_SECRET_STORE>';
-- USE [Loan];
-- CREATE USER [reporting_user] FOR LOGIN [reporting_user];
-- ALTER ROLE [db_datareader] ADD MEMBER [reporting_user];
-- GRANT SELECT ON SCHEMA::dbo TO [reporting_user];

-- Original credential-bearing script was intentionally not included.
