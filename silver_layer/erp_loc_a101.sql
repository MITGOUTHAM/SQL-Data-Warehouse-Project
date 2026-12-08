-- Check Data correctness

SELECT 
DISTINCT cntry
FROM bronze.erp_loc_a101;

-- DROP table if exists create table according to the schema and insert clean data.
DROP TABLE IF EXISTS silver.erp_loc_a101;

CREATE TABLE silver.erp_loc_a101(
	cid					TEXT,
	cntry				TEXT,
	dwh_create_date 	TIMESTAMP DEFAULT NOW()
);

INSERT INTO silver.erp_loc_a101(
	cid,
	cntry
)

SELECT
TRIM(CONCAT(SUBSTRING(cid, 1, 2), SUBSTRING(cid, 4, LENGTH(cid)))) AS cid,
CASE
WHEN TRIM(cntry) = 'Australia' THEN 'Australia'
WHEN TRIM(cntry) = 'Germany' THEN 'Germany'
WHEN TRIM(cntry) = 'Canada' THEN 'Canada'
WHEN TRIM(cntry) = 'France' THEN 'France'
WHEN TRIM(cntry) = 'United Kingdom' THEN 'United Kingdom'
WHEN TRIM(cntry) IN ('US', 'USA', 'United States') THEN 'United States'
ELSE 'India'
END AS cntry
FROM bronze.erp_loc_a101;

SELECT *
FROM silver.erp_loc_a101;
