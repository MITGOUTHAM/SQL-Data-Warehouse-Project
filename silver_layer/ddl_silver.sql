DROP TABLE IF EXISTS silver.crm_cust_info;
DROP TABLE IF EXISTS silver.crm_prd_info;
DROP TABLE IF EXISTS silver.crm_sales_details;
DROP TABLE IF EXISTS silver.erp_loc_a101;
DROP TABLE IF EXISTS silver.erp_cust_az12;
DROP TABLE IF EXISTS silver.erp_px_cat_g1v2;

CREATE TABLE silver.crm_cust_info(
    cst_id                  INT,
    cst_key                 TEXT,
    cst_firstname           TEXT,
    cst_lastname            TEXT,
    cst_marital_status      TEXT,
    cst_gndr                TEXT,
    cst_create_date         DATE,
	dwh_create_date         TIMESTAMP DEFAULT NOW()
);

CREATE TABLE silver.crm_prd_info(
    prd_id               INT,
    prd_key              TEXT,
    prd_nm               TEXT,
    prd_cost             INT,
    prd_line             TEXT,
    prd_start_dt         TIMESTAMP,
    prd_end_dt           TIMESTAMP,
	dwh_create_date      TIMESTAMP DEFAULT NOW()
);

CREATE TABLE silver.crm_sales_details(
     sls_ord_num           TEXT,
     sls_prd_key           TEXT,
     sls_cust_id           INT,
     sls_order_dt          INT,
     sls_ship_dt           INT,
     sls_due_dt            INT,
     sls_sales             INT,
     sls_quantity          INT,
     sls_price             INT,
	 dwh_create_date       TIMESTAMP DEFAULT NOW()
);


CREATE TABLE silver.erp_cust_az12(
      cid                   TEXT,
      bdate                 DATE,
      gen                   TEXT,
	  dwh_create_date       TIMESTAMP DEFAULT NOW()
);

CREATE TABLE silver.erp_loc_a101(
      cid                   TEXT,
      cntry                 TEXT,
	  dwh_create_date       TIMESTAMP DEFAULT NOW()
);

CREATE TABLE silver.erp_px_cat_g1v2(
      id                    TEXT,
      cat                   TEXT,
      subcat                TEXT,
      maintenance           TEXT,
	  dwh_create_date       TIMESTAMP DEFAULT NOW()
);

