-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

-- Test SAVEPOINT: First insert succeeds, second fails, first is kept
EXEC transaction_with_savepoint(68376899, 5000, -100);

-- Verify the first insert was kept
SELECT contribution_id, member_id, amount_saved
FROM CONTRIBUTIONS
WHERE member_id = 68376899
ORDER BY contribution_id DESC
FETCH FIRST 3 ROWS ONLY;
