# SQL Test: Restaurant Management Database

A MySQL test from the Blossom Academy data analytics programme. It covers designing a small restaurant database, loading data, changing the schema, and querying it.

## Skills demonstrated

- Creating a database and tables (`CREATE DATABASE`, `CREATE TABLE`)
- Column types and constraints: `PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`, `DEFAULT`
- Inserting data (`INSERT INTO ... VALUES`)
- Inspecting structure and data (`DESCRIBE`, `SELECT`)
- Changing a schema and its data: `ALTER TABLE ... ADD COLUMN`, `RENAME COLUMN`, `DROP COLUMN`, and `UPDATE ... CASE`
- Written answers explaining primary keys, auto-increment, `NOT NULL`, `UNIQUE` and `DEFAULT`

## What the script does

`JOHNBELOVED KESSIE (SQL TEST).sql` runs top to bottom:

1. Creates `restaurant_management_db`.
2. Creates `products` (`Menu_ID`, `Item_Name`, `Category`, `Unit_Price`, `Available_Quantity` with default 0, `DateAdded`) and inserts 8 Ghanaian menu items (for example Jollof Rice, Kelewele, Sobolo).
3. Creates `customers` (auto-increment `Customer_ID`, name, gender, `Payment_type`, `Amount`, `Sale_Date`) and inserts 5 sales records.
4. Describes and selects from both tables.
5. Adds a `City` column to `customers`, fills it with an `UPDATE ... CASE`, then drops it again.
6. Renames `products.Unit_Price` to `Price`.
7. Ends with short written definitions of the constraints used.

## How to run

Requires MySQL 8 (or compatible).

```bash
mysql -u <user> -p < "JOHNBELOVED KESSIE (SQL TEST).sql"
```

The script creates the database itself. Run it on a fresh server, because it will fail if `restaurant_management_db` already exists.

## Files

| File | Purpose |
| --- | --- |
| `JOHNBELOVED KESSIE (SQL TEST).sql` | Complete solution script |
