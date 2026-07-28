-- =====================================================
-- STEP 4: Backup & Restore (High Availability Practice)
-- NOTE: The mysqldump/mysql commands below run in TERMINAL
--       (Command Prompt / Terminal), NOT inside Workbench.
--       This file just documents the steps + gives you the
--       verification queries to run back in Workbench.
-- =====================================================

-- ---------------------------------------------------------
-- 1) In TERMINAL (not Workbench), run this to take a backup:
--
--    mysqldump -u root -p support_sim_db > backup.sql
--
--    (If "mysqldump" is not recognized, first cd into your
--     MySQL bin folder, e.g. on Windows:
--     cd "C:\Program Files\MySQL\MySQL Server 8.0\bin"
--     then run the command above again from there.)
-- ---------------------------------------------------------

-- 2) Back in Workbench, simulate a disaster:
USE support_sim_db;
DROP TABLE Orders;

-- ---------------------------------------------------------
-- 3) Back in TERMINAL, restore from the backup:
--
--    mysql -u root -p support_sim_db < backup.sql
-- ---------------------------------------------------------

-- 4) Back in Workbench, verify restore worked (should show 10000):
USE support_sim_db;
SELECT COUNT(*) AS total_rows FROM Orders;
