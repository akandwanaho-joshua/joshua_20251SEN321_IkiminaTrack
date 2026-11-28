# Data Dictionary - Phase IV

## 1. MEMBERS Table
*Purpose:* Stores information about the individuals in the Ikimina group.
*Normalization:* In 3NF. Group details are moved to the GROUPS table. 
| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| member_id | NUMBER(10) | No | PK | Unique ID for the borrower |
| group_id | NUMBER(10) | No | FK → GROUPS | Links member to their Ikimina group |
| first_name | VARCHAR2(50) | No | NOT NULL | Borrower's first name |
| last_name | VARCHAR2(50) | No | NOT NULL | Borrower's last name |
| annual_income | NUMBER(12,2) | Yes | CHECK > 0 | Member's declared yearly income |

## 2. GROUPS Table
*Purpose:* Stores the details of the Ikimina savings group(s).
| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| group_id | NUMBER(10) | No | PK | Unique ID for the group |
| group_name | VARCHAR2(100) | No | NOT NULL, UQ | Name of the savings group |
| location | VARCHAR2(100) | Yes | | District or sector where the group operates |

## 3. LOANS Table
*Purpose:* Tracks the loans given to members.
| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| loan_id | NUMBER(10) | No | PK | Unique ID for the loan |
| member_id | NUMBER(10) | No | FK → MEMBERS | Links loan to the member who took it |
| loan_amount | NUMBER(12,2) | No | CHECK > 0 | Principal amount borrowed |
| interest_rate | NUMBER(5,2) | No | CHECK > 0 | The rate applied to this loan |
| loan_status | VARCHAR2(20) | No | CHECK IN ('Fully Paid', 'Current', 'Charged Off') | Current status of the loan |

## 4. CONTRIBUTIONS Table
*Purpose:* Tracks the monthly savings deposits made by members.
| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| contribution_id | NUMBER(10) | No | PK | Unique ID for the savings transaction |
| member_id | NUMBER(10) | No | FK → MEMBERS | Links the savings to a specific member |
| amount_saved | NUMBER(12,2) | No | CHECK > 0 | The amount of money deposited |
| contribution_date | DATE | No | DEFAULT SYSDATE | The date the deposit was made |

## 5. REPAYMENTS Table
*Purpose:* Tracks the individual payments made by members towards their loans.
| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| repayment_id | NUMBER(10) | No | PK | Unique ID for the repayment |
| loan_id | NUMBER(10) | No | FK → LOANS | Links the payment to a specific loan |
| amount_paid | NUMBER(12,2) | No | CHECK > 0 | The amount paid back |
| payment_date | DATE | No | DEFAULT SYSDATE | The date the payment was made |

## Foreign Key Decision Table
| Foreign key name | Child table | Parent table | Rule chosen | Why this rule |
|---|---|---|---|---|
| fk_member_group | MEMBERS | GROUPS | ON DELETE CASCADE | If a group is deleted from the system, its members should be removed as well. |
| fk_loan_member | LOANS | MEMBERS | NO ACTION | You cannot delete a member if they have active or past loans tied to them. |
| fk_contrib_member | CONTRIBUTIONS | MEMBERS | ON DELETE CASCADE | If a member is deleted, their savings history goes with them. |
| fk_repay_loan | REPAYMENTS | LOANS | ON DELETE CASCADE | If a loan record is deleted, its repayment records are useless and should be removed. |

### Explanation of Key Updates (ON UPDATE CASCADE)
Oracle does not support ON UPDATE CASCADE. If a primary key value needs to be updated, the database will reject it by default if there are child records. To handle this in Oracle, you must manually update the child records first, or use a DISABLE constraint during a bulk update, update the parent and children, and then re-enable the constraint.
