# Database Health Monitoring & Incident Simulation

## Overview
Simulated a production database performance issue in MySQL and resolved it
using root cause analysis and indexing — mimicking real Application Support
Engineer workflows (monitoring, tuning, incident ownership, HA practices).

## Steps Performed
1. Created a MySQL database with 10,000+ sample order records
2. Identified a slow query using `EXPLAIN` (full table scan detected)
3. Diagnosed root cause: missing index on filtered columns
4. Applied a composite index, significantly reducing query time
5. Performed backup and disaster recovery simulation using `mysqldump`
6. Documented findings in an incident report

## How to Run (MySQL Workbench)
1. Open MySQL Workbench, connect to your local MySQL server
2. Open `01_setup_schema.sql` → select all → execute (creates DB + 10k rows)
3. Open `02_incident_before.sql` → execute → screenshot the `EXPLAIN` result
   (type = ALL) and the query duration
4. Open `03_fix_index.sql` → execute → screenshot the `EXPLAIN` result
   (type = range/ref) and the new, faster duration
5. Follow `04_backup_restore_instructions.sql` for the backup/restore steps
   (these use the terminal, not Workbench, for the `mysqldump`/`mysql` commands)
6. Fill in your actual numbers in `incident_report.md`

## Results
- Before fix: Full table scan, slower query time
- After fix: Indexed scan, significantly faster query time

## Files
- `01_setup_schema.sql` - Database and table creation + sample data
- `02_incident_before.sql` - Query showing the performance issue
- `03_fix_index.sql` - Index creation and fix verification
- `04_backup_restore_instructions.sql` - Backup/restore (HA) steps
- `incident_report.md` - Root cause analysis writeup
- `screenshots/` - Put your before/after EXPLAIN screenshots here
