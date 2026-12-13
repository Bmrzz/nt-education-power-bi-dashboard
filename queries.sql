-- NT Education Dashboard
-- Data: ACARA School Profile 2026
-- I typed and ran these queries myself in DB Browser for SQLite.

-- Look at first 5 schools
SELECT "School Name", "Suburb", "State"
FROM raw_sp2026
LIMIT 5;

-- How many schools in NT?
SELECT COUNT(*) AS nt_schools
FROM raw_sp2026
WHERE "State" = 'NT';
-- Result: 194

-- How many students in NT?
SELECT SUM("Total Enrolments") AS nt_students
FROM raw_sp2026
WHERE "State" = 'NT';
-- Result: 39892

-- Schools by sector: who runs NT schools?
SELECT "School Sector", COUNT(*) AS schools
FROM raw_sp2026
WHERE "State" = 'NT'
GROUP BY "School Sector";
-- Government 150, Independent 26, Catholic 18

-- Schools by type: what levels do they teach?
SELECT "School Type", COUNT(*) AS schools
FROM raw_sp2026
WHERE "State" = 'NT'
GROUP BY "School Type";
-- Combined 106, Primary 58, Secondary 24, Special 6

-- Top 5 biggest NT schools
SELECT "School Name", "Suburb", "Total Enrolments"
FROM raw_sp2026
WHERE "State" = 'NT'
ORDER BY "Total Enrolments" DESC
LIMIT 5;
-- Darwin High School first, 1910 students

-- Schools by remoteness
SELECT Geolocation, COUNT(*) AS schools
FROM raw_sp2026
WHERE "State" = 'NT'
GROUP BY Geolocation;
-- Very Remote 89, Outer Regional 64, Remote 41

-- Create clean table for Power BI
CREATE TABLE sp2026 AS
SELECT
    "School Name" AS school_name,
    "Suburb" AS suburb,
    "State" AS state,
    "School Sector" AS school_sector,
    "School Type" AS school_type,
    Geolocation AS geolocation,
    "Total Enrolments" AS total_enrolments,
    "Girls Enrolments" AS girls_enrolments,
    "Boys Enrolments" AS boys_enrolments,
    "Indigenous Enrolments (%)" AS indigenous_pct
FROM raw_sp2026;

-- Check clean table, no schools lost
SELECT COUNT(*) AS nt_schools
FROM sp2026
WHERE state = 'NT';
-- Result: 194
