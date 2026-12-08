-- Identify bdates are valid

SELECT
DISTINCT
bdate
FROM bronze.erp_cust_az12
WHERE bdate < '1924-01-01' OR bdate > CURRENT_DATE;

-- Data Standardization

SELECT
DISTINCT gen
FROM bronze.erp_cust_az12;

-- DROP table if exists create table according to the schema and insert clean data.
DROP TABLE IF EXISTS silver.erp_cust_az12;

CREATE TABLE silver.erp_cust_az12(
	cid 				TEXT,
	bdate				DATE,
	gen					TEXT,
	dwh_create_date 	TIMESTAMP DEFAULT NOW()
);

INSERT INTO silver.erp_cust_az12(
	cid,
	bdate,
	gen
)

SELECT
CASE
WHEN cid LIKE 'NAS%' THEN SUBSTRING(cid, 4, LENGTH(cid))
ELSE cid
END AS cid,
CASE
WHEN bdate > CURRENT_DATE THEN NULL
ELSE bdate
END AS bdate,
CASE
WHEN UPPER(TRIM(gen)) IN ('F', 'FEMALE') THEN 'Female'
WHEN UPPER(TRIM(gen)) IN ('M', 'MALE') THEN 'Male'
ELSE 'n/a'
END AS gen
FROM bronze.erp_cust_az12;

SELECT 
*
FROM silver.erp_cust_az12;


