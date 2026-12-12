
# Healthcare Access Intelligence Platform

**AYC IT Healthcare | Database & Business Intelligence**

## Project Overview

This repository contains my Week 1 and Week 2 deliverables for AYC IT Healthcare's Healthcare Access Intelligence Platform. The project focuses on developing a PostgreSQL database and Power BI dashboard to support healthcare facility analysis, geographic comparisons, and community health reporting.

## Contributions

### Week 1 — Database Architecture

- Designed a preliminary PostgreSQL database schema and Entity Relationship Diagram (ERD).
- Implemented tables for healthcare facilities, community health indicators, geographic reference data, HRSA shortage areas, and source metadata.
- Imported 14,921 California Department of Public Health (CDPH) facility records.
- Developed initial SQL queries, database documentation, and a preliminary Power BI dashboard framework.

### Week 2 — Database and Dashboard Development

- Expanded the database schema to accommodate CDC PLACES Census tract-level health indicators.
- Integrated and validated 362,792 CDC PLACES observations.
- Developed and tested 11 SQL queries for healthcare facility and community health analysis.
- Enhanced the Power BI dashboard with interactive geographic maps, health indicator visualizations, and filtering capabilities.
- Updated database documentation, ERDs, table and field descriptions, and implementation recommendations.

## Repository Contents

| Category | Contents |
|---|---|
| Database Schemas | Week 1 and Week 2 PostgreSQL schemas and schema updates |
| SQL Queries | Analytical queries for facility distribution and community health indicators |
| Documentation | Database architecture, ERDs, field descriptions, and implementation recommendations |
| Database Setup | Staging table scripts, example queries, and setup documentation |
| Power BI Dashboard | Week 2 `.pbix` report and PDF export |

## Technologies Used

- **Database:** PostgreSQL, pgAdmin 4
- **Query Language:** SQL
- **Visualization:** Microsoft Power BI
- **Data Sources:** California Department of Public Health (CDPH), CDC PLACES

## Data Sources

### 1. California Department of Public Health (CDPH)

**Dataset:** Licensed and Certified Healthcare Facility Listing

- [Official CDPH Dataset](https://data.ca.gov/%40california-department-of-public-health/licensed-and-certified-healthcare-facility-listing)
- [Download Facility Locations CSV](https://data.chhs.ca.gov/dataset/3b5b80e8-6b8d-4715-b3c0-2699af6e72e5/resource/f0ae5731-fef8-417f-839d-54a0ed3a126e/download/health_facility_locations.csv)

Contains healthcare facility identifiers, locations, facility types, licensing information, and related attributes.

**Project snapshot:** November 9, 2026.

### 2. Centers for Disease Control and Prevention (CDC)

**Dataset:** PLACES: Local Data for Better Health, Census Tract Data, 2025 Release

- [Official CDC PLACES Census Tract Dataset](https://data.cdc.gov/500-Cities-Places/PLACES-Local-Data-for-Better-Health-Census-Tract-D/cwsq-ngmh)
- [CDC PLACES Program and Documentation](https://www.cdc.gov/places/)

Provides Census tract-level estimates for 40 health measures, including chronic disease prevalence, preventive health services, and health-related risk factors.

**Project dataset:** CDC PLACES 2025 release, using observations from 2022 and 2023.

Original datasets are not included in this repository. The links above provide access to the public sources. Downloaded datasets may differ from the snapshots used during development because source data can be updated.

## Implementation Notes

- The database was developed using a local PostgreSQL environment.
- Source identifiers and metadata are preserved to support future data integration.
- The Power BI dashboard provides interactive exploration of healthcare facilities and Census tract-level health indicators.
- Geographic relationships and certain facility classifications require further validation.
- HRSA shortage-area and Census geographic reference integration remain preliminary.
- The repository represents development deliverables rather than a production-ready system.

## Project Status

**Week 1 and Week 2 deliverables completed.**

Further database development, geographic integration, and dashboard enhancements will continue as additional validated datasets become available.
