# PL/SQL Design and Testing Documentation

*Name:* Akandwanaho Joshua  
*Student ID:* 20251SEN321  
*Group:* Group I  
*Project:* IkiminaTrack

---

## Design Questions

### 1. Which business problem does each procedure/function solve, and why should that logic live in the database?
- *record_contribution*: Automates savings logging. Logic lives in the DB to prevent manual calculation errors and ensure consistency across all applications.
- *calculate_total_savings*: Calculates a member's total savings on demand. Used in loan eligibility checks and dashboards.
- *get_member_loan_summary*: Returns total loans and total savings for a member via OUT parameters.
- *apply_savings_bonus*: Applies a bonus percentage to a savings amount using an IN OUT parameter.
- *approve_loan*: Updates a loan's status. Logic in the DB ensures that business rules are enforced even if called from different front-ends.
- *bulk_process_loans*: Uses an explicit cursor and BULK COLLECT to process many active loans at once.
- *trg_prevent_default_loan*: A trigger that blocks new loans for members with defaulted loans. This must live in the database because it is a hard security rule.
- *pkg_financials*: Groups loan repayment and balance calculation logic.

### 2. How will your code keep working if the data type or size of a column changes later?
We use %TYPE and %ROWTYPE where possible (e.g., c_loans%ROWTYPE) and avoid hardcoding column sizes. Parameter types are generic (NUMBER, VARCHAR2), and the code does not depend on specific column lengths.

### 3. Which values in your code might change in the future, and how do you avoid hardcoding them?
- The bonus rate (currently default 0.05) is a parameter with a DEFAULT.
- The loan status values (Fully Paid, Current, Charged Off) are validated via the is_valid_loan_status function rather than being repeated throughout the code.
- These values can be changed in one place (the function) without updating every subprogram.

### 4. Which Oracle errors can each subprogram raise, and how do you turn them into messages a user can understand?
- *Predefined exceptions:* NO_DATA_FOUND (handled in get_member_name, returning 'Unknown Member'), TOO_MANY_ROWS.
- *User-defined errors:* RAISE_APPLICATION_ERROR with custom codes:
  - -20001: Member has defaulted loans (trigger).
  - -20010: Amount must be positive (apply_savings_bonus).
  - -20011: Loan ID not found (approve_loan).
- Every subprogram includes WHEN OTHERS THEN to catch unexpected errors, log them via DBMS_OUTPUT, and rollback if needed.

### 5. Where should each COMMIT happen: inside the procedure or in the program that calls it? Why?
- *Inside the procedure* for self-contained transactions such as record_contribution and approve_loan, because these represent a single logical unit of work.
- For multi-step operations, the *caller* should control the transaction using SAVEPOINT, COMMIT, or ROLLBACK. Our transaction_with_savepoint procedure demonstrates this: it rolls back to a savepoint if the second insert fails, but commits the first.

### 6. What does each window-function result tell you about your business, and what decision could someone make from it?
- *Rank members by total savings*: Identifies the top savers. Management can use this to offer incentives or reward loyal members.
- *Running total of savings per member*: Shows savings growth over time. Useful for detecting irregular contribution patterns.
- *LAG comparison of loan amounts*: Compares a loan to the previous one. Helps identify unusually large or suspicious increases.
- *Rank loans by amount per status*: Shows which current loans are the largest. This helps prioritise collection efforts for high-risk loans.

### 7. How will you prove that every object you created compiled without errors?
We run:
```sql
SELECT object_name, object_type, status
FROM user_objects
WHERE object_type IN ('PROCEDURE','FUNCTION','PACKAGE','PACKAGE BODY','TRIGGER')
ORDER BY object_type, object_name;
