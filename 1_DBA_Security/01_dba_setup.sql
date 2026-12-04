SHOW CON_NAME;

CREATE USER manager_user IDENTIFIED BY Manager_123
  DEFAULT TABLESPACE users
  TEMPORARY TABLESPACE temp;
  
CREATE ROLE manager_role;
GRANT CREATE SESSION TO manager_role;
GRANT CREATE USER TO manager_role;
GRANT ALTER USER TO manager_role;
GRANT GRANT ANY PRIVILEGE TO manager_role;
GRANT SELECT ON sys.v_$session TO manager_role;
GRANT manager_role TO manager_user;


