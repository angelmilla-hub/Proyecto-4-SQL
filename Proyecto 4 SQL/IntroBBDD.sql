-- PROYECTO 4: SQL
-- Base de datos: Demo Airlines (PostgreSQL)
-- EJERCICIO 1
-- Recuperar los vuelos y su identificador
-- que figuren con status On Time.
SELECT flight_id,
    status
FROM bookings.flights
WHERE status = 'On Time';
-- EJERCICIO 2
-- Extraer todas las columnas de la tabla bookings
-- de las reservas con un importe total mayor a 1.000.000.
SELECT *
FROM bookings.bookings
WHERE total_amount > 1000000;
-- EJERCICIO 3
-- Extraer todas las columnas de los modelos de aviones disponibles.
-- En la versión actualizada, la tabla se llama airplanes_data.
SELECT *
FROM bookings.airplanes_data;
-- EJERCICIO 4
-- Obtener los identificadores de vuelos realizados con un Boeing 737.
-- El código 733 del enunciado no está disponible en esta versión.
SELECT flight_id
FROM bookings.timetable
WHERE airplane_code = '733'
    AND actual_departure IS NOT NULL;
-- Adaptación a la versión instalada:
-- Boeing 737 MAX 7, código 7M7.
SELECT flight_id
FROM bookings.timetable
WHERE airplane_code = '7M7'
    AND actual_departure IS NOT NULL;
-- EJERCICIO 5
-- Mostrar la información detallada de los tickets
-- de los pasajeros que se llaman Irina.
SELECT *
FROM bookings.tickets
WHERE passenger_name ILIKE 'Irina %';
-- EJERCICIO 6 (OPCIONAL)
-- Mostrar las ciudades con más de un aeropuerto.
SELECT city,
    country,
    COUNT(*) AS numero_aeropuertos
FROM bookings.airports
GROUP BY city,
    country
HAVING COUNT(*) > 1
ORDER BY numero_aeropuertos DESC;
-- EJERCICIO 7 (OPCIONAL)
-- Mostrar el número de vuelos por modelo de avión.
SELECT a.airplane_code,
    a.model,
    COUNT(*) AS numero_vuelos
FROM bookings.timetable AS t
    JOIN bookings.airplanes AS a ON t.airplane_code = a.airplane_code
GROUP BY a.airplane_code,
    a.model
ORDER BY numero_vuelos DESC;
-- EJERCICIO 8 (OPCIONAL)
-- Mostrar las reservas con más de un billete y varios pasajeros.
-- DISTINCT evita contar dos veces al mismo pasajero
-- cuando tiene un billete de ida y otro de vuelta.
SELECT book_ref,
    COUNT(*) AS numero_billetes,
    COUNT(DISTINCT passenger_id) AS numero_pasajeros
FROM bookings.tickets
GROUP BY book_ref
HAVING COUNT(DISTINCT passenger_id) > 1
ORDER BY numero_pasajeros DESC;
-- EJERCICIO 9 (OPCIONAL)
-- Mostrar los vuelos con retraso de salida superior a una hora.
-- Calculamos el retraso restando la salida programada
-- a la salida real.
SELECT flight_id,
    route_no,
    scheduled_departure,
    actual_departure,
    actual_departure - scheduled_departure AS retraso
FROM bookings.flights
WHERE actual_departure - scheduled_departure > INTERVAL '1 hour'
ORDER BY retraso DESC;
