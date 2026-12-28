CREATE OR REPLACE TABLE sales AS
SELECT * FROM read_csv_auto("F:\GitHub Repo\archive\card_transdata.csv", auto_detect = true);

SELECT * FROM memory.main.sales LIMIT 100;

ATTACH IF NOT EXISTS 'F:/GitHub Repo/ml_tutorial_book/practice.duckdb' AS practice;

CREATE OR REPLACE TABLE practice.main.sales AS
SELECT *
FROM read_csv_auto('F:/GitHub Repo/archive/card_transdata.csv');

SELECT * FROM practice.main.sales LIMIT 100;

