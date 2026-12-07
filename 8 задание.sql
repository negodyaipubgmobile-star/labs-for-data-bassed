SELECT 
    t.passenger_id,
    t.passenger_name,
    COUNT(s.ticket_no) AS segments_count,
    COUNT(DISTINCT s.fare_conditions) AS classes_count
FROM bookings.tickets t
JOIN bookings.segments s ON t.ticket_no = s.ticket_no
GROUP BY t.passenger_id, t.passenger_name
ORDER BY classes_count DESC, segments_count DESC
LIMIT 50;