SELECT
id,
cat,
subcat,
maintenance
FROM bronze.erp_px_cat_g1v2;

-- Check Data Standardization

SELECT
id
FROM bronze.erp_px_cat_g1v2
WHERE TRIM(id) != id;

SELECT
cat
FROM bronze.erp_px_cat_g1v2
WHERE TRIM(cat) != cat;

SELECT
subcat
FROM bronze.erp_px_cat_g1v2
WHERE TRIM(subcat) != subcat;

SELECT
DISTINCT maintenance
FROM bronze.erp_px_cat_g1v2;

SELECT
DISTINCT maintenance
FROM bronze.erp_px_cat_g1v2
WHERE TRIM(maintenance) != maintenance;


-- DROP table if exists create table according to the schema and insert clean data.

DROP TABLE IF EXISTS silver.erp_px_cat_g1v2;

CREATE TABLE silver.erp_px_cat_g1v2(
	id 					TEXT,
	cat					TEXT,
	subcat				TEXT,
	maintenance			TEXT,
	dwh_create_date 	TIMESTAMP DEFAULT NOW()
);

INSERT INTO silver.erp_px_cat_g1v2(
	id,
	cat,
	subcat,
	maintenance
)

SELECT
id,
cat,
subcat,
maintenance
FROM bronze.erp_px_cat_g1v2;

SELECT *
FROM silver.erp_px_cat_g1v2;
