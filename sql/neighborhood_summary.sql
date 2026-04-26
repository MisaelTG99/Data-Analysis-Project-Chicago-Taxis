SELECT 
    pickup_community_area, 
    COUNT(*) as trips, 
    ROUND(AVG(fare),2) as avg_fare, 
    ROUND(AVG(tips / NULLIF(fare+extras+tolls,0)) * 100, 1) as avg_tip_pct, 
    ROUND(AVG(trip_miles / (trip_seconds/3600.0)), 1) as avg_speed_mph 
FROM trips 
WHERE fare > 2 AND trip_miles > 0.1 
    AND trip_seconds > 60 
    AND pickup_community_area IS NOT NULL 
GROUP BY pickup_community_area 
ORDER BY trips DESC