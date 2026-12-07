SELECT 
    t.passenger_name, 
    s.flight_id, 
    a.model->>'en' AS airplane_model, 
    bp.seat_no, 
    s.fare_conditions AS paid_class, 
    st.fare_conditions AS actual_seat_class
FROM bookings.segments s
JOIN bookings.tickets t ON s.ticket_no = t.ticket_no
JOIN bookings.flights f ON s.flight_id = f.flight_id
JOIN bookings.routes r ON f.route_no = r.route_no
JOIN bookings.airplanes_data a ON r.airplane_code = a.airplane_code
JOIN bookings.boarding_passes bp ON s.ticket_no = bp.ticket_no AND s.flight_id = bp.flight_id
JOIN bookings.seats st ON a.airplane_code = st.airplane_code AND bp.seat_no = st.seat_no
WHERE s.fare_conditions <> st.fare_conditions
LIMIT 20;