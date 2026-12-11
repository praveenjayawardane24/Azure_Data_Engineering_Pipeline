# Cloud-Based Data Engineering Pipeline Using Microsoft Azure

## Overview

This project demonstrates a cloud-based data engineering workflow built using Microsoft Azure and the AdventureWorks dataset. It focuses on data ingestion, data lake storage, PySpark-based transformation and SQL-based data serving.

The implementation follows a Medallion-inspired workflow, organizing data into Bronze, Silver and Gold/serving stages.



\## Architecture Diagram



!\[Azure Data Engineering Architecture](./architecture/azure\_data\_engineering\_architecture.png)



## Technologies

* Azure Data Factory
* Azure Data Lake Storage Gen2
* Azure Databricks
* Apache Spark / PySpark
* Azure Synapse Analytics
* Serverless SQL pool
* SQL (`OPENROWSET` and external tables)

## Pipeline Workflow

1. Ingest source data using Azure Data Factory.
2. Store the raw ingested data in the Bronze layer of Azure Data Lake Storage Gen2.
3. Process and transform the raw data using Azure Databricks and PySpark.
4. Store cleaned and transformed data in the Silver layer.
5. Query the processed data in Azure Synapse Analytics and create the Gold/serving layer using SQL capabilities.

## Repository Contents

* `architecture/` — architecture diagram
* `screenshots/` — screenshots showing your own Azure implementation.
* `notebooks/` — exported Databricks notebooks
* `sql-scripts/` — Synapse SQL scripts

## 

