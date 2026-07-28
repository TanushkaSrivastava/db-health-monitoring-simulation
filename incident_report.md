# Incident Report: Slow Query Performance on Orders Table

## Issue
A query filtering orders by `status` and `order_date` range was taking
significantly longer than expected on a 10,000-row table.

## Investigation
Used `EXPLAIN` to analyze the query execution plan. Found that MySQL was
performing a full table scan (`type: ALL`) because no index existed on the
filtered columns (`status`, `order_date`).

## Root Cause
Missing composite index on frequently queried columns (`status`, `order_date`).

## Resolution
Created a composite index:
```sql
CREATE INDEX idx_status_date ON Orders(status, order_date);
```

## Result
- Before: Full table scan (`type: ALL`), query duration ~__X__ seconds
- After: Index range scan (`type: range`), query duration ~__Y__ seconds
- Performance improvement: ~__Z__% faster

*(Fill in X, Y, Z from your own screenshots/profiling output.)*

## Additional Actions
- Performed backup using `mysqldump` to ensure recoverability
- Simulated table loss (`DROP TABLE`) and successful restoration to validate
  disaster recovery process

## Prevention / Recommendation
Review query patterns regularly and proactively index columns used in
`WHERE` clauses, especially on large, frequently-queried tables.
