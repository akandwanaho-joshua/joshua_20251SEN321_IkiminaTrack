- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

ALTER SESSION SET CONTAINER = g1_20251sen321_joshua_ikimina_db;

ALTER TABLE MEMBERS ADD CONSTRAINT fk_member_group 
FOREIGN KEY (group_id) REFERENCES GROUPS(group_id) ON DELETE CASCADE;

-- Notice: No "ON DELETE NO ACTION" here, Oracle uses this as the default automatically!
ALTER TABLE LOANS ADD CONSTRAINT fk_loan_member 
FOREIGN KEY (member_id) REFERENCES MEMBERS(member_id);

ALTER TABLE CONTRIBUTIONS ADD CONSTRAINT fk_contrib_member 
FOREIGN KEY (member_id) REFERENCES MEMBERS(member_id) ON DELETE CASCADE;

ALTER TABLE REPAYMENTS ADD CONSTRAINT fk_repay_loan 
FOREIGN KEY (loan_id) REFERENCES LOANS(loan_id) ON DELETE CASCADE;
