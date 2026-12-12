AYC IT Healthcare — CDPH Import Guide

We are using a STAGING table because your original CDPH file has 59 columns,
while your preliminary healthcare_facilities table only contains selected columns.
Do NOT import the original CSV directly into healthcare_facilities.

1. Open pgAdmin Query Tool for database ayc_healthcare_access.
2. Open 01_create_staging.sql (folder icon), execute. Refresh Tables.
3. Right-click public.staging_cdph_facilities > Import/Export Data.
   Set Import, choose your ORIGINAL health_facility_locations(1).csv.
   In Options: Format=csv, Header=Yes, Delimiter=comma, Quote=double-quote,
   Encoding=UTF8 (defaults may already be set). Click OK.
4. Validate the import with:
     SELECT COUNT(*) FROM staging_cdph_facilities;
   It should say 14921. Do not continue if it reports a different count.
5. Open 02_register_and_load.sql and execute (all statements).
   Expected: 14921 staging rows and 14921 healthcare_facilities rows.
6. Open 03_example_queries.sql. Highlight ONE SELECT at a time and execute
   to see real results in Data Output.
7. Save your .sql scripts as deliverables. Do not put passwords in them.

Important:
- Each table was designed for AYC ONLY. No Bevel data are used.
- No edits were made to the original CSV.
- This is a Week 1 proof of concept using a single CDPH snapshot; no
  history/multi-source healthcare comparisons are loaded yet.
- CDC PLACES and HRSA tables are provisional and still need data/field checks.
- The source download date is left NULL because the date you actually
  downloaded the CSV is not confirmed.
- Any later-month refresh should revisit whether FACID should be keyed
  together with data_date to retain snapshots.
