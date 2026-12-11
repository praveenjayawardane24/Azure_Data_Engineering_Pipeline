--Database scope credentials

CREATE DATABASE SCOPED CREDENTIAL cred_praveen
WITH IDENTITY = 'Managed Identity'
    
--Create external data source

CREATE EXTERNAL DATA SOURCE source_silver
WITH
(
    LOCATION ='https://azuredatalake24.blob.core.windows.net/silver',
    CREDENTIAL=cred_praveen
)

CREATE EXTERNAL DATA SOURCE source_gold
WITH
(
    LOCATION ='https://azuredatalake24.blob.core.windows.net/gold',
    CREDENTIAL=cred_praveen
)


--Create external file format

CREATE EXTERNAL FILE FORMAT format_parquet
WITH
(
    FORMAT_TYPE=PARQUET,
    DATA_COMPRESSION='org.apache.hadoop.io.compress.SnappyCodec'

)


--Create External table EXTSALES (CETAS)

CREATE EXTERNAL TABLE gold.extsales
WITH
(
    LOCATION='extsales',
    DATA_SOURCE=source_gold,
    FILE_FORMAT=format_parquet
)
AS
SELECT * FROM gold.sales


