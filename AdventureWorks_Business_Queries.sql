CREATE SCHEMA IF NOT EXISTS
`databricks_7405610366289996`.gold;

SHOW SCHEMAS IN `databricks_7405610366289996`;

SHOW EXTERNAL LOCATIONS;




CREATE TABLE IF NOT EXISTS
`databricks_7405610366289996`.gold.gold_dim_date
USING DELTA
LOCATION 'abfss://gold@adventurealviya.dfs.core.windows.net/gold_dim_date';

SELECT COUNT(*)
FROM `databricks_7405610366289996`.gold.gold_dim_date;





CREATE TABLE IF NOT EXISTS
`databricks_7405610366289996`.gold.gold_dim_customer
USING DELTA
LOCATION 'abfss://gold@adventurealviya.dfs.core.windows.net/gold_dim_customer';

CREATE TABLE IF NOT EXISTS
`databricks_7405610366289996`.gold.gold_dim_product
USING DELTA
LOCATION 'abfss://gold@adventurealviya.dfs.core.windows.net/gold_dim_product';

CREATE TABLE IF NOT EXISTS
`databricks_7405610366289996`.gold.gold_dim_territory
USING DELTA
LOCATION 'abfss://gold@adventurealviya.dfs.core.windows.net/gold_dim_territory';

CREATE TABLE IF NOT EXISTS
`databricks_7405610366289996`.gold.gold_fact_sales
USING DELTA
LOCATION 'abfss://gold@adventurealviya.dfs.core.windows.net/gold_fact_sales';

CREATE TABLE IF NOT EXISTS
`databricks_7405610366289996`.gold.gold_fact_returns
USING DELTA
LOCATION 'abfss://gold@adventurealviya.dfs.core.windows.net/gold_fact_returns';


SHOW TABLES IN
`databricks_7405610366289996`.gold;



SELECT 'gold_dim_date' AS table_name, COUNT(*) AS total_rows
FROM databricks_7405610366289996.gold.gold_dim_date

UNION ALL
SELECT 'gold_dim_customer', COUNT(*)
FROM databricks_7405610366289996.gold.gold_dim_customer

UNION ALL
SELECT 'gold_dim_product', COUNT(*)
FROM databricks_7405610366289996.gold.gold_dim_product

UNION ALL
SELECT 'gold_dim_territory', COUNT(*)
FROM databricks_7405610366289996.gold.gold_dim_territory

UNION ALL
SELECT 'gold_fact_sales', COUNT(*)
FROM databricks_7405610366289996.gold.gold_fact_sales

UNION ALL
SELECT 'gold_fact_returns', COUNT(*)
FROM databricks_7405610366289996.gold.gold_fact_returns;