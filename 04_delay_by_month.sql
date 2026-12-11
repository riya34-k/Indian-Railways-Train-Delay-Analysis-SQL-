SELECT
    DATE_FORMAT(travel_date, '%Y-%m') AS month,
    COUNT(*) AS records,
    ROUND(AVG(delay_min), 2) AS avg_delay_min
FROM railway_delay_db.train_delays_clean
WHERE delay_min IS NOT NULL
GROUP BY DATE_FORMAT(travel_date, '%Y-%m')
ORDER BY month;