-- Retrieve the crime scene description

SELECT description
FROM crime_scene_reports
WHERE month = 7
    AND day = 28
    AND street = 'Humphrey Street';

-- Read the transcripts of the three witness interviews

SELECT name,
       transcript
FROM interviews
WHERE month = 7
    AND day = 28;

-- Find all cars that left the bakery parking lot
-- within 10 minutes after the robbery (10:15),
-- then identify the owners of those vehicles

SELECT p.name,
       p.phone_number,
       p.passport_number,
       b.license_plate
FROM bakery_security_logs AS b
JOIN people AS p ON b.license_plate = p.license_plate
WHERE b.month = 7
    AND b.day = 28
    AND b.hour = 10
    AND b.minute BETWEEN 16 AND 25
    AND b.activity = 'exit'
ORDER BY p.name;

-- Find everyone who withdrew money from the
-- Leggett Street ATM on the day of the robbery

SELECT p.name,
       p.phone_number,
       p.license_plate,
       ba.account_number,
       ba.creation_year,
       atm.amount
FROM atm_transactions AS atm
JOIN bank_accounts AS ba ON atm.account_number = ba.account_number
JOIN people AS p ON ba.person_id = p.id
WHERE atm.month = 7
    AND atm.day = 28
    AND atm.atm_location = 'Leggett Street'
    AND atm.transaction_type = 'withdraw'
ORDER BY p.name;

-- Retrieve all phone calls made on the day of the robbery
-- that lasted less than one minute

SELECT p1.name,
       pc.caller,
       p2.name,
       pc.receiver
FROM phone_calls AS pc
JOIN people AS p1 ON pc.caller = p1.phone_number
JOIN people AS p2 ON pc.receiver = p2.phone_number
WHERE pc.month = 7
    AND pc.day = 28
    AND pc.duration < 60
ORDER BY p1.name;

-- Find the earliest flight departing the following day

SELECT a1.abbreviation,
       a1.full_name,
       a1.city,
       a2.abbreviation,
       a2.full_name,
       a2.city
FROM flights AS f
JOIN airports AS a1 ON f.origin_airport_id = a1.id
JOIN airports AS a2 ON f.destination_airport_id = a2.id
WHERE f.month = 7
    AND f.day = 29
ORDER BY f.hour,
         f.minute
LIMIT 1;

-- List all passengers on the earliest flight
-- departing the following day

SELECT pe.name
FROM people AS pe
JOIN passengers AS pa ON pe.passport_number = pa.passport_number
WHERE pa.flight_id =
        (SELECT id
         FROM flights
         WHERE month = 7
             AND day = 29
         ORDER BY hour,
                  minute
         LIMIT 1)
ORDER BY pe.name;
