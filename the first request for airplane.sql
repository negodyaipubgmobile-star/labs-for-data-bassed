SELECT model, range, speed
FROM bookings.airplanes_data
WHERE range BETWEEN 3000 AND 7000
ORDER BY range DESC;