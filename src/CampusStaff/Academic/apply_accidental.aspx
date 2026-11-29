<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="apply_accidental.aspx.cs"
    Inherits="WebApplication2.apply_accidental" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Apply Accidental Leave</title>

    <style>
        :root {
            --bg-dark: #0a0a0a;
            --card-surface: #1c1c1c;
            --text-primary: #ffffff;
            --flag-red: #d00000;
            --flag-red-hover: #a50000;
            --flag-gold: #ffc400;
        }

        body {
            font-family: 'Roboto', 'Segoe UI', sans-serif;
            background: var(--bg-dark);
            margin: 0;
            padding: 40px;
            color: var(--text-primary);
            display: flex;
            justify-content: center;
            align-items: flex-start;
            min-height: 100vh;
        }

        #form1 {
            background: var(--card-surface);
            padding: 40px;
            border-radius: 12px;
            width: 500px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.6);
        }

        h2 {
            text-align: center;
            color: var(--flag-gold);
            margin-bottom: 30px;
            text-transform: uppercase;
            letter-spacing: 2px;
            font-weight: 700;
        }

        .input-label {
            font-weight: 600;
            color: var(--flag-gold);
            margin-bottom: 5px;
            display: block;
        }

        .input-box {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border-radius: 6px;
            border: 1px solid #333;
            background: #111;
            color: var(--text-primary);
            font-size: 1rem;
        }

        .action-btn {
            width: 100%;
            padding: 14px;
            background: var(--flag-red);
            border: none;
            border-radius: 8px;
            color: var(--text-primary);
            font-size: 1.1rem;
            font-weight: 600;
            text-transform: uppercase;
            cursor: pointer;
            transition: 0.3s ease;
            margin-top: 10px;
        }

        .action-btn:hover {
            background: var(--flag-red-hover);
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(208,0,0,0.4);
        }

        .msg {
            margin-top: 20px;
            font-weight: 600;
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
            font-weight: 600;
            margin-bottom: 20px;
            text-transform: uppercase;
            font-size: 0.9rem;
            transition: 0.25s ease;
        }

        .back-btn:hover {
            background: #444;
            border-color: var(--flag-gold);
            color: white;
            transform: translateY(-2px);
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <asp:Button ID="btnBack" runat="server"
        Text="← Back"
        CssClass="back-btn"
        PostBackUrl="/Academic/AcHome.aspx" />

    <h2>Apply Accidental Leave</h2>

    <label class="input-label">Employee ID:</label>
    <asp:TextBox ID="TextBox_ID" runat="server" CssClass="input-box"></asp:TextBox>

    <label class="input-label">Start Date:</label>
    <asp:TextBox ID="TextBox_Start_Date" runat="server" CssClass="input-box" TextMode="Date"></asp:TextBox>

    <label class="input-label">End Date:</label>
    <asp:TextBox ID="TextBox_End_Date" runat="server" CssClass="input-box" TextMode="Date"></asp:TextBox>

    <asp:Button ID="Button_Submit" runat="server"
        Text="Apply Leave"
        CssClass="action-btn"
        OnClick="Button_Submit_Click" />

    <asp:Label ID="Label_Result" runat="server" CssClass="msg"></asp:Label>

</form>
</body>
</html>
