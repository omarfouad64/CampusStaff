<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AcHome.aspx.cs"
    Inherits="Milestone3.Academic.AcHome" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Academic Dashboard</title>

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
            margin-top: 6px;
        }

        .section-title {
            grid-column: 1 / -1;
            padding: 10px;
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--flag-gold);
            border-bottom: 2px solid var(--flag-gold);
            margin-bottom: -10px;
            text-transform: uppercase;
        }

    </style>
</head>

<body>
<form id="form1" runat="server">

    <h1>Academic Control Panel</h1>

    <div class="dashboard-grid">

        <div class="section-title">Leave Application</div>

        <asp:LinkButton ID="btnAccidental" CssClass="nav-btn" runat="server" OnClick="btnAccidental_Click">
            Apply Accidental Leave
            <div class="btn-hint">Submit accidental leave request</div>
        </asp:LinkButton>

        <asp:LinkButton ID="btnMedical" CssClass="nav-btn" runat="server" OnClick="btnMedical_Click">
            Apply Medical Leave
            <div class="btn-hint">Submit medical leave with documents</div>
        </asp:LinkButton>

        <asp:LinkButton ID="btnUnpaid" CssClass="nav-btn" runat="server" OnClick="btnUnpaid_Click">
            Apply Unpaid Leave
            <div class="btn-hint">Request unpaid leave</div>
        </asp:LinkButton>

        <asp:LinkButton ID="btnCompensation" CssClass="nav-btn" runat="server" OnClick="btnCompensation_Click">
            Apply Compensation Leave
            <div class="btn-hint">Replace workday & assign replacement</div>
        </asp:LinkButton>


        <div class="section-title" style="margin-top:15px;">Evaluation & Upperboard</div>

        <asp:LinkButton ID="btnEvaluate" CssClass="nav-btn" runat="server" OnClick="btnEvaluate_Click">
            Evaluate Employee
            <div class="btn-hint">Submit semester performance</div>
        </asp:LinkButton>

        <asp:LinkButton ID="btnSpecial" CssClass="nav-btn" runat="server" OnClick="btnSpecial_Click">
            Approve / Reject Unpaid Leave
            <div class="btn-hint">Upperboard decision panel</div>
        </asp:LinkButton>
        <a class="nav-btn" href="special_accept_reject_annual_leave.aspx">
            Approve / Reject Annual Leave
            <span class="btn-hint">Upperboard decision panel</span>
        </a>
        <asp:LinkButton ID="btnAcademicp1" CssClass="nav-btn" runat="server" OnClick="btnAcademicp1_Click">
            My Records and Annual Leave
        </asp:LinkButton>

    </div>

</form>
</body>
</html>
