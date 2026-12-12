# Week 1 - Database Setup and Technical Documentation

**Project:** AYC IT Healthcare - Healthcare Access Intelligence Platform  
**Role:** Database and Business Intelligence Engineer  
**Prepared:** November 16, 2026  
**Status:** Preliminary local implementation; not a production database

## 1. Purpose

This document records the initial PostgreSQL environment, implemented tables, primary and foreign keys, current data-loading status, and outstanding technical requirements for the Healthcare Access Intelligence Platform.

The Week 1 design focuses on healthcare access datasets and is separate from the department's broader operational database architecture.

## 2. Development Environment

- **Database management system:** PostgreSQL 18.6
- **Administration tool:** pgAdmin 4
- **Environment:** Local development instance
- **Database name:** ayc_healthcare_access
- **PostgreSQL schema:** `public`
- **Tables currently created:** 6
- **Shared team database:** Not yet confirmed

The PostgreSQL connection was verified by executing SQL queries for the server version, current database, current schema, and number of tables.

## 3. Tables and Current Data Status

The preliminary database contains five core tables and one staging table.

| Table | Purpose | Records |
|---|---|---:|
| `data_sources` | Stores dataset source metadata | 1 |
| `geographic_areas` | Stores geographic identifiers and reference information | 0 |
| `healthcare_facilities` | Stores structured healthcare facility records | 14,921 |
| `community_health_indicators` | Intended for community health indicators | 0 |
| `hrsa_shortage_areas` | Intended for HRSA shortage-area designations | 0 |
| `staging_cdph_facilities` | Staging table for imported CDPH facility data | 14,921 |

The facility dataset has been loaded into both the staging and main facility tables.

The geographic, community health, and shortage-area tables have been created but have not yet been populated. These tables support future integration of additional healthcare access datasets.

Matching record counts do not necessarily confirm that every record was transformed correctly.

## 4. Primary Keys and Relationships

Primary and foreign key constraints were verified through PostgreSQL system catalog queries.

### Primary Keys

- `data_sources`: `source_id`
- `healthcare_facilities`: `facid`
- `community_health_indicators`: `indicator_id`
- `hrsa_shortage_areas`: `shortage_area_id`
- `geographic_areas`: Composite primary key (`geography_type`, `geoid`, `boundary_vintage_year`)

### Foreign Keys

The following tables contain a `source_id` foreign key referencing `data_sources`:

- `healthcare_facilities`
- `geographic_areas`
- `community_health_indicators`
- `hrsa_shortage_areas`

These relationships allow records to retain information about their originating datasets.

The staging table is maintained separately from the five core tables and does not currently have a primary or foreign key constraint shown in the verification results.

## 5. Data Ingestion and Reporting

The current database contains 14,921 records in `staging_cdph_facilities` and 14,921 records in `healthcare_facilities`.

The intended data ingestion workflow is:

1. Import the original CDPH dataset into the staging table.
2. Review and validate the imported records.
3. Apply necessary transformations.
4. Store structured records in `healthcare_facilities`.
5. Use the structured data for SQL analysis and business intelligence reporting.

This describes the intended workflow rather than a confirmed automated pipeline.

A preliminary Power BI dashboard was also developed to explore California healthcare facility counts, distribution by county, and licensing status. 
The dashboard provides an initial demonstration of how the database can support healthcare access reporting.

The healthcare_facilities table currently contains 14,921 records imported from the California Department of Public Health (CDPH) dataset. 
This count reflects the records available in the dataset used for this preliminary analysis.

## 6. Testing and Verification

The following checks were completed using pgAdmin 4:

- Verified PostgreSQL version 18.6.
- Confirmed connection to the local database.
- Confirmed the active schema is `public`.
- Verified that six database tables exist.
- Queried the record counts for all six tables.
- Inspected primary and foreign key constraints.
- Confirmed that the main healthcare facilities table contains 14,921 records.

### Additional Validation Needed

Further testing should include:

- Checking for duplicate records.
- Examining missing values in important fields.
- Comparing staging and processed records.
- Validating source-to-target transformations.
- Establishing repeatable data-loading procedures.
- Testing refresh and backup procedures.

## 7. Technical Assumptions and Considerations

### Geographic Identifiers

Healthcare datasets may report information at different geographic levels, including states, counties, and census tracts.

The database should preserve Census GEOIDs and distinguish geographic boundary vintages where appropriate.

Geographic identifiers should be stored in a way that preserves leading zeros.

### Reporting Periods

Different datasets may cover different reporting periods and use different update schedules.

Dataset reporting periods should be documented separately from retrieval dates.

### Source Metadata

Each dataset should retain information about its publishing organization, source, reporting definitions, and relevant dates.

This supports traceability and helps prevent incorrect comparisons across datasets.

### Data Integration

Healthcare facility records, community health indicators, and shortage-area designations may use different geographic levels and reporting periods.
These datasets should not be combined solely because they relate to healthcare access.

### Staging Table

The `staging_cdph_facilities` table is retained to support data ingestion and validation.

It is not considered one of the five core analytical entities in the preliminary ERD.

## 8. Outstanding Technical Requirements

The following items require additional development or confirmation:

- Document the exact CDPH dataset title, URL, reporting date, and retrieval date.
- Validate the consistency of the staging and main facility tables.
- Confirm geographic linking methods across datasets.
- Populate geographic reference, community health indicator, and HRSA shortage-area tables when approved data becomes available.
- Confirm the availability of a shared PostgreSQL environment.
- Establish repeatable ingestion and validation procedures.
- Document database access controls, backups, and refresh procedures.

## 9. Next Steps

The next stage of development will focus on validating the existing healthcare facility data and preparing the database for additional approved datasets.
Coordination with the Healthcare Research Department and Data Science Project Lead will help confirm dataset definitions, geographic identifiers, and 
technical architecture requirements.

Additional testing and documentation will be completed as the ingestion and reporting workflows develop.

## 10. File Organization

Project files will follow the AYC Data Science Department's shared directory conventions.

- `src/database/`: Database schemas and SQL scripts.
- `data/raw/`: Original source datasets.
- `data/processed/`: Cleaned and transformed datasets.
- `data/reference/`: Dataset definitions and reference materials.
- `visualizations/`: Exported dashboards and charts.
- `documentation/`: Database setup, technical documentation, and coordination notes.

This document should be stored as:

`documentation/database_setup_documentation.md`
