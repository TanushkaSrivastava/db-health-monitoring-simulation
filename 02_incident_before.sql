-- =====================================================
-- STEP 2: Show the Problem (BEFORE fix)
-- Run 01_setup_schema.sql first!
-- =====================================================

USE support_sim_db;

-- Check execution plan - look at the "type" column
-- It should say "ALL" = full table scan = BAD/SLOW
EXPLAIN SELECT * FROM Orders 
WHERE status = 'Completed' AND order_date BETWEEN '2023-06-01' AND '2023-12-31';

-- >>> TAKE SCREENSHOT HERE: save as screenshots/before_fullscan.png <<<

-- Measure actual query duration
SET profiling = 1;

SELECT * FROM Orders 
WHERE status = 'Completed' AND order_date BETWEEN '2023-06-01' AND '2023-12-31';

SHOW PROFILES;

-- >>> TAKE SCREENSHOT HERE: note the Duration value <<<
