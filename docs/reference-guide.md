# Reading the CampusStaff references

The German University in Cairo’s Winter 2025 CSEN501 Data Base I project developed a university HR system in three milestones. Milestone 1 modeled the domain, Milestone 2 specified SQL objects and business rules, and Milestone 3 connected them to a web interface. The runnable repository follows the actual Milestone 3 submission. Some implemented queries and screens differ from the assignment. [Local sources and fingerprints](reference-cache/README.md)

## From a course requirement to code

| Question | Course reference | Implementation and verification |
| --- | --- | --- |
| How are departments, staff, roles and replacements related? | MS1 project description, university hierarchy and entity descriptions. MS2 updated description `2.1 and the supplied relational schema. | `createAllTables` defines keys, checks and computed values. Compare it with the [database guide](database.md#how-the-data-fits-together) and the submitted [SQL](../database/setup.sql). |
| Where does sign-in go? | MS3, Admin part 1, Academic part 1 and HR. | [Home.aspx](../src/CampusStaff/Home.aspx) links to three logins. Academic uses `EmployeeLoginValidation` and excludes department `HR`. HR checks `HR` directly. The admin credential is a local classroom constant. Validate each path with the [demo](../README.md#try-the-demo). |
| How does the administrator review employees and attendance? | MS2 ``2.2–2.3 and MS3 Admin parts 1–2. | The [admin dashboard](../src/CampusStaff/Admin2/Home.aspx) links to grids for `allEmployeeProfiles`, `NoEmployeeDept`, `allRejectedMedicals`, `allPerformance`, and yesterday’s attendance. Attendance, holiday, employee replacement and cleanup pages call SQL routines. Initiate attendance before updating the current day’s times. |
| How does an employee see personal records? | MS2 `2.5 and MS3 Academic part 1. | The [records page](../src/CampusStaff/Academic/Academicp1.aspx.cs) calls `MyPerformance`, `MyAttendance`, `Last_month_payroll`, `Deductions_Attendance` and `status_leaves`. A seeded `W25` rating and previous-month payroll row exercise two of these tables. |
| What happens when a leave request is submitted? | MS2 `2.5 and Q&A Q1–Q3, Q5–Q6. MS3 Academic parts 1–2. | The [academic dashboard](../src/CampusStaff/Academic/AcHome.aspx) links to the request forms. The `Submit_*` procedures insert the parent request, leave subtype and applicable approval assignments. On a disposable database trace the parent ID through `Employee_Approve_Leave` and the subtype row. |
| Who reviews requests and records evaluations? | MS2 ``2.4–2.5 and Q&A Q2–Q4. MS3 Academic part 2 and HR. | [HR dashboard](../src/CampusStaff/HR/HRhome.aspx) links to three queues. Assignment rows are filtered by the logged-in HR employee. Academic upper-board forms call `Upperboard_approve_annual` and `Upperboard_approve_unpaids`. The academic evaluation form calls `Dean_andHR_Evaluation`. Check both individual and final request status. |
| Where are payroll and deductions handled? | MS2 `2.4 and MS3 HR. | The [setup script](../database/setup.sql) defines `Deduction_*` and `Add_Payroll`. The HR deduction pages write directly to deduction and payroll tables. The [monthly payroll page](../src/CampusStaff/HR/GenerateMonthlyPayroll.aspx.cs) validates input and explains that generation is unavailable in the UI. |
| How do Web Forms pages reach SQL Server? | MS3 ASP.NET guide, connection string and Server Explorer sections. | [Web.config](../src/CampusStaff/Web.config) defines `DBCS`. Code-behind opens an ADO.NET connection under that configuration. [Local setup and smoke checks](database.md) |

## Contracts that affect changes

- A semester is `char(3)`, such as `W25`. The administrator’s winter report filters for `W%`. An academic employee’s performance query uses the exact semester input.
- Attendance uses the database server’s date. The current-day initializer skips an employee with an existing row for today. Updating attendance marks it attended only when both times are present. The academic attendance query includes attended rows in the current calendar month. It filters out absent workdays as well as unattended days off.
- The assignment distinguishes approval routing at submission from decisions made by approvers. Q&A clarifies that a rejection should propagate to final status. Review the selected procedure for the specific leave subtype before assuming that all three queues implement the same rules.
- Medical and unpaid leave forms capture a typed filename and related metadata. The MS2 Q&A limits the medical workflow to submission. The admin area lists rejected medical requests already in the database.
- The course expects navigable subareas and feedback on failures. The role picker, dashboards and task pages provide the main paths. Some submitted pages still rely on browser back navigation. Some routines report outcomes through SQL `PRINT`, so confirm the persisted record when testing those actions.
- The classroom prototype models employment roles and login sessions but has incomplete page- and record-level authorization, especially for upper-board actions. Use fictional data and a local-only development instance. The demo seed exercises a small subset of the organizational hierarchy.

## Reference archive review

The supplied `ref/` archive is kept intact locally. The published source contains the project-owned Web Forms files and the working SQL. Files marked unnecessary below are unnecessary for building or running CampusStaff. Their earlier milestone or administrative uses are documented here.

| Local material | Disposition and reason |
| --- | --- |
| `MS3/Submission/Milestone3/` solution and project sources | Source of the runnable project. The submitted SQL is maintained in `database/setup.sql` outside the web root. The duplicate `Admin2/WEB.ASPX` is a second version of the admin login with no dashboard route. |
| `.vs/`, `bin/`, `obj/`, `packages/` and `*.csproj.user` under the submission | Unneeded in Git. These are IDE state, compiled output, restored dependencies, or user-specific launch settings. The runnable repo keeps `packages.config` and restores the package during build. The submitted debug transform contained only template examples. The working Release transform removes the Debug compilation flag. |
| MS3 description and ASP.NET guide | Local references for the final navigation, user requirements, course submission and connection-string setup. |
| MS3 starter `Final (1).sql` | Historical comparison material. It creates `University_HR_ManagementSystem`. The actual submission and `DBCS` use the team-specific database name. |
| MS3 public insertions and evaluation insertions | Separate course fixture sets targeting the unsuffixed database. The local demo uses its own synthetic seed. |
| MS2 updated description, supplied schema and Q&A | Local references for SQL names, input and output types, data relationships and edge-case rules. |
| MS2 `Submission/Team_57.sql` | Previous database submission with inserts and a different object inventory. Retain for milestone comparison. Provision the current repository from the MS3-derived SQL. |
| MS1 project description, final EERD and final relational schema | Design history. The final relational schema records earlier choices such as a separate emergency contact relation. The deployed SQL stores emergency contact fields on `Employee`. |
| MS1 draft `DB EERD.pdf`, `BetterRS.graphml`, `Schema.docx` and WhatsApp image | Local design or working material. Superseded for setup by the final submission and SQL. |
| Team data sheet, team assignment and roster PDFs | Local administrative records containing student data. Keep original files and conversions out of Git. |
| AI policy and prompting guidelines | Course process and prompting material. The policy covers team agreement, validation and interaction logs for course submissions. It has no runtime role. |
