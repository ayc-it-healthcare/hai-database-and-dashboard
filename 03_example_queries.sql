-- AYC IT Healthcare | STEP 3: Examples returning real data after CDPH import
-- Highlight a single SELECT statement before pressing Execute, or run all together
-- and view individual results in the output tabs (depending on pgAdmin version).

-- Query 1: Facilities by county
SELECT county_fips, county_name, COUNT(*) AS facility_count
FROM healthcare_facilities
GROUP BY county_fips, county_name
ORDER BY facility_count DESC;

-- Query 2: Facility types
SELECT facility_type_description, COUNT(*) AS facility_count
FROM healthcare_facilities
GROUP BY facility_type_description
ORDER BY facility_count DESC;

-- Query 3: Facilities by license status
SELECT licensed_certified, license_status_description, COUNT(*) AS facility_count
FROM healthcare_facilities
GROUP BY licensed_certified, license_status_description
ORDER BY facility_count DESC;

-- Query 4: Capacity by facility type (capacity is source-reported; do not sum
-- across categories as if all capacity values measure the same service)
SELECT facility_type_description,
       COUNT(*) AS facilities,
       COUNT(capacity) AS facilities_reporting_capacity,
       SUM(capacity) AS reported_capacity_sum
FROM healthcare_facilities
GROUP BY facility_type_description
ORDER BY reported_capacity_sum DESC NULLS LAST;

-- Query 5: Join facilities to their dataset provenance
SELECT d.dataset_name, d.source_organization,
       COUNT(h.facid) AS facility_records,
       MIN(h.data_date) AS earliest_data_date,
       MAX(h.data_date) AS latest_data_date
FROM data_sources AS d
JOIN healthcare_facilities AS h ON h.source_id = d.source_id
GROUP BY d.source_id, d.dataset_name, d.source_organization
ORDER BY facility_records DESC;
