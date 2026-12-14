# Geospatial Business Intelligence Architecture for Large-Scale Survey Monitoring

[![BI Platform](https://img.shields.io/badge/BI-Qlik%20Sense-009845.svg)](https://www.qlik.com/)
[![Data Warehouse](https://img.shields.io/badge/Warehouse-Relational%20SQL-blue.svg)]()
[![Spatial ETL](https://img.shields.io/badge/GIS-KML%20%2F%20XmlSimple-orange.svg)]()
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)

## Overview
This repository documents the **End-to-End Geospatial Business Intelligence (BI) Architecture** designed to monitor field enumeration progress across administrative tiers (region, province, district, and neighborhood) for large-scale national statistical surveys.

By integrating relational data warehouse queries with native **KML (Keyhole Markup Language)** boundary parsing inside **Qlik Sense**, the system eliminates the need for external GIS middleware while providing field supervisors with real-time spatial diagnostics and national benchmark comparisons.

> **Data Governance & Security Notice:** In strict compliance with institutional confidentiality standards, all production server credentials, proprietary schema names, raw microdata, and exact operational figures have been sanitized or parameterized.

---

## End-to-End System Architecture

```mermaid
flowchart TB
    subgraph Data_Layer ["1. Data Warehouse Layer (SQL)"]
        DW[(Relational Data Warehouse)] -->|Filtered Wave Extract| SQL[01_extract_survey_progress.sql]
    end

    subgraph Spatial_Layer ["2. Geospatial Boundary Layer (KML / XML)"]
        KML[Administrative District KML] -->|Polygon & Point Geometry| QKML[Qlik KML Connector]
        KML -->|ExtendedData Tags| QXML[Qlik XmlSimple Parser]
    end

    subgraph ETL_Model ["3. Qlik Sense Associative Engine"]
        SQL --> FACT[Fact_Field_Monitoring]
        QKML --> DIM[Dim_District_Geometry]
        QXML -->|Sequential RowNo Join| DIM
        FACT <-->|Composite Key: GEO_DISTRICT_KEY| DIM
    end

    subgraph Presentation_Layer ["4. Executive Decision-Support UI"]
        FACT --> KPI_L[Left Pane: Dynamic Selection KPIs]
        FACT --> KPI_R["Right Pane: Locked National Benchmarks via Set Analysis {1}"]
        DIM --> MAP[Center Choropleth Map & Ranked Regional Bar Chart]
    end

---

# Geospatial Business Intelligence Architecture for Large-Scale Survey Monitoring

[![BI Platform](https://img.shields.io/badge/BI-Qlik%20Sense-009845.svg)](https://www.qlik.com/)
[![Data Warehouse](https://img.shields.io/badge/Warehouse-Relational%20SQL-blue.svg)]()
[![Spatial ETL](https://img.shields.io/badge/GIS-KML%20%2F%20XmlSimple-orange.svg)]()
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)

## Overview
This repository documents the **End-to-End Geospatial Business Intelligence (BI) Architecture** designed to monitor field enumeration progress across administrative tiers (region, province, district, and neighborhood) for large-scale national statistical surveys.

By integrating relational data warehouse queries with native **KML (Keyhole Markup Language)** boundary parsing inside **Qlik Sense**, the system eliminates the need for external GIS middleware while providing field supervisors with real-time spatial diagnostics and national benchmark comparisons.

> **Data Governance & Security Notice:** In strict compliance with institutional confidentiality standards, all production server credentials, proprietary schema names, raw microdata, and exact operational figures have been sanitized or parameterized.

---

## End-to-End System Architecture

```mermaid
flowchart TB
    subgraph Data_Layer ["1. Data Warehouse Layer (SQL)"]
        DW[(Relational Data Warehouse)] -->|Filtered Wave Extract| SQL[01_extract_survey_progress.sql]
    end

    subgraph Spatial_Layer ["2. Geospatial Boundary Layer (KML / XML)"]
        KML[Administrative District KML] -->|Polygon & Point Geometry| QKML[Qlik KML Connector]
        KML -->|ExtendedData Tags| QXML[Qlik XmlSimple Parser]
    end

    subgraph ETL_Model ["3. Qlik Sense Associative Engine"]
        SQL --> FACT[Fact_Field_Monitoring]
        QKML --> DIM[Dim_District_Geometry]
        QXML -->|Sequential RowNo Join| DIM
        FACT <-->|Composite Key: GEO_DISTRICT_KEY| DIM
    end

    subgraph Presentation_Layer ["4. Executive Decision-Support UI"]
        FACT --> KPI_L[Left Pane: Dynamic Selection KPIs]
        FACT --> KPI_R["Right Pane: Locked National Benchmarks via Set Analysis {1}"]
        DIM --> MAP[Center Choropleth Map & Ranked Regional Bar Chart]
    end
