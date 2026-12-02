SELECT grantee, privilege, admin_option
FROM dba_sys_privs
WHERE grantee IN ('MANAGER_ROLE', 'USER1', 'USER2')
ORDER BY grantee, privilege;

SELECT grantee, granted_role, default_role
FROM dba_role_privs
WHERE grantee IN ('MANAGER_USER', 'USER1', 'USER2');

SELECT grantee, owner, table_name, privilege, grantable, grantor
FROM dba_tab_privs
WHERE grantee IN ('MANAGER_ROLE', 'MANAGER_USER', 'USER2')
ORDER BY grantee, table_name, privilege;

SELECT username, account_status
FROM dba_users
WHERE username IN ('MANAGER_USER', 'USER1', 'USER2');