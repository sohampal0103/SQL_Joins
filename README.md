# SQL Joins (Inner, Left, Right, Full) – Task 5

Goal: Learn to combine data from multiple tables using SQL joins. This folder contains ready-to-run scripts for SQLite and MySQL.

## Files
- `sqlite_joins.sql` – Schema, sample data, and INNER/LEFT/RIGHT(simulated)/FULL(simulated) join queries for SQLite.
- `mysql_joins.sql` – Schema, sample data, and INNER/LEFT/RIGHT/FULL(simulated) join queries for MySQL.

## What the scripts do
- Create two related tables: `Customers` and `Orders`.
- Insert sample data including:
  - customers 1..3
  - orders for customer 1 and 2
  - an order with `CustomerID = NULL`
  - an orphan order with `CustomerID = 999` (no matching customer)
- Show each join type and how results differ.

## Run in DB Browser for SQLite
1. Open DB Browser for SQLite.
2. Create or open a database (any `.sqlite` file; empty is fine).
3. Open Execute SQL tab and load `sqlite_joins.sql`.
4. Run statements. Execute the SELECTs one-by-one to compare results.

Optional CLI (macOS zsh):
```zsh
# In this folder
sqlite3 join_demo.sqlite < "sqlite_joins.sql"
# Then explore results interactively if you want
sqlite3 join_demo.sqlite
.mode column
.headers on
SELECT 'INNER' as q; -- etc
```

## Run in MySQL Workbench
1. Connect to your MySQL server.
2. Create/select a schema (optional lines in the script are commented).
3. Open `mysql_joins.sql` and execute. Run the SELECTs one-by-one to compare.

Optional CLI (macOS zsh):
```zsh
# Replace with your user/host; will prompt for password
mysql -u root -p < "mysql_joins.sql"
```

## Notes on support
- SQLite doesn’t support RIGHT or FULL OUTER joins directly:
  - RIGHT JOIN is simulated by swapping tables in a LEFT JOIN.
  - FULL OUTER JOIN is simulated with `UNION` of the two LEFT-style queries.
- MySQL supports RIGHT JOIN but not FULL OUTER JOIN (use `UNION`).

## Exercises
- Add a `Customers` row with no orders and observe LEFT/FULL results.
- Add more orphan orders and see how RIGHT/FULL change.
- Try `COUNT(*)` grouped by customer to see aggregate effects of joins.

Happy querying!
