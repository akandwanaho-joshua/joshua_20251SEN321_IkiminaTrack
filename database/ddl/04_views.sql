-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

-- Reporting View
CREATE OR REPLACE VIEW vw_loan_details AS
SELECT l.loan_id, m.first_name, m.last_name, l.loan_amount, l.loan_status
FROM LOANS l JOIN MEMBERS m ON l.member_id = m.member_id;

-- Summary View
CREATE OR REPLACE VIEW vw_member_totals AS
SELECT m.member_id, m.first_name, COUNT(l.loan_id) as total_loans, SUM(l.loan_amount) as total_borrowed
FROM MEMBERS m LEFT JOIN LOANS l ON m.member_id = l.member_id
GROUP BY m.member_id, m.first_name;

-- Protected View
CREATE OR REPLACE VIEW vw_active_loans AS
SELECT loan_id, member_id, loan_amount 
FROM LOANS 
WHERE loan_status = 'Current'
WITH READ ONLY;
