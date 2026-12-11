SELECT
    train_no,
    COUNT(*) AS records,
    ROUND(AVG(delay_min), 2) AS avg_delay_min
FROM railway_delay_db.train_delays_clean
WHERE delay_min IS NOT NULL
GROUP BY train_no
HAVING COUNT(*) >= 100
ORDER BY avg_delay_min DESC
LIMIT 10;