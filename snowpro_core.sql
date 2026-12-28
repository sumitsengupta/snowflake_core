name,type,category,enabled,comment,created_on
CORTEX_CODE_GITHUB_INTEGRATION,EXTERNAL_APPLICATION,SECURITY,true,,2026-12-27 19:51:35.443 -0800
OIDC_GOOGLE,OIDC,SECURITY,true,,2026-12-27 14:19:17.033 -0800
S3_DATA_INTEGRATION,EXTERNAL_STAGE,STORAGE,true,,2026-12-27 22:01:12.205 -0800
SNOWFLAKE$LOCAL_APPLICATION,OAUTH - LOCAL_APPLICATION,SECURITY,true,https://docs.snowflake.com/user-guide/oauth-local-application,2026-12-27 14:19:12.232 -0800

--
create database eshop ;
SHOW FUNCTIONS LIKE 'CURRENT%' IN ACCOUNT;
select current_database() ;
-- Create a small copy in your current schema
CREATE TABLE LINEITEM_TT_DEMO AS
SELECT L_ORDERKEY, L_LINENUMBER, L_QUANTITY
FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.LINEITEM
LIMIT 20;
SHOW FUNCTIONS LIKE 'CURRENT%' IN DATABASE ;


SHOW FUNCTIONS LIKE 'CURRENT%' IN ACCOUNT
->>
SELECT
    "name",
    "description",
    "is_builtin"
FROM $1
ORDER BY "name";

select "name",
    "description",
    "is_builtin"
from 
current_date() ;

-- Save a timestamp, then make a change to the copy
SET before_update = CURRENT_TIMESTAMP();

SELECT * FROM LINEITEM_TT_DEMO ;
UPDATE LINEITEM_TT_DEMO
SET L_QUANTITY = L_QUANTITY * 2.0 ;

-- Read the copy as it was before the update
SELECT *
FROM LINEITEM_TT_DEMO
-- AT (TIMESTAMP => $before_update)
ORDER BY L_ORDERKEY, L_LINENUMBER;

select current_account_name()
SELECT account_name
  FROM SNOWFLAKE.ORGANIZATION_USAGE.ACCOUNTS
  WHERE account_name = CURRENT_ACCOUNT_NAME();

  select * from table ( result_scan ( '01c95d4c-030a-b3d9-0014-6a8e00025e3e'));

  select * from eshop.information_schema.tables where table_name = 'T1'
  create schema eshop.sumit ;
  create table eshop.sumit.t1 ( c1 int )
  select get_ddl ( 'table','eshop.sumit.t1')

  alter table sumit.t1 set data_retention_time_in_days = 80 ;

SHOW PARAMETERS LIKE 'DATA_RETENTION_TIME_IN_DAYS';  
SHOW PARAMETERS LIKE 'DATA_RETENTION_TIME_IN_DAYS' IN database;

SELECT current_role()
use role accountadmin
use role orgadmin ;

SELECT SYSTEM$GLOBAL_ACCOUNT_SET_PARAMETER(
    'uomdcbb.az29763',
    'ENABLE_ACCOUNT_DATABASE_REPLICATION',
    'true');

describe table snowflake.reader_account_usage.query_history ;

SELECT *
FROM TABLE(
    INFORMATION_SCHEMA.QUERY_HISTORY()
);

SET schema_name = CONCAT(current_user(), '_LOAD_SAMPLE_DATA_FROM_S3');

CREATE OR REPLACE TABLE MENU
(
menu_id NUMBER(19,0),
menu_type_id NUMBER(38,0),
menu_type VARCHAR(16777216),
truck_brand_name VARCHAR(16777216),
menu_item_id NUMBER(38,0),
menu_item_name VARCHAR(16777216),
item_category VARCHAR(16777216),
item_subcategory VARCHAR(16777216),
cost_of_goods_usd NUMBER(38,4),
sale_price_usd NUMBER(38,4),
menu_item_health_metrics_obj VARIANT
);

CREATE OR REPLACE STAGE blob_stage
url = 's3://sfquickstarts/tastybytes/'
file_format = (type = csv);

LIST @blob_stage/raw_pos/menu/;

COPY INTO menu FROM @blob_stage/raw_pos/menu/;
SELECT TOP 10 * FROM menu;

CREATE OR REPLACE STORAGE INTEGRATION s3_data_integration
  TYPE = EXTERNAL_STAGE
  STORAGE_PROVIDER = 'S3'
  STORAGE_AWS_ROLE_ARN = 'arn:aws:iam::123456789012:role/tutorial_role'
  ENABLED = TRUE
  STORAGE_ALLOWED_LOCATIONS = ('s3://snow-tutorial-bucket/s3data/');


  DESCRIBE INTEGRATION s3_data_integration;

  SHOW INTEGRATIONS;
  show stages;

  CREATE OR REPLACE STAGE s3data_stage
  STORAGE_INTEGRATION = s3_data_integration
  URL = 's3://snow-tutorial-bucket/s3data/'
  FILE_FORMAT = (TYPE = CSV);