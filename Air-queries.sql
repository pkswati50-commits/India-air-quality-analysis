-- ============================================================
-- India Air Quality Analysis (2015-2020)
-- Database: SQLite | Table: air_quality
-- Columns: City, Date, PM25, PM10, NO, NO2, NOx, NH3, CO, SO2,
--          O3, Benzene, Toluene, AQI, AQI_Bucket,
--          Year, Month, Month_Name
-- ============================================================


-- Query 1: Top 10 most polluted cities (average AQI)
SELECT City, ROUND(AVG(AQI), 1) AS avg_aqi
FROM air_quality
GROUP BY City
ORDER BY avg_aqi DESC
LIMIT 10;


-- Query 2: Yearly AQI trend
-- Note: 2020 contains data only up to July
SELECT Year, ROUND(AVG(AQI), 1) AS avg_aqi
FROM air_quality
GROUP BY Year
ORDER BY Year;


-- Query 3: Number of "Severe" AQI days per city
SELECT City, COUNT(*) AS severe_days
FROM air_quality
WHERE AQI_Bucket = 'Severe'
GROUP BY City
ORDER BY severe_days DESC;


-- Query 4: Lockdown effect (April-June, 2019 vs 2020)
SELECT Year, ROUND(AVG(AQI), 1) AS avg_aqi
FROM air_quality
WHERE Month BETWEEN 4 AND 6
  AND Year IN (2019, 2020)
GROUP BY Year;


-- Query 5: Cities with cleaner air than the national average
SELECT City, ROUND(AVG(AQI), 1) AS avg_aqi
FROM air_quality
GROUP BY City
HAVING AVG(AQI) < (SELECT AVG(AQI) FROM air_quality)
ORDER BY avg_aqi;


-- Query 6 (bonus): Worst month for each city
SELECT City, Month_Name, ROUND(AVG(AQI), 1) AS avg_aqi
FROM air_quality
GROUP BY City, Month_Name
HAVING AVG(AQI) = (
    SELECT MAX(avg_month)
    FROM (
        SELECT AVG(AQI) AS avg_month
        FROM air_quality a2
        WHERE a2.City = air_quality.City
        GROUP BY a2.Month_Name
    )
)
ORDER BY avg_aqi DESC;