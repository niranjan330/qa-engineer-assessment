-- 1. Count confirmed bookings and total booked value for every room, including rooms with zero bookings.
SELECT
    r.id,
    r.room_number,
    COUNT(b.id) FILTER (WHERE LOWER(b.status) = 'confirmed') AS confirmed_bookings,
    COALESCE(
        SUM(b.totalprice) FILTER (WHERE LOWER(b.status) = 'confirmed'),
        0
    ) AS total_booked_value
FROM rooms r
LEFT JOIN bookings b ON b.room_id = r.id
GROUP BY r.id, r.room_number
ORDER BY r.id;


-- 2. Find guests with more than one booking.
SELECT
    g.id,
    g.firstname,
    g.lastname,
    COUNT(b.id) AS booking_count
FROM guests g
JOIN bookings b ON b.guest_id = g.id
GROUP BY g.id, g.firstname, g.lastname
HAVING COUNT(b.id) > 1
ORDER BY g.id;


-- 3. Find rooms free for every night from 12 March to the morning of 14 March 2026.
-- A checkout on 12 March or earlier does not block the room.
SELECT
    r.id,
    r.room_number
FROM rooms r
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.room_id = r.id
      AND LOWER(b.status) = 'confirmed'
      AND b.checkin < DATE '2026-03-14'
      AND b.checkout > DATE '2026-03-12'
)
ORDER BY r.id;


-- 4. Calculate nights booked per room during March 2026.
SELECT
    r.id,
    r.room_number,
    COALESCE(
        SUM(
            GREATEST(
                0,
                LEAST(b.checkout, DATE '2026-04-01')
                - GREATEST(b.checkin, DATE '2026-03-01')
            )
        ),
        0
    ) AS nights_booked
FROM rooms r
LEFT JOIN bookings b
    ON b.room_id = r.id
   AND LOWER(b.status) = 'confirmed'
   AND b.checkin < DATE '2026-04-01'
   AND b.checkout > DATE '2026-03-01'
GROUP BY r.id, r.room_number
ORDER BY r.id;