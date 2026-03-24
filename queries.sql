-- 1. Top airlines by number of flights
-- This query counts how many flights each airline operates
SELECT 
    a.airline_name, 
    COUNT(f.flight_id) AS total_flights
FROM flights f
JOIN airline a ON f.airline_id = a.airline_id
GROUP BY a.airline_name
ORDER BY total_flights DESC;


-- 2. Most popular routes
-- This query finds the most frequent flight routes between cities
SELECT     
    dep.city AS departure_city,
    arr.city AS arrival_city,
    COUNT(*) AS total_flights
FROM flights f
JOIN airport dep ON f.departure_airport_id = dep.airport_id
JOIN airport arr ON f.arrival_airport_id = arr.airport_id
GROUP BY dep.city, arr.city
ORDER BY total_flights DESC;


-- 3. Total revenue
-- This query calculates total revenue from all bookings
SELECT 
    SUM(price) AS total_revenue
FROM booking;


-- 4. Top passengers by spending
-- This query identifies passengers who spent the most on bookings
SELECT     
    p.first_name,
    p.last_name,
    SUM(b.price) AS total_spent
FROM booking b
JOIN passengers p ON b.passenger_id = p.passenger_id
GROUP BY p.passenger_id
ORDER BY total_spent DESC;


-- 5. Total baggage weight
-- This query calculates total baggage weight across all bookings
SELECT 
    SUM(weight_in_kg) AS total_baggage_weight
FROM baggage;