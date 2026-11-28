-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: IkiminaTrack

ALTER SESSION SET CONTAINER = g1_20251sen321_joshua_ikimina_db;

-- Parent Tables
CREATE TABLE GROUPS (
    group_id NUMBER(10) CONSTRAINT pk_groups PRIMARY KEY,
    group_name VARCHAR2(100) CONSTRAINT uq_groups_name UNIQUE NOT NULL,
    location VARCHAR2(100)
) TABLESPACE ikimina_data;

CREATE TABLE MEMBERS (
    member_id NUMBER(10) CONSTRAINT pk_members PRIMARY KEY,
    group_id NUMBER(10) NOT NULL,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    annual_income NUMBER(12,2) CONSTRAINT ck_member_income CHECK (annual_income > 0)
) TABLESPACE ikimina_data;

-- Child Tables
CREATE TABLE LOANS (
    loan_id NUMBER(10) CONSTRAINT pk_loans PRIMARY KEY,
    member_id NUMBER(10) NOT NULL,
    loan_amount NUMBER(12,2) CONSTRAINT ck_loan_amount CHECK (loan_amount > 0) NOT NULL,
    interest_rate NUMBER(5,2) CONSTRAINT ck_loan_rate CHECK (interest_rate > 0) NOT NULL,
    loan_status VARCHAR2(20) CONSTRAINT ck_loan_status CHECK (loan_status IN ('Fully Paid', 'Current', 'Charged Off')) NOT NULL
) TABLESPACE ikimina_data;

CREATE TABLE CONTRIBUTIONS (
    contribution_id NUMBER(10) CONSTRAINT pk_contributions PRIMARY KEY,
    member_id NUMBER(10) NOT NULL,
    amount_saved NUMBER(12,2) CONSTRAINT ck_contrib_amount CHECK (amount_saved > 0) NOT NULL,
    contribution_date DATE DEFAULT SYSDATE NOT NULL
) TABLESPACE ikimina_data;

CREATE TABLE REPAYMENTS (
    repayment_id NUMBER(10) CONSTRAINT pk_repayments PRIMARY KEY,
    loan_id NUMBER(10) NOT NULL,
    amount_paid NUMBER(12,2) CONSTRAINT ck_repay_amount CHECK (amount_paid > 0) NOT NULL,
    payment_date DATE DEFAULT SYSDATE NOT NULL
) TABLESPACE ikimina_data;

-- Staging Table for Raw Data
CREATE TABLE STAGING_LOANS (
    id VARCHAR2(50),
    member_id VARCHAR2(50),
    loan_amnt VARCHAR2(50),
    int_rate VARCHAR2(50),
    annual_inc VARCHAR2(50),
    issue_d VARCHAR2(50),
    loan_status VARCHAR2(50)
) TABLESPACE ikimina_data;
