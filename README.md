Objective
Find out which trains and stations are delayed the most, how delays change over the year, and what share of records are on time.

Dataset
Source: Kaggle, "Indian Railways - Delay Dataset" https://www.kaggle.com/code/rxydenxd/indian-railways-train-delay-analysis/input
Size: 1,048,575 records, about 26.6 MB (CSV)
Period: 8 Feb 2025 to 7 Feb 2026
Columns: date, station_no, station_name, delay, train_no
Delay is assumed to be in minutes

Tools
MySQL 8.0
MySQL Workbench

Data Preparation
Created the database railway_delay_db and the table train_delays.
Imported the CSV with LOAD DATA INFILE (the Workbench import wizard was too slow for about 1M rows).
Created a clean table, train_delays_clean:
date (text, dd-mm-yyyy) was converted to a proper DATE with STR_TO_DATE.
Blank delays were converted to NULL using NULLIF.
Columns were renamed to travel_date and delay_min.
Validation: 0 rows with an invalid date; 68,292 rows (about 6.5%) have a missing delay and are excluded from delay calculations.

Queries and Key Findings
#	Question	File
1	Which trains have the highest average delay?	sql_queries/01_worst_trains.sql
2	Which stations have the highest average delay?	sql_queries/02_worst_stations.sql
3	How many distinct stations are there?	sql_queries/03_station_count.sql
4	How does the average delay change by month?	sql_queries/04_delay_by_month.sql
5	What percentage of records are on time?	sql_queries/05_on_time_percentage.sql
6	Do outliers distort the average?	sql_queries/06_outlier_check.sql

Findings
Overview: 466 trains and 1,527 distinct stations; the average delay is 58.71 minutes.
Worst train: train 4152 has the highest average delay (about 898 min) among trains with at least 100 records.
Worst stations: RPH (about 505 min), BHP (about 496 min) and MLDT (about 492 min), among stations with at least 100 records.
Seasonality: the monthly average peaks in May 2025 (about 69.9 min); Dec 2025 and Jan 2026 are also higher (about 65 min) than most autumn months.
Punctuality: only 47.34% of records are on time (delay of 15 minutes or less).
Outliers: 511 records (about 0.05%) are delayed by more than 24 hours. The average is 58.71 min with them and 57.67 min without them, so they have little effect.

Limitations
The record count (1,048,575) equals the maximum number of rows in an Excel sheet, so the source file may be truncated.
Station names are short codes (for example RPH), as stored in the dataset.
Rows with a missing delay were excluded from the delay calculations.
