-- Query 1: Count healthcare facilities by county
SELECT
    county_fips,
    county_name,
    COUNT(*) AS facility_count
FROM healthcare_facilities
WHERE county_fips IS NOT NULL
GROUP BY county_fips, county_name
ORDER BY facility_count DESC;

-- Query 2: Count healthcare facilities by type
SELECT
    facility_type_description,
    COUNT(*) AS facility_count
FROM healthcare_facilities
WHERE facility_type_description IS NOT NULL
GROUP BY facility_type_description
ORDER BY facility_count DESC;


-- Query 3: Count facilities by licensing/certification status
SELECT
    licensed_certified,
    COUNT(*) AS facility_count
FROM healthcare_facilities
GROUP BY licensed_certified
ORDER BY facility_count DESC;


-- Query 4: Compare licensing statuses by county
SELECT
    county_name,
    licensed_certified,
    COUNT(*) AS facility_count
FROM healthcare_facilities
GROUP BY county_name, licensed_certified
ORDER BY county_name, facility_count DESC;


-- Query 5: View licensed and certified facilities
-- in Los Angeles County with their data source

SELECT
    f.facility_name,
    f.city,
    f.county_name,
    d.dataset_name
FROM healthcare_facilities AS f
JOIN data_sources AS d
    ON f.source_id = d.source_id
WHERE f.county_name = 'LOS ANGELES'
    AND f.licensed_certified = 'LICENSED AND CERTIFIED'
ORDER BY f.facility_name
LIMIT 20;