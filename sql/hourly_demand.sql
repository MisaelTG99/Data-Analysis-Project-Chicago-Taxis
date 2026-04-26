SELECT 
    CAST(strftime('%H', trip_start_timestamp) AS INT) as hour,
    CASE CAST(strftime('%w', trip_start_timestamp) AS INT) 
        WHEN 0 THEN 'Sun' WHEN 1 THEN 'Mon' WHEN 2 THEN 'Tue' 
        WHEN 3 THEN 'Wed' WHEN 4 THEN 'Thu' WHEN 5 THEN 'Fri' 
        ELSE 'Sat' END as weekday,
    COUNT(*) as trip_count,
    ROUND(AVG(fare),2) as avg_fare
FROM trips
WHERE fare > 2 AND fare < 200 
  AND trip_miles > 0 
  AND trip_seconds > 60
GROUP BY hour, weekday

