#  Agricultural Data Analysis Dashboard

### AWS S3 | Snowflake | SQL | Power BI

![Dashboard Preview](screenshots/rainfall_analysis.png)

---

#  Project Overview

This project presents an **end-to-end cloud data analytics pipeline** to analyze agricultural data using modern tools and technologies.

The goal is to understand how environmental factors such as **rainfall, temperature, humidity, soil type, irrigation, and seasons** impact **crop yield and agricultural productivity**.

The pipeline integrates:

* **AWS S3** for data storage
* **Snowflake** for data warehousing
* **SQL** for data transformation
* **Power BI** for visualization

---

#  Architecture

```
Agriculture Dataset
        │
        ▼
AWS S3 (Cloud Storage)
        │
        ▼
Snowflake Stage
        │
        ▼
Snowflake Data Warehouse
        │
        ▼
SQL Data Transformation
        │
        ▼
Power BI Dashboard
```

---

# 1. Data Pipeline

##  AWS S3 (Data Storage)

* Created S3 bucket
* Uploaded agriculture dataset
* Used S3 as **data lake layer**

---

## 2. Snowflake Setup

* Created **Warehouse, Database, Schema**
* Built tables to store dataset

---

## 3. Snowflake + AWS Integration

```sql
CREATE OR REPLACE STORAGE INTEGRATION PBI_Integration
TYPE = EXTERNAL_STAGE
STORAGE_PROVIDER = 'S3'
ENABLED = TRUE
STORAGE_ALLOWED_LOCATIONS = ('s3://powerbi.projectory/');
```

---

## 4. Data Ingestion

```sql
COPY INTO PBI_Dataset
FROM @pbi_stage
FILE_FORMAT = (TYPE = CSV FIELD_DELIMITER = ',' SKIP_HEADER = 1)
ON_ERROR = 'CONTINUE';
```

---

## 5. Data Transformation

### Year Grouping

* Y1 → 2004–2009
* Y2 → 2010–2015
* Y3 → 2016–2019

### Rainfall Classification

* Low → 230–1200
* Medium → 1201–2000
* High → 2001–3693

---

#  Dashboard Insights

##  Rainfall Analysis

![Rainfall](screenshots/rainfall_analysis.png)

* Rainfall trends across years
* Seasonal rainfall comparison
* Crop-wise rainfall requirement
* Location-wise rainfall distribution

---

##  Temperature Analysis

![Temperature](screenshots/temperature_analysis.png)

* Temperature trends by year
* Seasonal temperature variation
* Crop suitability by temperature
* Regional temperature patterns

---

##  Humidity Analysis

![Humidity](screenshots/humidity_analysis.png)

* Humidity trends across years
* Seasonal humidity comparison
* Crop-wise humidity patterns
* Location-wise humidity distribution

---

##  Yield Analysis

![Yield](screenshots/yield_analysis.png)

* Yield trends across years
* Seasonal productivity comparison
* Crop-wise yield performance
* Location-wise production analysis

---

#  Tools & Technologies

* AWS S3
* Snowflake
* SQL
* Power BI
* Data Modeling
* Cloud Data Pipeline

---

#  Skills Demonstrated

* Data Engineering Pipeline
* Cloud Data Storage
* Data Warehousing
* SQL Data Transformation
* Data Analysis & Visualization
* Business Intelligence

---

#  Project Structure

```
agriculture-data-analysis
│
├── Agriculture_Dashboard.pbix
├── Agriculture_dashboard.pdf
├── agriculture_dataset.csv
├── snowflake_pipeline.sql
├── README.md
└── screenshots
     ├── rainfall_analysis.png
     ├── temperature_analysis.png
     ├── humidity_analysis.png
     └── yield_analysis.png
```

---

#  Future Improvements

* Add real-time weather data integration
* Build ML model for crop yield prediction
* Deploy dashboard using Power BI Service

---

#  Author

**Himanchal Mishra**
Engineering Student | Data Analytics Enthusiast

Skills:
Power BI | SQL | Snowflake | AWS | Data Analytics

---
