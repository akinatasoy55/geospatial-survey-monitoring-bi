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
```

---

## Architectural Highlights

### 1. Metropolitan Sub-Region Granularity
High-density metropolitan provinces (such as Istanbul) are dynamically segmented at the ETL layer using conditional sub-region mapping (`3401` Merkez, `3402` Avrupa, `3403` Anadolu) to enable balanced workload distribution across regional field offices.

### 2. Middleware-Free KML & `ExtendedData` Parsing
Rather than pre-processing shapefiles in external desktop GIS software, the Qlik load script ingests standard KML files directly:
* **Geometry Extraction:** Loads polygon boundaries (`Area`), centroids (`Point`), and borders (`Line`).
* **Attribute Extraction:** Parses nested XML metadata (`<ExtendedData><Data name="...">`) via Qlik's `XmlSimple` engine and merges them sequentially via `RowNo()`.
* **Collision-Safe Spatial Key:** Combines province and district codes (`IL_KODU & '_' & ILCE_KODU`) to prevent duplicate district identifier collisions across different provinces.

### 3. Dual-Pane Comparative KPI Design (Set Analysis)
The dashboard interface is engineered around cognitive benchmarking:
* **Dynamic Selection Pane (Left):** Automatically recalculates `Total Units`, `Completed`, `Completion Rate`, `Out-of-Scope Rate`, `Non-Response Rate`, and `Partial Rate` for whatever region, province, or district the supervisor selects.
* **National Benchmark Pane (Right):** Uses Qlik Set Analysis (`{1}`) to lock national totals and completion rates (`Sum({1} TAM_SAYI) / Sum({1} SAYI)`), allowing instant visual comparison between local field performance and the national baseline.

---

## Repository Structure

* `README.md` — Architectural overview, Mermaid diagram, and KPI logic
* `LICENSE` — MIT Open-Source License
* `.gitignore` — Excludes `.qvf`, `.qvd`, `.kml`, and raw data files
* `sql/01_extract_survey_progress.sql` — Parameterized SQL data extraction query
* `qlik/01_spatial_etl_and_model.qvs` — Qlik Sense ETL, sub-region formatting & KML XML join script

---

## Reference
* Atasoy, A. A. (2026). *Kamu İstatistik Süreçlerinde İş Zekası Üretim Süreçlerinin Kullanımı: Qlik Sense ile Coğrafi Tabanlı Genel Tarım Sayım Anketi İzleme Sistemi*. 3rd Artvin Ecology, Economy, and Regional Development Congress.
