-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

-- Step 1: We created the STAGING_LOANS table using the DDL script.
-- Step 2: We used SQL Developer's "Import Data" wizard to load the 
-- ikimina_loans_raw.csv file into the STAGING_LOANS table.
-- This kept all columns as VARCHAR2 so no rows were rejected during the load.

-- Verification Query:
SELECT COUNT(*) FROM STAGING_LOANS;
