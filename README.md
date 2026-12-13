# India-air-quality-analysis
# India Air Quality Analysis (2015-2020)

An end-to-end data analysis project using Python, SQL and Power BI to find which Indian cities and seasons have the worst air quality, and how the 2020 lockdown affected it.

## Business question
Which Indian cities and seasons have the worst air quality, and how did AQI change during the 2020 lockdown?

## Dashboard
![Dashboard](dashboard.png)

## Dataset
- Source: Central Pollution Control Board (CPCB) data via Kaggle, "Air Quality Data in India (2015-2020)"
- 29,531 daily records, 26 cities, January 2015 to July 2020

## Tools
Python (pandas, matplotlib), SQL (SQLite), Power BI Desktop

## Data cleaning
1. Removed duplicate rows and converted Date to a date type
2. Dropped rows with no AQI value
3. Dropped Xylene (about 61% missing)
4. Filled remaining missing values with each city's median
5. Added Year, Month and Month_Name columns
6. Final dataset: about 24,850 rows, 0 missing values

## Key findings
1. Ahmedabad has the highest average AQI, followed by Delhi, Patna, Gurugram and Lucknow.
2. Winter months (November, December, January) are the most polluted.
3. Average AQI in April-June fell 40.6% in 2020 vs 2019 (140.6 to 83.5), during the lockdown.
4. CO (0.68) and PM2.5 (0.66) have the strongest correlation with AQI.

## Recommendations
1. Focus winter pollution controls on the most polluted cities.
2. Monitor CO and PM2.5 first.
3. Use the lockdown result as evidence of how much traffic and industry contribute.

## Limitations
- 2020 data ends in July.
- Missing values were filled with medians, which may weaken correlations.
- Correlation does not prove causation.

## Files
| File | Description |
|---|---|
| clean_air_quality.csv | Cleaned dataset |
| air_quality_analysis.ipynb | Cleaning and analysis notebook |
| queries.sql | SQL queries |
| air_quality_dashboard.pbix | Power BI dashboard |
| dashboard.png | Dashboard screenshot |