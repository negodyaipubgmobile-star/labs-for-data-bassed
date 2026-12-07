SELECT 
    a.model->>'en' AS airplane_model, 
    s.fare_conditions, 
    COUNT(*) AS seats_count
FROM bookings.airplanes_data a
JOIN bookings.seats s ON a.airplane_code = s.airplane_code
GROUP BY a.model->>'en', s.fare_conditions
ORDER BY a.model->>'en', s.fare_conditions;