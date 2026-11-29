# CampusStaff

CampusStaff is a university HR portal with separate workspaces for administrators, academic employees, and HR staff. The application connects ASP.NET Web Forms to a SQL Server database for attendance, leave, employee records, performance, deductions, and payroll history. It is the final milestone of the German University in Cairo’s Winter 2025 CSEN 501 Databases I project.

## Run locally

Use 64-bit Windows with Visual Studio 2022 or newer, the **ASP.NET and web development** workload, IIS Express, and the **.NET Framework 4.8 Developer Pack**. Install SQL Server Express LocalDB or use a development SQL Server instance with Windows authentication. The examples below use LocalDB and the ODBC version of `sqlcmd`. You can also run the SQL files from SQL Server Management Studio.

From the repository root, initialize a fresh development database and load the optional synthetic records.

```powershell
sqlcmd -S '(localdb)\MSSQLLocalDB' -E -b -i database/setup.sql
sqlcmd -S '(localdb)\MSSQLLocalDB' -E -b -i database/demo.sql
```

Run the second command only after setup succeeds. The first script creates `University_HR_ManagementSystem_Team_57`. Use it once per instance. If you use a different server, connect `sqlcmd` to that instance and change the server in the `DBCS` connection string. [Web.config](src/CampusStaff/Web.config) · [Database setup and checks](docs/database.md)

Open [CampusStaff.sln](CampusStaff.sln) in Visual Studio, restore NuGet packages, and run the **IIS Express** profile. The root URL opens the role picker at `Home.aspx`. Use a local instance with synthetic data because authentication and authorization are classroom implementations.

![CampusStaff landing page with HR, administrator, and academic sign-in options](docs/screenshots/portal.png)

## Try the demo

Use the employee IDs printed by the seed script. The sample IDs below are assigned on a new database.

| Portal | Demo sign-in | First check |
| --- | --- | --- |
| Academic | `1` / `campus-academic-demo` | Open **My Records and Annual Leave**, enter `W25`, and select **View Performance**. Avery Demo has a rating of `4`. |
| HR | `2` / `campus-hr-demo` | Open **Accidental & Annual Requests** to see Avery Demo’s pending accidental leave. |
| Administrator | `admin` / `admin123` | Open **Employees Per Department** and select **Load Department Counts**. The seed provides one employee in Computer Science and one in HR. |

## What each portal covers

| Portal | Workflows |
| --- | --- |
| Administrator | Employee profiles and department counts, rejected medical leave, winter performance, attendance initialization and updates, official holidays, replacements, and attendance cleanup. Employment status updates run from the dashboard on demand. |
| Academic | Personal attendance, performance, payroll history, attendance deductions and leave status. Forms submit annual, accidental, medical, unpaid and compensation leave. The dashboard also exposes evaluation and upper-board decision forms. |
| HR | Annual/accidental, unpaid and compensation leave queues, plus forms for missing-day, missing-hour and unpaid-leave deductions. The monthly payroll screen is a placeholder. The SQL script defines `Add_Payroll` and the academic portal reads existing payroll rows. |

See the [reference guide](docs/reference-guide.md) for the course-to-code mapping and remaining workflow gaps.

## Repository layout

```text
CampusStaff.sln    Visual Studio solution
src/CampusStaff/   Web Forms pages, C# handlers, and web configuration
database/          SQL Server schema, routines, and synthetic demo data
scripts/           Windows build and Web Forms precompilation
docs/              Database guide, requirement mapping, and screenshot
```

`Home.aspx` routes to one of the three role directories. A Web Forms event handler uses ADO.NET to query SQL Server or call a stored procedure. SQL views and table-valued functions feed report grids. [Entry point](src/CampusStaff/Home.aspx.cs) · [Database script](database/setup.sql)

## Build and contribute

Run these commands from the repository root. The first restores NuGet packages and builds Debug. The second builds Release and compiles the Web Forms markup.

```powershell
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File ./scripts/build.ps1
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File ./scripts/build.ps1 -Configuration Release -Precompile
```

VS Code exposes **Build CampusStaff** through **Tasks: Run Build Task**. GitHub Actions runs the Release build and markup precompilation on Windows. Use the [database guide](docs/database.md#smoke-checks) for SQL and browser checks.

Work branches use `<type>/<short-kebab-case-topic>` and regular commits use `<type>(<scope>): <imperative summary>`. Merge via a pull request with a subject such as `Merge fix/attendance into main (#12)` and summarize the changes in the body. The first commit is `Initial commit`. [Repository instructions](AGENTS.md)

## References and license

The [reference guide](docs/reference-guide.md) covers the three course milestones and the archive review. The [PDF cache manifest](docs/reference-cache/README.md) records source fingerprints and refresh steps. This repository includes the [MIT license](LICENSE).

## Credits

- [alytamer](https://github.com/alytamer)
- [Yehianwer](https://github.com/Yehianwer)
- [youssefrafik1612](https://github.com/youssefrafik1612)
- [KhaledAbdel8](https://github.com/KhaledAbdel8)
- [omarfouad64 (Fo2sh)](https://github.com/omarfouad64)
