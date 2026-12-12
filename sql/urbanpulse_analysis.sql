
-- URBANPULSE: CHENNAI AIR QUALITY ANALYSIS

-- 1. Total records and stations
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT "Station Name") AS Total_Stations
FROM air_quality;

-- 2. Station-wise PM2.5 and PM10
SELECT
    "Station Name",
    ROUND(AVG("PM2.5 (µg/m³)"), 2) AS Average_PM25,
    ROUND(AVG("PM10 (µg/m³)"), 2) AS Average_PM10
FROM air_quality
WHERE "Station Name" IS NOT NULL
GROUP BY "Station Name"
ORDER BY Average_PM25 DESC;

-- 3. Monthly PM2.5 trend
SELECT
    strftime('%Y-%m', Timestamp) AS Month,
    "Station Name",
    ROUND(AVG("PM2.5 (µg/m³)"), 2) AS Average_PM25
FROM air_quality
WHERE Timestamp IS NOT NULL
  AND "Station Name" IS NOT NULL
GROUP BY Month, "Station Name"
ORDER BY Month, "Station Name";

-- 4. Highest average pollutant levels by station
SELECT
    "Station Name",
    ROUND(AVG("PM2.5 (µg/m³)"), 2) AS PM25,
    ROUND(AVG("PM10 (µg/m³)"), 2) AS PM10,
    ROUND(AVG("NO2 (µg/m³)"), 2) AS NO2,
    ROUND(AVG("SO2 (µg/m³)"), 2) AS SO2,
    ROUND(AVG("CO (mg/m³)"), 2) AS CO,
    ROUND(AVG("Ozone (µg/m³)"), 2) AS Ozone
FROM air_quality
WHERE "Station Name" IS NOT NULL
GROUP BY "Station Name"
ORDER BY "Station Name";

