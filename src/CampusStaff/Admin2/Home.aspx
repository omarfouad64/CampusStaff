<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="Milestone3.Admin2.Home" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Dashboard</title>

    <style>
        :root {
            --bg-dark: #0a0a0a;
            --card-surface: #1c1c1c;
            --text-primary: #ffffff;
            --flag-red: #d00000;
            --flag-gold: #ffc400;
            --flag-red-hover: #a50000;
        }

        body {
            font-family: 'Roboto', 'Segoe UI', sans-serif;
            background: var(--bg-dark);
            margin: 0;
            padding: 30px;
            color: var(--text-primary);
            display: flex;
            justify-content: center;
            align-items: flex-start;
            min-height: 100vh;
        }

        #form1 {
            width: 100%;
            max-width: 1100px;
        }

        h1 {
            font-family: 'Montserrat', sans-serif;
            color: var(--flag-gold);
            text-align: center;
            margin-bottom: 40px;
            font-weight: 700;
            letter-spacing: 4px;
            font-size: 3rem;
            text-transform: uppercase;
            text-shadow: 0 0 10px rgba(255,196,0,0.5);
        }

        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
            padding: 20px;
            background-color: var(--card-surface);
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.7);
        }

        .nav-btn {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 30px 20px;
            min-height: 120px;
            background: var(--card-surface);
            border: 1px solid #333;
            border-left: 5px solid var(--flag-red);
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.4);
            color: var(--text-primary);
            font-size: 1.15rem;
            font-weight: 500;
            cursor: pointer;
            transition: 0.3s ease;
            text-decoration: none;
        }

        .nav-btn:hover {
            background-color: #2a2a2a;
            border-left-color: var(--flag-gold);
            transform: translateY(-5px);
            color: var(--flag-gold);
            box-shadow: 0 10px 25px rgba(0,0,0,0.6);
        }

        .btn-hint {
            font-size: 0.8rem;
            opacity: 0.6;
            margin-top: 5px;
        }

        .admin-group {
            grid-column: 1 / -1;
            padding: 10px;
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--flag-gold);
            border-bottom: 2px solid var(--flag-gold);
            margin-bottom: -10px;
            text-transform: uppercase;
        }

        .destructive-btn { border-left-color: var(--flag-red); }
        .destructive-btn:hover { background-color: var(--flag-red); }
    </style>
</head>

<body>
<form id="form1" runat="server">
    <h1>Admin Control Panel</h1>

    <div class="dashboard-grid">

        <!-- ========================== -->
        <!--   PART 1 — MAIN FUNCTIONS  -->
        <!-- ========================== -->

        <div class="admin-group">Admin Part 1</div>

        <asp:LinkButton ID="btnViewEmployees" CssClass="nav-btn" runat="server" OnClick="btnViewEmployees_Click">
            View All Employees
            <div class="btn-hint">Show all employee profiles</div>
        </asp:LinkButton>

        <asp:LinkButton ID="btnDeptCounts" CssClass="nav-btn" runat="server" OnClick="btnDeptCounts_Click">
            Employees Per Department
            <div class="btn-hint">Count employees in each department</div>
        </asp:LinkButton>

        <asp:LinkButton ID="btnRejectedMedicals" CssClass="nav-btn" runat="server" OnClick="btnRejectedMedicals_Click">
            Rejected Medical Leaves
            <div class="btn-hint">List all rejected medical requests</div>
        </asp:LinkButton>

        <asp:LinkButton ID="btnRemoveDeductions" CssClass="nav-btn destructive-btn" runat="server" OnClick="btnRemoveDeductions_Click">
            Remove Deductions
            <div class="btn-hint">Remove deductions for resigned employees</div>
        </asp:LinkButton>

        <asp:LinkButton ID="btnUpdateAttendance" CssClass="nav-btn" runat="server" OnClick="btnUpdateAttendance_Click">
            Update Attendance (Today)
            <div class="btn-hint">Check-in/out update</div>
        </asp:LinkButton>

        <asp:LinkButton ID="btnAddHoliday" CssClass="nav-btn" runat="server" OnClick="btnAddHoliday_Click">
            Add New Holiday
            <div class="btn-hint">Insert official holiday</div>
        </asp:LinkButton>

        <asp:LinkButton ID="btnInitiateAttendance" CssClass="nav-btn" runat="server" OnClick="btnInitiateAttendance_Click">
            Initiate Attendance
            <div class="btn-hint">Start today's attendance for all</div>
        </asp:LinkButton>

        <!-- ========================== -->
        <!--   PART 2 — EXTENDED ADMIN  -->
        <!-- ========================== -->

        <div class="admin-group" style="margin-top:20px;">Admin Part 2</div>

        <asp:LinkButton ID="btnViewYesterday" CssClass="nav-btn" runat="server" OnClick="btnViewYesterday_Click">
            View Yesterday Attendance
        </asp:LinkButton>

        <asp:LinkButton ID="btnViewPerformance" CssClass="nav-btn" runat="server" OnClick="btnViewPerformance_Click">
            View All Performance
        </asp:LinkButton>

        <asp:LinkButton ID="btnReplace" CssClass="nav-btn" runat="server" OnClick="btnReplace_Click">
            Replace Employee
            <div class="btn-hint">Assign backup employee</div>
        </asp:LinkButton>

        <asp:LinkButton ID="btnUpdateStatus" CssClass="nav-btn" runat="server" OnClick="btnUpdateStatus_Click">
            Update Employment Status
        </asp:LinkButton>

        <asp:LinkButton ID="btnRemoveApproved" CssClass="destructive-btn nav-btn" runat="server" OnClick="btnRemoveApproved_Click">
            Remove Approved Leaves
        </asp:LinkButton>

        <asp:LinkButton ID="btnRemoveDayOff" CssClass="destructive-btn nav-btn" runat="server" OnClick="btnRemoveDayOff_Click">
            Remove Day Off
        </asp:LinkButton>

        <asp:LinkButton ID="btnRemoveHoliday" CssClass="destructive-btn nav-btn" runat="server" OnClick="btnRemoveHoliday_Click">
            Remove Holiday Attendance
        </asp:LinkButton>

    </div>
</form>
</body>
</html>
