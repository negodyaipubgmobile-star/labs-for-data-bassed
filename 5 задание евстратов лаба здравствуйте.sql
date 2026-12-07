SELECT 
    r.route_no, 
    r.departure_airport, 
    r.arrival_airport, 
    r.airplane_code,
    a.model->>'en' AS airplane_model
FROM bookings.routes r
JOIN bookings.airplanes_data a ON r.airplane_code = a.airplane_code;