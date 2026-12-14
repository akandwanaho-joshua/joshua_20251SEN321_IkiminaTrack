-- 1. Rank members by total savings
SELECT member_id, SUM(amount_saved) AS total_savings,
       RANK() OVER (ORDER BY SUM(amount_saved) DESC) AS savings_rank
FROM CONTRIBUTIONS
GROUP BY member_id;

-- 2. Running total of savings per member over time
SELECT member_id, contribution_date, amount_saved,
       SUM(amount_saved) OVER (PARTITION BY member_id ORDER BY contribution_date) AS running_total
FROM CONTRIBUTIONS;

-- 3. Compare each loan with the previous loan amount
SELECT loan_id, loan_amount,
       LAG(loan_amount) OVER (ORDER BY loan_id) AS prev_loan_amount,
       loan_amount - LAG(loan_amount) OVER (ORDER BY loan_id) AS difference
FROM LOANS;

-- 4. Rank loans by amount per status
SELECT loan_id, loan_status, loan_amount,
       RANK() OVER (PARTITION BY loan_status ORDER BY loan_amount DESC) AS rank_in_status
FROM LOANS;
