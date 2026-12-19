
-- Assignment 02: SQL Data Profiling
-- Project: Enterprise Payment Data Engineering Platform
-- Source: Google FraudFinder

-- 1. Total transaction count
SELECT COUNT(*) AS total_transactions
FROM `cymbal-fraudfinder.tx.tx`;

-- 2. Missing value validation
SELECT
  COUNT(*) AS total_rows,
  COUNTIF(TX_ID IS NULL) AS missing_tx_id,
  COUNTIF(TX_TS IS NULL) AS missing_timestamp,
  COUNTIF(CUSTOMER_ID IS NULL) AS missing_customer_id,
  COUNTIF(TERMINAL_ID IS NULL) AS missing_terminal_id,
  COUNTIF(TX_AMOUNT IS NULL) AS missing_amount
FROM `cymbal-fraudfinder.tx.tx`;

-- 3. Duplicate transaction ID validation
SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT TX_ID) AS unique_tx_ids,
  COUNT(*) - COUNT(DISTINCT TX_ID) AS duplicate_count
FROM `cymbal-fraudfinder.tx.tx`;

-- 4. Transaction amount analysis
SELECT
  MIN(TX_AMOUNT) AS minimum_amount,
  MAX(TX_AMOUNT) AS maximum_amount,
  AVG(TX_AMOUNT) AS average_amount,
  SUM(TX_AMOUNT) AS total_transaction_value
FROM `cymbal-fraudfinder.tx.tx`;

-- 5. Transaction timestamp range
SELECT
  MIN(TX_TS) AS first_transaction,
  MAX(TX_TS) AS latest_transaction
FROM `cymbal-fraudfinder.tx.tx`;

-- 6. Customer and terminal relationship validation
SELECT
  COUNT(*) AS total_transactions,
  COUNTIF(c.CUSTOMER_ID IS NULL) AS unmatched_customers,
  COUNTIF(t.TERMINAL_ID IS NULL) AS unmatched_terminals
FROM `cymbal-fraudfinder.tx.tx` AS tx
LEFT JOIN `cymbal-fraudfinder.demographics.customers` AS c
  ON tx.CUSTOMER_ID = c.CUSTOMER_ID
LEFT JOIN `cymbal-fraudfinder.demographics.terminals` AS t
  ON tx.TERMINAL_ID = t.TERMINAL_ID;

-- 7. Fraud label profiling
SELECT
  COUNT(*) AS total_label_rows,
  COUNT(DISTINCT TX_ID) AS unique_label_ids,
  COUNTIF(TX_FRAUD = 1) AS fraud_label_count,
  COUNTIF(TX_FRAUD = 0) AS normal_label_count,
  COUNTIF(TX_FRAUD IS NULL) AS missing_labels
FROM `cymbal-fraudfinder.tx.txlabels`;

-- 8. Label-to-transaction relationship validation
SELECT
  COUNT(*) AS total_label_records,
  COUNTIF(tx.TX_ID IS NULL) AS unmatched_transaction_ids
FROM `cymbal-fraudfinder.tx.txlabels` AS labels
LEFT JOIN `cymbal-fraudfinder.tx.tx` AS tx
  ON labels.TX_ID = tx.TX_ID;
