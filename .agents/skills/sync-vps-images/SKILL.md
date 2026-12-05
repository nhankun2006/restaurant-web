---
name: sync-vps-images
description: >-
  Sync approved food or gallery images to the Azure VPS and update their
  mappings in backend/seed_data.sql and the live PostgreSQL database. Use when
  asked to upload, sync, or deploy images and update the VPS menu or gallery.
---

# Sync images to the VPS

For an ordinary image sync, preserve existing database tables and data. Upload the approved images, update their seed mappings, and update only the affected image fields in the live database. Do not execute the full schema or seed scripts for an image-only sync.

## Connection and locations

- Read `AZURE_VPS` from `backend/.local`; do not expose its contents or credentials in output. SSH user is `azureuser`; the key is normally `~/Downloads/restaurant_key.pem`.
- Local food images: `backend/static/images/food/`. Remote: `~/restaurant/backend/static/images/food/` (singular `food`). Other image folders include `gallery/` and `Combo_menu_no_cost/` under `backend/static/images/`.
- The VPS PostgreSQL service is on `127.0.0.1:5432`, database `restaurant`. The backend serves images under `/images/` and normally listens on VPS port `8000`.

## 1. Identify and check the approved files

1. Identify the exact images and corresponding dishes or gallery entries covered by the user's request. Preserve source and review information where available. Copy approved images into the appropriate local static folder if necessary.
2. Compare local and remote filenames **and SHA-256 hashes** before upload. A matching filename with a different hash is a conflict, not an automatic overwrite: resolve it within the user's authorization (for example, use a distinct filename) or ask before replacing an existing file. Also avoid overwriting a different local file. Identical remote files need not be uploaded again.
3. Upload only the intended files to the matching remote directory. `rsync` is suitable when available on both hosts; otherwise use `scp -p`. Verify the remote SHA-256 hashes against the local files after transfer. Stop before database changes if uploads or verification fail.

## 2. Update the local seed mappings

Update the appropriate existing row in `backend/seed_data.sql`, for example a food item's `image_url` to `/images/food/<filename>`. Preserve unrelated and pre-existing edits. If a requested dish is missing from the seed, add it only when the request and available information authorize and support creating that menu item; otherwise report it for resolution. Updating the seed file does not update the live database by itself.

## 3. Update the live database without resetting it

Before making changes, query the live database and confirm that every intended dish resolves to **exactly one** row, using the dish name together with category slug when available. Apply equivalent unique identification for gallery entries. If a match is missing or ambiguous, do not guess or update that entry; report the discrepancy. Check the current image path so an unexpected concurrent or existing change is not silently replaced.

Use a targeted `UPDATE` that changes only the image field of each identified row. For example, the shape for a menu item is:

```sql
UPDATE menu_items AS m
SET image_url = '/images/food/example.jpg'
FROM categories AS c
WHERE m.category_id = c.id
  AND c.slug = 'mon-ga'
  AND m.name = 'Example dish'
  AND m.image_url IS NOT DISTINCT FROM NULL;
```

Substitute the actual category, name, new path, and previously observed old path; the `NULL` in the example is only for a row whose previous value was null. Use parameters or correctly escaped SQL literals. For a batch, execute in a transaction and verify the affected row count; roll back if it differs from the expected count or a previously observed value changed. Do not insert a new live menu or gallery row merely because matching failed; creation requires the user's request and all required values. Do not delete rows, alter the schema, or reset tables as part of an ordinary image sync.

## 4. Verify

- Query the affected records and confirm each saved image path matches the intended file.
- Confirm each new image is actually served over HTTP, using the corresponding URL such as `http://127.0.0.1:8000/images/food/<filename>` on the VPS or the configured public endpoint. Check for a successful response and nonempty image content, and report failures; file existence alone is insufficient.
- Report what was synced and any unresolved matches, upload failures, or HTTP failures.

## Explicit full reset only

`backend/schema.sql` drops and recreates tables; `backend/seed_data.sql` truncates and reseeds data, including bookings. Neither creates a replacement database or switches traffic. The old procedure copies these two files to `~/restaurant/` and runs them with `psql -v ON_ERROR_STOP=1` against the existing `restaurant` database. Use this destructive full refresh only when the user explicitly requests or confirms a full reset after its effects are clear, not as a routine image sync. Check the current environment and backup/recovery situation first.
