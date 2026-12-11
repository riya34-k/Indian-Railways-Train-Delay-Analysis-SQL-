SELECT
    COUNT(*) AS total_records,
    SUM(delay_min > 1440) AS over_24h,
    ROUND(AVG(delay_min), 2) AS avg_all,
    ROUND(AVG(CASE WHEN delay_min <= 1440 THEN delay_min END), 2) AS avg_without_outliers
FROM railway_delay_db.train_delays_clean
WHERE delay_min IS NOT NULL;