SELECT
    COUNT(*) AS total_records,
    SUM(delay_min <= 15) AS on_time,
    ROUND(100 * SUM(delay_min <= 15) / COUNT(*), 2) AS on_time_pct
FROM railway_delay_db.train_delays_clean
WHERE delay_min IS NOT NULL;