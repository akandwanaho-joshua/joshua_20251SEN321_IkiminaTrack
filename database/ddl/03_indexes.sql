-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

CREATE INDEX idx_loan_member_id ON LOANS(member_id) TABLESPACE ikimina_idx;
CREATE INDEX idx_contrib_member_id ON CONTRIBUTIONS(member_id) TABLESPACE ikimina_idx;
CREATE INDEX idx_repay_loan_id ON REPAYMENTS(loan_id) TABLESPACE ikimina_idx;

-- Composite Index
CREATE INDEX idx_loan_status_member ON LOANS(loan_status, member_id) TABLESPACE ikimina_idx;
