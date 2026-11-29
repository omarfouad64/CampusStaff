<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="GenerateMonthlyPayroll.aspx.cs"
    Inherits="Milestone3.HR.GenerateMonthlyPayroll" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Generate Monthly Payroll</title>

    <style>
        :root {
            --bg-dark: #0a0a0a;
            --card-surface: #1c1c1c;
            --text-primary: #ffffff;
            --flag-red: #d00000;
            --flag-gold: #ffc400;
        }

        body {
            font-family: "Segoe UI", sans-serif;
            background: var(--bg-dark);
            color: var(--text-primary);
            margin: 0;
            padding: 40px;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            min-height: 100vh;
        }

        #MonthlyPayrollForm {
            background: var(--card-surface);
            padding: 40px;
            border-radius: 12px;
            width: 450px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.5);
        }

        h2 {
            text-align: center;
            color: var(--flag-gold);
            margin-bottom: 25px;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        label {
            font-weight: 600;
            margin-top: 10px;
            display: block;
        }

        .input-box {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            border-radius: 6px;
            background: #111;
            border: 1px solid #333;
            color: var(--text-primary);
        }

        .action-btn {
            width: 100%;
            padding: 12px;
            background: var(--flag-red);
            color: var(--text-primary);
            font-weight: bold;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            margin-top: 20px;
            text-transform: uppercase;
            font-size: 1rem;
            transition: 0.3s;
        }

        .action-btn:hover {
            background: #a50000;
            transform: translateY(-3px);
            box-shadow: 0 6px 18px rgba(208,0,0,0.35);
        }

        .status-label {
            margin-top: 20px;
            font-weight: bold;
            display: block;
            font-size: 1rem;
        }

        .back-btn {
            background: #333;
            color: var(--flag-gold);
            padding: 8px 14px;
            border-radius: 6px;
            border: 1px solid #555;
            cursor: pointer;
            font-weight: bold;
            text-transform: uppercase;
            margin-bottom: 15px;
        }

        .back-btn:hover {
            background: #444;
            border-color: var(--flag-gold);
        }
    </style>

</head>

<body>

    <form id="MonthlyPayrollForm" runat="server">

        <asp:Button ID="btnBack" runat="server"
            Text="← Back"
            PostBackUrl="~/HR/HRhome.aspx"
            CssClass="back-btn" />

        <h2>Generate Monthly Payroll</h2>

        <label>Month (1–12):</label>
        <asp:TextBox ID="TMonth" runat="server" CssClass="input-box"></asp:TextBox>

        <label>Year (YYYY):</label>
        <asp:TextBox ID="TYear" runat="server" CssClass="input-box"></asp:TextBox>

        <asp:Button ID="btnGeneratePayroll" runat="server"
            Text="Generate Payroll"
            CssClass="action-btn"
            OnClick="btnGeneratePayroll_Click" />

        <asp:Label ID="Status" runat="server" CssClass="status-label"></asp:Label>

    </form>

</body>
</html>
