-- =====================================================
-- STEP 3: Diagnose & Fix (AFTER fix)
-- Run 02_incident_before.sql first!
-- =====================================================

USE support_sim_db;

-- Create composite index on the filtered columns
CREATE INDEX idx_status_date ON Orders(status, order_date);

-- Re-check execution plan - "type" should now say "range" or "ref" instead of "ALL"
EXPLAIN SELECT * FROM Orders 
WHERE status = 'Completed' AND order_date BETWEEN '2023-06-01' AND '2023-12-31';

-- >>> TAKE SCREENSHOT HERE: save as screenshots/after_index.png <<<

-- Measure new (faster) query duration
SET profiling = 1;

SELECT * FROM Orders 
WHERE status = 'Completed' AND order_date BETWEEN '2023-06-01' AND '2023-12-31';

SHOW PROFILES;

-- >>> TAKE SCREENSHOT HERE: note the new (smaller) Duration value <<<
-- Compare this Duration to the one from 02_incident_before.sql
