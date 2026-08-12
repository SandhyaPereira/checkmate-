# BI Dashboard Build Notes

The included `dashboard-screenshot.png` is a Metabase/Superset-style dashboard reference generated from the actual SQLite seed data.

## Dashboard elements
- KPI: total paid revenue
- KPI: average completed repair turnaround
- KPI: number of open/in-progress repair orders
- Bar chart: revenue by technician
- Bar chart: completed repairs by device type
- Bar chart: average turnaround by device type
- Summary card: invoice count, total, average, maximum, and minimum

## Reproducing in Metabase
1. Start Metabase and add a database connection.
2. Select SQLite if your deployment supports it, or load the same schema/seed into PostgreSQL.
3. Create questions using the SQL in `queries.sql`.
4. Visualize Q1 as a horizontal bar chart.
5. Visualize completed repairs by device type as a bar chart.
6. Visualize Q3 as a bar chart.
7. Add KPI cards for total revenue, average turnaround, and open work.
8. Add all cards to a dashboard named `Repair Shop Operations`.

A live Metabase/Superset instance is not connected in this environment, so the package does not falsely claim a published dashboard URL.
