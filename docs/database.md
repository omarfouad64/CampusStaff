# Database setup and verification

CampusStaff uses SQL Server through `System.Data.SqlClient` and the `DBCS` connection string. The default `(localdb)\MSSQLLocalDB` instance runs under the current Windows user. Use the same user for database setup and IIS Express. SQL Server 2022 Express or LocalDB is a suitable development target. Use a case-insensitive database collation because the submitted SQL varies the casing of object names and status values. [LocalDB documentation](https://learn.microsoft.com/en-us/sql/database-engine/configure-windows/sql-server-express-localdb) · [Web.config](../src/CampusStaff/Web.config)

## Initialize a development database

1. Connect to the desired instance with Windows authentication. The default instance can be started with `SqlLocalDB start MSSQLLocalDB` if it is stopped.
2. Run `database/setup.sql` from a fresh instance or an instance without `University_HR_ManagementSystem_Team_57`. Use `sqlcmd -b` so a failed batch stops the script. In SSMS, execute the file from a query window connected to `master` after confirming the target name is available.
3. Optionally execute `database/demo.sql` against the same instance. The seed requires empty Department and Employee tables. It loads fictional accounts and related records in a transaction and prints the two sign-in IDs.
4. Keep the catalog name in `Web.config` synchronized with the provisioned database. If you use a named instance such as `.\SQLEXPRESS`, edit the server value locally.

The setup script installs both the schema and the stored database objects. It contains course cleanup procedures that can delete data or drop objects. For a clean rerun, use a separate disposable instance or explicitly remove a verified disposable database before restarting setup. [Setup script](../database/setup.sql) · [Demo seed](../database/demo.sql)

### Set up from the command line

If you have the ODBC version of `sqlcmd`, run these commands from the repository root. Run the optional demo command after setup succeeds. [Microsoft sqlcmd documentation](https://learn.microsoft.com/en-us/sql/tools/sqlcmd/sqlcmd-utility)

```powershell
sqlcmd -S '(localdb)\MSSQLLocalDB' -E -b -d master -i database/setup.sql
sqlcmd -S '(localdb)\MSSQLLocalDB' -E -b -i database/demo.sql
```

## How the data fits together

| Area | Tables and contracts |
| --- | --- |
| Staff and roles | `Department` owns employee assignments. `Employee_Role` and `Role_existsIn_Department` model employee-to-role and department-to-role relationships. `Employee.salary` is computed by `HRSalary_calculation`. |
| Leave | `Leave` stores the date range, computed day count, and final status. Each leave-type table uses the request ID as both its primary key and a foreign key to `Leave`. `Employee_Approve_Leave` records individual decisions. `Employee_Replace_Employee` records dated replacements. |
| Attendance and holidays | `Attendance` stores daily status, times, and a computed duration in minutes. `Holiday` stores named date ranges. Several routines use the database server's current date. |
| Payroll and performance | `Deduction` can link to an attendance record or an unpaid leave. `Payroll` stores payment periods and totals. `Performance` uses a three-character semester code and a rating from 1 to 5. |
| Document metadata | `Document` stores a filename and metadata for the related leave. The forms accept the filename as text. |

## Smoke checks

Run these read-only statements in a query window connected to the seeded database.

```sql
SELECT * FROM dbo.NoEmployeeDept;
SELECT * FROM dbo.MyPerformance(1, 'W25');
SELECT * FROM dbo.Last_month_payroll(1);
SELECT request_ID, final_approval_status FROM dbo.Leave;
```

Expect two department counts of one, one `W25` performance row with rating `4`, one prior-month payroll row, and one initially pending leave. Substitute the academic ID printed by the seed if it differs from `1`.

In IIS Express, open the three sign-in pages from the portal and follow the [demo walkthrough](../README.md#try-the-demo). On a disposable copy, initialize today’s attendance twice through the administrator dashboard. The number of today’s records should remain one per seeded employee. Update the academic employee’s check-in to `09:00` and checkout to `17:00`. The attendance record should show `Attended` and `480` minutes. Leave either time blank to set the status to `Absent`.

Add a holiday using a unique name and ordered dates, then repeat the same name and dates to confirm the page reports an overlap. Use **Process** on Avery Demo’s accidental leave in the HR queue. The row leaves the pending queue and its final status becomes `Approved`.

The Windows build checks code-behind and Web Forms markup. SQL setup, DB reads and postbacks need a live instance.
