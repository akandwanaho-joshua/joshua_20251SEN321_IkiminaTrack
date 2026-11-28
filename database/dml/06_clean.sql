-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

ALTER SESSION SET CONTAINER = g1_20251sen321_joshua_ikimina_db;

-- Clean the data in the staging table
UPDATE STAGING_LOANS
SET 
    -- If member_id is blank, use the loan id as the member id
    member_id = CASE WHEN member_id IS NULL OR TRIM(member_id) = '' THEN id ELSE TRIM(member_id) END,
    
    -- Remove the % sign from the interest rate
    int_rate = REPLACE(TRIM(int_rate), '%', ''),
    
    -- Trim any extra spaces
    loan_status = TRIM(loan_status),
    loan_amnt = TRIM(loan_amnt),
    annual_inc = TRIM(annual_inc);

-- Verification Query:
SELECT COUNT(*) AS total_rows FROM STAGING_LOANS;
