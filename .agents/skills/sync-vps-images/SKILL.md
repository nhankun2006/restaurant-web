---
name: sync-vps-images
description: >-
  Sync new food or gallery images to the Azure VPS, map their paths in
  backend/seed_data.sql, and inject updated SQL into the VPS PostgreSQL database.
  Use this skill whenever the user asks to upload, sync, or deploy new images
  and update menu items on the VPS without repeating setup discovery.
---

# Sync Images & Update VPS Database

Use this workflow to upload new images from the local workspace to the Azure VPS, link them in `backend/seed_data.sql`, and refresh the VPS PostgreSQL database.

## 1. Load VPS Connection Details

Read `backend/.local` (not tracked by git) to get:
- `AZURE_VPS` (the VPS IP address)
- SSH key path (typically `~/Downloads/restaurant_key.pem`)
- SSH user: `azureuser`

## 2. Sync Images to the VPS

- Local food images: `./backend/static/images/food/`
- Remote food images: `~/restaurant/backend/static/images/food/` (note: singular `food`, not `foods`)
- Other remote image folders under `~/restaurant/backend/static/images/`: `gallery/`, `Combo_menu_no_cost/`

Compare local vs remote files first, then transfer missing/updated files.
- Try `rsync -avz -e "ssh -i ~/Downloads/restaurant_key.pem" ./backend/static/images/food/ azureuser@<AZURE_VPS>:~/restaurant/backend/static/images/food/`
- If `rsync` is not installed on the VPS (`rsync: command not found`), fall back to `scp -p`:
  ```bash
  scp -p -i ~/Downloads/restaurant_key.pem ./backend/static/images/food/<file1> ... azureuser@<AZURE_VPS>:~/restaurant/backend/static/images/food/
  ```

## 3. Map Image Paths in `backend/seed_data.sql`

- Update the matching `menu_items` rows in `backend/seed_data.sql` so `image_url` is `'/images/food/<filename>'` (matching the Dish name).
- If a dish does not exist yet in `backend/seed_data.sql`, add a new `INSERT` row under its category.

## 4. Upload & Inject SQL into VPS PostgreSQL

> **Warning:** `backend/schema.sql` drops and recreates all tables (`DROP TABLE ... CASCADE`), and `backend/seed_data.sql` truncates and re-seeds them. Confirm the user wants a full schema/seed refresh before running if live bookings exist.

1. Copy both SQL files to `~/restaurant/` on the VPS:
   ```bash
   scp -p -i ~/Downloads/restaurant_key.pem ./backend/schema.sql ./backend/seed_data.sql azureuser@<AZURE_VPS>:~/restaurant/
   ```
2. Inject into the VPS PostgreSQL database (`127.0.0.1:5432`, database `restaurant`):
   ```bash
   ssh -i ~/Downloads/restaurant_key.pem azureuser@<AZURE_VPS> \
     "psql postgresql://postgres:svcntt@127.0.0.1:5432/restaurant -v ON_ERROR_STOP=1 -f ~/restaurant/schema.sql -f ~/restaurant/seed_data.sql"
   ```

## 5. Validation

1. Verify all new image files exist on the VPS with matching byte sizes (`ls -la ~/restaurant/backend/static/images/food/`).
2. Verify the updated `image_url` values in PostgreSQL on the VPS:
   ```bash
   ssh -i ~/Downloads/restaurant_key.pem azureuser@<AZURE_VPS> \
     "psql postgresql://postgres:svcntt@127.0.0.1:5432/restaurant -c \"SELECT name, image_url FROM menu_items WHERE image_url LIKE '/images/food/%' ORDER BY id;\""
   ```
