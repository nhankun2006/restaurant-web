# Updating menu prices

This guide covers `menu_items.price` in the VPS `restaurant` database and the corresponding prices in `backend/seed_data.sql`. Seed prices are expressed in Vietnamese dong; for example, `120000` means 120,000 VND. This procedure updates existing dishes. If a dish does not exist or the requested price is unclear, clarify before changing anything.

## 1. Identify the changes

1. List the dish names, categories, and requested new prices. Check the amounts, currency, and scope; do not guess a new price.
2. Connect to PostgreSQL on the VPS using the current deployment configuration. VPS details are in the untracked `backend/.local` file. Do not put passwords or other sensitive connection details in documentation, source code, or logs.
3. Read the current database price for each dish using its name and category slug. Each dish must match exactly one row; stop for missing or ambiguous matches. Compare the price in `backend/seed_data.sql` as well. Investigate unexpected discrepancies before changing either value.
4. Prepare the corresponding price changes in `backend/seed_data.sql`, preserving unrelated edits. Editing the seed file affects future database initialization; it does not update the running database.

Example query for the current price (replace the name and category with the actual values):

```sql
SELECT m.id, c.slug AS category, m.name, m.price
FROM menu_items AS m
JOIN categories AS c ON c.id = m.category_id
WHERE c.slug = 'mon-goi' AND m.name = 'Gỏi ngó sen tôm thịt';
```

## 2. Update the database

Change only the `price` column of the requested rows. Use a transaction and include the previously observed price in the update condition to detect concurrent changes. Verify that the number of updated rows matches the expected number of dishes. For a batch, check every item and roll back the entire transaction if any item does not match. Use parameters or correctly escaped SQL literals for input values.

The following is an example for **one** dish; its prices are illustrative and must not be run as-is on the VPS:

```sql
BEGIN;

DO $$
DECLARE
    updated_count integer;
BEGIN
    UPDATE menu_items AS m
    SET price = 130000
    FROM categories AS c
    WHERE m.category_id = c.id
      AND c.slug = 'mon-goi'
      AND m.name = 'Gỏi ngó sen tôm thịt'
      AND m.price = 120000; -- Previously verified price

    GET DIAGNOSTICS updated_count = ROW_COUNT;
    IF updated_count <> 1 THEN
        RAISE EXCEPTION 'Expected one updated row, got %', updated_count;
    END IF;
END $$;

COMMIT;
```

On error, roll back and investigate before retrying; do not remove the old-price condition to force an update. Do not run `schema.sql` or rerun `seed_data.sql` to change prices: those scripts drop tables or truncate existing data.

## 3. Verify and finish

- Read each affected database row after commit and compare it with the requested new price. Confirm the seed file has the same price.
- If an error leaves the database and seed out of sync, report what completed and address what remains. Do not report completion before checking both.
- Report the dishes changed, their old and new prices, and any unresolved items. If checking the UI or API, note that prices may be cached; the database is the primary verification point.
