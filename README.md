# CampusStaff

CampusStaff is a university HR portal with separate workspaces for administrators, academic employees, and HR staff. The application connects ASP.NET Web Forms to a SQL Server database for attendance, leave, employee records, performance, deductions, and payroll history. It is the final milestone of the German University in Cairo’s Winter 2025 CSEN501 Data Base I course.

## Run locally

### 1. Install the prerequisites

On 64-bit Windows, open **Visual Studio Installer** and select **Modify** for Visual Studio 2022 or newer. Select the **ASP.NET and web development** workload. In **Individual components**, verify that **IIS Express** and the **.NET Framework 4.8 targeting pack** are selected. [Visual Studio installation guide](https://learn.microsoft.com/en-us/visualstudio/debugger/how-to-enable-debugging-for-aspnet-applications)

For the database, install **SQL Server Express LocalDB**, which is available through Visual Studio Installer, and **SQL Server Management Studio (SSMS)** to run the setup scripts. If you already have a development SQL Server instance with Windows authentication, you can use it in place of LocalDB. [Install LocalDB](https://learn.microsoft.com/en-us/sql/database-engine/configure-windows/sql-server-express-localdb) · [Install SSMS](https://learn.microsoft.com/en-us/ssms/install/install)

### 2. Restore packages and build

Open [CampusStaff.sln](CampusStaff.sln) in Visual Studio. In **Solution Explorer**, right-click the solution and select **Restore NuGet Packages**. Then choose **Build → Build Solution**. Resolve any errors before starting IIS Express. [Restore troubleshooting](#if-visual-studio-reports-a-restore-error)

### 3. Create the database

1. In SSMS, connect to `(localdb)\MSSQLLocalDB` using **Windows Authentication**. Use your own server name here if you are using another SQL Server instance.
2. With `master` selected, open and execute [database/setup.sql](database/setup.sql). It creates `University_HR_ManagementSystem_Team_57`. Run setup once per instance.
3. After setup succeeds, execute [database/demo.sql](database/demo.sql) on the same instance if you want the sample sign-ins. It prints the academic and HR employee IDs.

The app uses LocalDB by default. If you used another server, update the `Server` value in the `DBCS` connection string. [Web.config](src/CampusStaff/Web.config) · [Command-line setup and database checks](docs/database.md)

### 4. Start the portal

In Visual Studio, select **IIS Express** as the run profile and press **F5**. The browser opens the role picker. Use the [sample sign-ins](#try-the-demo) if you loaded the demo. Run the app locally with synthetic data because it uses classroom authentication and authorization.

![CampusStaff landing page with HR, administrator, and academic sign-in options](docs/screenshots/portal.png)

### If Visual Studio reports a restore error

Open **View → Output** and check the detailed message under **Package Manager** or **Build**. You can also run a restore by itself from **Developer PowerShell for Visual Studio**, with the terminal in the repository root.

```powershell
msbuild CampusStaff.sln -t:Restore -p:RestorePackagesConfig=true
```

- If the error mentions the NuGet service index or a connection failure, check that `https://api.nuget.org/v3/index.json` is enabled under **Tools → NuGet Package Manager → Package Manager Settings → Package Sources** and reachable on your network. [NuGet restore troubleshooting](https://learn.microsoft.com/en-us/nuget/quickstart/restore)
- If restore succeeds and the build reports `MSB3644`, install the **.NET Framework 4.8 targeting pack** and reopen the solution. [Microsoft guidance for MSB3644](https://learn.microsoft.com/en-us/visualstudio/msbuild/errors/msb3644)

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
