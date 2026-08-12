# Assignment 10 - Databases, SQL, ERD & BI Dashboard

## Database choice
SQLite was used because it is open source, portable, and can be opened directly in DBeaver Community.

## Deliverables
- `repair-shop.drawio`
- `repair-shop-erd.png`
- `repair-shop.sqlite`
- `schema.sql`
- `seed.sql`
- `queries.sql`
- `sample-output.txt`
- `dashboard-screenshot.png`
- `dashboard-notes.md`
- `data-landscape.md`
- `ai-sql-verification.md`
- combined PDF

## Running the database
Option A - DBeaver:
1. Create a new SQLite connection.
2. Point it to `repair-shop.sqlite`.
3. Open SQL Editor and run queries from `queries.sql`.

Option B - SQLite CLI:
```bash
sqlite3 repair-shop.sqlite
.read queries.sql
```

## Recreating from scratch
```bash
sqlite3 repair-shop-new.sqlite < schema.sql
sqlite3 repair-shop-new.sqlite < seed.sql
sqlite3 repair-shop-new.sqlite < queries.sql
```

## GitHub
Upload the complete extracted folder so both SQL source and visual outputs are reviewable.


## Readable replacement
Use `Assignment-10-Databases-SQL-ERD-BI-Dashboard-READABLE.pdf`, `repair-shop-READABLE.drawio`, `repair-shop-erd-READABLE.png`, and `dashboard-screenshot-READABLE.png` for submission. These replace the earlier small-font visual files.
