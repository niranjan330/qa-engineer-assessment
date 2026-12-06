-- Shady Meadows B&B
-- PostgreSQL Database Verification
-- Purpose: Inspect schema and prepare booking data validation.

-- 1. List all tables in the current database
SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_schema NOT IN ('information_schema', 'pg_catalog')
  AND table_type = 'BASE TABLE'
ORDER BY table_schema, table_name;


-- 2. Inspect columns and data types
SELECT table_name, column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
ORDER BY table_name, ordinal_position;


-- 3. Find possible booking-related tables
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE'
  AND table_name ILIKE '%booking%';


-- 4. Find possible room-related tables
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE'
  AND table_name ILIKE '%room%';


-- 5. EXAMPLE ONLY: Check duplicate booking IDs.
-- Replace booking and booking_id with actual table and column names.
-- SELECT booking_id, COUNT(*)
-- FROM public.booking
-- GROUP BY booking_id
-- HAVING COUNT(*) > 1;


-- 6. EXAMPLE ONLY: Check bookings with invalid date ranges.
-- Replace table and column names with actual schema names.
-- SELECT *
-- FROM public.booking
--