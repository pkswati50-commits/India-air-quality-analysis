# India Air Quality Analysis (2015-2020)

An end-to-end data analysis project using Python, SQL and Power BI to find which Indian cities and seasons have the worst air quality, and how the 2020 lockdown affected it.

## Business question
Which Indian cities and seasons have the worst air quality, and how did AQI change during the 2020 lockdown?

## Dashboard
![Dashboard](dashboard.png)

## Dataset
- Source: Central Pollution Control Board (CPCB) data via Kaggle, "Air Quality Data in India (2015-2020)"
- File used: `city_day.csv`
- 29,531 daily records, 26 cities, January 2015 to July 2020

## Tools
- Python (pandas, matplotlib) in Google Colab
- SQL (SQLite)
- Power BI Desktop

## Data cleaning
1. Removed duplicate rows and converted `Date` to a date type
2. Dropped rows with no AQI value (AQI is the target of the analysis)
3. Dropped Xylene, because about 61% of its values were missing
4. Filled remaining missing pollutant values with each city's median
5. Renamed `PM2.5` to `PM25` for SQL compatibility
6. Added `Year`, `Month` and `Month_Name` columns
7. Final dataset: 24,850 rows, 0 missing values

## Key findings
1. **Most polluted cities:** Ahmedabad has by far the highest average AQI, followed by Delhi, Patna, Gurugram and Lucknow. The average across all cities is about 166.
2. **Seasonality:** Winter months (November, December, January) have the highest AQI, and monsoon months (July to September) are the cleanest.
3. **Lockdown effect:** Average AQI in April-June fell **40.6%** in 2020 compared with 2019 (140.6 to 83.5).
4. **Pollutant link:** CO (0.68) and PM2.5 (0.66) have the strongest correlation with AQI. Ozone (0.20) has the weakest.
5. **Severe AQI days:** Ahmedabad recorded the most Severe-AQI days (638), followed by Delhi (239), Patna (174), Lucknow (110) and Gurugram (95). These five cities account for about 94% of all Severe days, and half of the 26 cities recorded none.

## SQL queries
All queries are in `queries.sql`:
- Top 10 most polluted cities
- Yearly AQI trend
- Severe-AQI days per city
- Lockdown comparison (April-June, 2019 vs 2020)
- Cities cleaner than the national average

## Recommendations
1. Focus winter pollution controls (vehicle emissions, waste and crop burning, construction dust) on the five cities with the most Severe days.
2. Monitor CO and PM2.5 first, since they move most closely with AQI.
3. Use the lockdown result as evidence of how much traffic and industrial activity contribute to pollution.

## Limitations
- 2020 data ends in July, so yearly averages are not fully comparable.
- Missing values were filled with city medians, which may weaken correlations.
- Cities may differ in how long and how completely their stations reported, which can affect rankings such as Severe-day counts.
- Correlation does not prove causation.

## Files
| File | Description |
|---|---|
| `clean_air_quality.csv` | Cleaned dataset |
| `air_quality_analysis.ipynb` | Cleaning and analysis notebook |
| `queries.sql` | SQL queries |
| `air_quality_dashboard.pbix` | Power BI dashboard (opens in Power BI Desktop) |
| `dashboard.png` | Dashboard screenshot |

## Author
Swati PK | [LinkedIn](Linkdin 
https://www.linkedin.com/in/swati-pk-1b7a403a6?utm_source=share_via&utm_content=profile&utm_medium=member_android)
