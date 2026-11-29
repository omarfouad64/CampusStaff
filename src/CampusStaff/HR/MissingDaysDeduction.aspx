<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="MissingDaysDeduction.aspx.cs"
    Inherits="Milestone3.HR.MissingDaysDeduction" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Record Missing Days Deduction</title>
    <style>
        :root {
            --bg-dark: #0a0a0a;
            --card-surface: #1c1c1c;
            --text-primary: #ffffff;
            --flag-gold: #ffc400;
            --flag-red: #d00000;
        }
        body {
            background: var(--bg-dark);
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 40px;
            color: var(--text-primary);
            display: flex;
            justify-content: center;
        }
        #MissingDaysDeductionForm {
            width: 100%;
            max-width: 550px;
            background: var(--card-surface);
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.55);
        }
        h2 {
            text-align: center;
            font-size: 2rem;
            color: var(--flag-gold);
            letter-spacing: 2px;
            margin-bottom: 25px;
            text-transform: uppercase;
        }
        label {
            display: block;
            font-weight: bold;
            margin-top: 12px;
        }
        .input-box {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border-radius: 6px;
            background: #111;
            border: 1px solid #333;
            color: var(--text-primary);
        }
        .action-btn {
            width: 100%;
            padding: 12px;
            margin-top: 25px;
            background: var(--flag-red);
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            text-transform: uppercase;
            cursor: pointer;
            transition: 0.25s;
        }
        .action-btn:hover {
            background: #a50000;
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(208,0,0,0.4);
        }
        .status-label {
            margin-top: 18px;
            display: block;
            font-weight: bold;
            font-size: 1.1em;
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
    <form id="MissingDaysDeductionForm" runat="server">
        <asp:Button ID="btnBack" runat="server"
            Text="Back"
            PostBackUrl="~/HR/HRhome.aspx"
            CssClass="back-btn" />
        <h2>Missing Days Deduction</h2>

        <label>Employee ID:</label>
        <asp:TextBox ID="TEmployeeID" runat="server" CssClass="input-box" placeholder="e.g. 20"></asp:TextBox>

        <label>Start Date of Absence:</label>
        <asp:TextBox ID="TStartDate" runat="server" CssClass="input-box" TextMode="Date"></asp:TextBox>

        <label>End Date of Absence:</label>
        <asp:TextBox ID="TEndDate" runat="server" CssClass="input-box" TextMode="Date"></asp:TextBox>

        <label>Total Missing Days:</label>
        <asp:TextBox ID="TTotalDays" runat="server" CssClass="input-box" placeholder="Auto-calculated (optional)"></asp:TextBox>

        <asp:Button ID="btnAddDaysDeduction"
            runat="server"
            Text="RECORD DAYS DEDUCTION"
            CssClass="action-btn"
            OnClick="btnAddDaysDeduction_Click" />

        <asp:Label ID="Status" runat="server" CssClass="status-label"></asp:Label>
    </form>
</body>
</html>