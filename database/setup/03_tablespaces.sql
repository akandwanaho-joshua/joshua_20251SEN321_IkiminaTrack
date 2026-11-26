-- Name: Akandwanaho Joshua
-- Student ID: 20251SEN321
-- Group: Group I
-- Project: Ikimina

CREATE TABLESPACE ikimina_data 
DATAFILE 'C:\APP\ORADATA\ORCL\g1_20251sen321_joshua_ikimina_db\ikimina_data01.dbf' SIZE 100M 
AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

CREATE TABLESPACE ikimina_idx 
DATAFILE 'C:\APP\ORADATA\ORCL\g1_20251sen321_joshua_ikimina_db\ikimina_idx01.dbf' SIZE 50M 
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

CREATE TEMPORARY TABLESPACE ikimina_temp 
TEMPFILE 'C:\APP\ORADATA\ORCL\g1_20251sen321_joshua_ikimina_db\ikimina_temp01.dbf' SIZE 50M 
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

ALTER USER joshua_admin DEFAULT TABLESPACE ikimina_data;
ALTER USER joshua_admin TEMPORARY TABLESPACE ikimina_temp;
ALTER USER joshua_admin QUOTA UNLIMITED ON ikimina_data;
ALTER USER joshua_admin QUOTA UNLIMITED ON ikimina_idx;
