# personal-finance-oracle-db
# Personal Finance Management System (Oracle SQL)

A team database project for IS 320 (Advanced Business Applications) at UMBC, Fall 2026. The system keeps a person's accounts, transactions, budgets, and savings goals in one consistent database instead of scattered apps and spreadsheets.

## What's in this repo
- `Group11_Final_Project-1.sql`: CREATE TABLE, INSERT, 4 SELECT queries, and 2 UPDATE statements
- `Project Proposal - IS 320 (2).png`: final EERD

## Highlights
- **Design:** 6 tables in 3NF (App_User, Account, Transactions, Category, Budget, Financial_Goal), with Income and Expense subtypes
- **Integrity:** PK/FK, NOT NULL, UNIQUE, CHECK, and DEFAULT constraints, plus 6 indexes
- **Data:** 116 rows of made-up sample data for 10 users
- **Analysis:** JOIN and GROUP BY queries showing top spending categories, users over budget, spending per user, and recurring bills
- **Design extensions:** star-schema warehouse, role-based access plan, and a Power BI dashboard mockup

## Tools
Oracle SQL, Lucidchart

*All data is fictional.*
