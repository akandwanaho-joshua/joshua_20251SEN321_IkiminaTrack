-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

ALTER SESSION SET CONTAINER = g1_20251sen321_joshua_ikimina_db;

-- 1. Create a dummy member
INSERT INTO MEMBERS (member_id, group_id, first_name, last_name, annual_income) 
VALUES (88, 1, 'Cascade', 'Test', 1000);

-- 2. Create a contribution for that member
INSERT INTO CONTRIBUTIONS (contribution_id, member_id, amount_saved)
VALUES (88, 88, 500);

-- 3. Check the count before deletion (Should be 1)
SELECT COUNT(*) AS contribs_before FROM CONTRIBUTIONS WHERE member_id = 88;

-- 4. Delete the parent Member 
-- (This should CASCADE and delete the contribution because of our rule!)
DELETE FROM MEMBERS WHERE member_id = 88;

-- 5. Check the count after deletion (Should be 0!)
SELECT COUNT(*) AS contribs_after FROM CONTRIBUTIONS WHERE member_id = 88;
