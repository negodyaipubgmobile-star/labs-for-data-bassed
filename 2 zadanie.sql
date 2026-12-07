SELECT 
    model->>'en' AS model, 
    range, 
    speed
FROM bookings.airplanes_data
WHERE model->>'en' LIKE 'Airbus%' OR model->>'en' LIKE 'Boeing%';