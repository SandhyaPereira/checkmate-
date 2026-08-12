# AI-Assisted SQL Verification

## Plain-English question
"Which technicians generated more repair revenue than the average technician revenue, and how much did each generate?"

## Example local-LLM draft
```sql
SELECT t.full_name, SUM(i.total_amount) AS revenue
FROM technician t
JOIN invoice i ON i.technician_id = t.technician_id
GROUP BY t.full_name
HAVING revenue > AVG(revenue);
```

## Problems found
1. `invoice` does not contain `technician_id`; revenue must be traced Invoice -> Repair Order -> Technician.
2. `AVG(revenue)` cannot be used that way in the same grouped query in SQLite.
3. The alias `revenue` is not a safe basis for computing the average across technician groups.
4. The draft does not clearly define whether unpaid invoices count.

## Corrected query
```sql
SELECT
    t.full_name,
    ROUND(SUM(i.total_amount), 2) AS revenue
FROM technician t
JOIN repair_order ro ON ro.technician_id = t.technician_id
JOIN invoice i ON i.repair_order_id = ro.repair_order_id
WHERE i.payment_status = 'Paid'
GROUP BY t.technician_id, t.full_name
HAVING SUM(i.total_amount) > (
    SELECT AVG(tech_revenue)
    FROM (
        SELECT SUM(i2.total_amount) AS tech_revenue
        FROM technician t2
        JOIN repair_order ro2 ON ro2.technician_id = t2.technician_id
        JOIN invoice i2 ON i2.repair_order_id = ro2.repair_order_id
        WHERE i2.payment_status = 'Paid'
        GROUP BY t2.technician_id
    )
)
ORDER BY revenue DESC;
```

## Verification
The corrected query was executed against `repair-shop.sqlite`. The result is consistent with the independently calculated technician totals in the dashboard data. The LLM draft was useful as a starting point, but schema relationships and aggregate logic required manual correction.
