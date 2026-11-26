# Oracle Cinema Ticketing System
## Person 1 – DBA & Security Lead

### 1. Overview
Responsible for database administration, security setup, user management, role creation, and privilege verification.

### 2. Database Connection Details

| Setting | Value |
|---|---|
| Host | localhost |
| Port | 1521 |
| Service Name | FREEPDBA |
| Database | Oracle Database Free |
| Tool | Oracle SQL Developer |

### 3. Accounts Created

| Account | Purpose |
|---|---|
| SYS | Database Administrator (SYSDBA) |
| MANAGER_USER | Manager account |
| USER1 | Main project user |
| USER2 | Secondary project user |

### 4. Manager Credentials

- Username: `MANAGER_USER`
- Password: `Manager_123`
- Connection Role: `Default`

### 5. SQL Scripts

| File | Purpose | Connection |
|---|---|---|
| `01_dba_setup.sql` | Creates MANAGER_USER and MANAGER_ROLE and grants privileges | SYS (SYSDBA) |
| `02_manager_users.sql` | Creates USER1 and USER2 and grants USER1 privileges | MANAGER_USER |
| `16_manager_alter_user.sql` | Alters USER2 account and displays current session information | MANAGER_USER |
| `19_dictionary_checks.sql` | Verifies users, roles, and privileges using Data Dictionary views | SYS / USER1 / USER2 |
| `99_cleanup.sql` | Removes project users and role for a complete reset | SYS (SYSDBA) |

### 6. Verification
The following accounts were successfully created and their account status was verified as OPEN:

- MANAGER_USER
- USER1
- USER2

Further privilege verification is performed using `19_dictionary_checks.sql`.

### 7. Important Notes
- All project work must be performed inside the correct PDB.
- USER2 requires CREATE SESSION before it can log in.
- The cleanup script is destructive and should only be executed when a complete reset is intended.
- Passwords should be shared only with authorized project team members. Do not publish credentials in a public repository.