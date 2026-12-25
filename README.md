# SQL Data Profiling — Payment Transactions (BigQuery)

Data profiling of payment transaction data using **SQL in Google BigQuery**, covering transaction volume, missing values, duplicate records, transaction amounts, timestamps, customer and terminal relationships, and fraud label validation.

**Career track:** Data Engineer

## What this project does

Before building pipelines or fraud models, the source data must be understood. These queries profile payment transactions to check completeness, consistency and relationships, supporting the [Enterprise Payment Data Engineering & Fraud Analytics](https://github.com/mathiha-amreen-mu-data/Enterprise-Payment-Data-Engineering-Fraud-Analytics-Platform) project.

## Tools used

- **SQL** — profiling and validation queries (`assignment-02-data-profiling.sql`)
- **Google BigQuery** — cloud data warehouse

## How it works

1. **Volume checks** — row counts and transaction totals.
2. **Missing-value checks** — null counts per important column.
3. **Duplicate checks** — repeated transaction records/IDs.
4. **Amount & timestamp checks** — value ranges and time coverage.
5. **Relationship checks** — customer and terminal references.
6. **Fraud label validation** — consistency of fraud flags for analysis.

## How to run

Open the BigQuery console, select your project/dataset containing the transaction table, paste the queries from `assignment-02-data-profiling.sql`, update the table name if needed, and run them section by section.

## Key learnings

- Profiling first reveals data issues that would otherwise break pipelines and analysis.
- Fraud labels must be validated before they are trusted for analytics.

## Author

**Mathiha Amreen M U** — Data Engineer | Data Analyst · [LinkedIn](https://www.linkedin.com/in/mathiha-amreen-mu-data/)
