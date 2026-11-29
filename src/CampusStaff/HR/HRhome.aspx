<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HRhome.aspx.cs" Inherits="Milestone3.HR.HRhome" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>HR Control Panel</title>
    <style>
        body {
            background:#000;
            margin:0;
            font-family:'Segoe UI',sans-serif;
            color:#fff;
        }
        .container {
            max-width:1400px;
            margin:40px auto;
            padding:0 40px;
        }
        h1 {
            font-size:6.5rem;
            text-align:center;
            color:#ffc400;
            text-shadow:0 0 40px #ffc400, 0 0 80px #ffc400;
            margin:60px 0 100px 0;
            letter-spacing:12px;
            font-weight:900;
        }
        .section {
            margin-bottom:100px;
        }
        .section-title {
            font-size:2.4rem;
            color:#ffc400;
            padding-bottom:15px;
            margin-bottom:50px;
            width:fit-content;
            font-weight:700;
            border-bottom:none;
        }
        .grid {
            display:grid;
            grid-template-columns:repeat(3, 1fr);
            gap:40px;
        }
        .card {
    text-decoration: none !important;
}

.card:link,
.card:visited,
.card:hover,
.card:active,
.card:focus {
    text-decoration: none !important;
    color: inherit !important;
    outline: none !important;
}

        .card {
            background:#1a1a1a;
            border-left:10px solid #d00000;
            border-radius:25px;
            padding:50px 30px;
            text-align:center;
            transition:all 0.4s;
            cursor:pointer;
            box-shadow:0 20px 50px rgba(0,0,0,0.9);
            height:220px;
            display:flex;
            flex-direction:column;
            justify-content:center;
        }
        .card:hover {
            transform:translateY(-20px);
            box-shadow:0 40px 80px rgba(255,196,0,0.35);
        }
        .card h3 {
            margin:0 0 18px 0;
            font-size:2rem;
            color:#ffc400;
            text-shadow:0 0 25px #ffc400;
            font-weight:700;
        }
        .card p {
            margin:0;
            opacity:0.8;
            font-size:1.3rem;
            color:#ccc;
            line-height:1.4;
        }
        @media (max-width: 1400px) {
            .grid { grid-template-columns:repeat(2, 1fr); }
        }
        @media (max-width: 900px) {
            .grid { grid-template-columns:1fr; }
            h1 { font-size:4.5rem; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>HR CONTROL PANEL</h1>

            <div class="section">
                <div class="section-title">Leave Approvals</div>
                <div class="grid">
                    <asp:LinkButton ID="btnUnpaid" runat="server" CssClass="card" OnClick="btnUnpaid_Click">
                        <h3>Unpaid Leave Requests</h3>
                        <p>Approve/Reject unpaid leave</p>
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnAccidental" runat="server" CssClass="card" OnClick="btnAccidental_Click">
                        <h3>Accidental & Annual Requests</h3>
                        <p>HR approval for accidental/annual</p>
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnCompensation" runat="server" CssClass="card" OnClick="btnCompensation_Click">
                        <h3>Compensation Leave Requests</h3>
                        <p>Process compensation leaves</p>
                    </asp:LinkButton>
                </div>
            </div>

            <div class="section">
                <div class="section-title">Payroll & Deductions</div>
                <div class="grid">
                    <asp:LinkButton ID="btnMonthlyPayroll" runat="server" CssClass="card" OnClick="btnMonthlyPayroll_Click">
                        <h3>Generate Monthly Payroll</h3>
                        <p>Run payroll for month/year</p>
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnDaysDeduction" runat="server" CssClass="card" OnClick="btnDaysDeduction_Click">
                        <h3>Missing Days Deduction</h3>
                        <p>Record missing days</p>
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnHoursDeduction" runat="server" CssClass="card" OnClick="btnHoursDeduction_Click">
                        <h3>Missing Hours Deduction</h3>
                        <p>Record missing hours</p>
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnUnpaidDeduction" runat="server" CssClass="card" OnClick="btnUnpaidDeduction_Click">
                        <h3>Unpaid Leave Deduction</h3>
                        <p>Record deduction for approved unpaid leave</p>
                    </asp:LinkButton>
                </div>
            </div>
        </div>
    </form>
</body>
</html>