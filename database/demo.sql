-- Synthetic data for a fresh local CampusStaff database.
USE University_HR_ManagementSystem_Team_57;
GO

SET XACT_ABORT ON;
SET NOCOUNT ON;
BEGIN TRANSACTION;

IF EXISTS (SELECT 1 FROM dbo.Department) OR EXISTS (SELECT 1 FROM dbo.Employee)
    THROW 50010, 'Load the demo into a fresh CampusStaff database.', 1;

DECLARE @today date = CONVERT(date, GETDATE());
DECLARE @yesterday date = DATEADD(day, -1, @today);
DECLARE @leaveDate date = DATEADD(day, -2, @today);

INSERT INTO dbo.Department (name, building_location)
VALUES ('Computer Science', 'Demo Building'), ('HR', 'Demo Building');

INSERT INTO dbo.Role
    (role_name, title, description, rank, base_salary, percentage_YOE,
     percentage_overtime, annual_balance, accidental_balance)
VALUES
    ('Demo_Academic', 'Academic employee', 'Synthetic role', 5, 8000, 2, 5, 20, 5),
    ('Demo_HR', 'HR employee', 'Synthetic role', 5, 8000, 2, 5, 20, 5);

INSERT INTO dbo.Employee
    (first_name, last_name, email, password, official_day_off,
     years_of_experience, employment_status, type_of_contract,
     annual_balance, accidental_balance, hire_date, dept_name)
VALUES
    ('Avery', 'Demo', 'avery@example.invalid', 'campus-academic-demo', 'Friday',
     2, 'active', 'full_time', 20, 5, DATEADD(year, -2, @today), 'Computer Science');
DECLARE @academicID int = CONVERT(int, SCOPE_IDENTITY());

INSERT INTO dbo.Employee
    (first_name, last_name, email, password, official_day_off,
     years_of_experience, employment_status, type_of_contract,
     annual_balance, accidental_balance, hire_date, dept_name)
VALUES
    ('Morgan', 'Demo', 'morgan@example.invalid', 'campus-hr-demo', 'Friday',
     2, 'active', 'full_time', 20, 5, DATEADD(year, -2, @today), 'HR');
DECLARE @hrID int = CONVERT(int, SCOPE_IDENTITY());

INSERT INTO dbo.Employee_Role (emp_ID, role_name)
VALUES (@academicID, 'Demo_Academic'), (@hrID, 'Demo_HR');

INSERT INTO dbo.Performance (rating, comments, emp_ID, semester)
VALUES (4, 'Synthetic evaluation', @academicID, 'W25');

INSERT INTO dbo.Attendance ([date], check_in_time, check_out_time, status, emp_ID)
VALUES (@yesterday, '08:00', '16:00', 'Attended', @academicID);

INSERT INTO dbo.Payroll
    (payment_date, final_salary_amount, from_date, to_date,
     comments, bonus_amount, deductions_amount, emp_ID)
VALUES
    (EOMONTH(@today, -1), 8320, DATEADD(day, 1, EOMONTH(@today, -2)),
     EOMONTH(@today, -1), 'Synthetic payroll', 0, 0, @academicID);

INSERT INTO dbo.Leave (date_of_request, start_date, end_date)
VALUES (@today, @leaveDate, @leaveDate);
DECLARE @requestID int = CONVERT(int, SCOPE_IDENTITY());

INSERT INTO dbo.Accidental_Leave (request_ID, emp_ID)
VALUES (@requestID, @academicID);

INSERT INTO dbo.Employee_Approve_Leave (Emp1_ID, leave_ID)
VALUES (@hrID, @requestID);

COMMIT TRANSACTION;

SELECT 'Academic' AS portal, @academicID AS employee_id
UNION ALL
SELECT 'HR', @hrID;
GO
