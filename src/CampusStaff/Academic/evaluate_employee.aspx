<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="evaluate_employee.aspx.cs"
    Inherits="WebApplication2.evaluate_employee" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Evaluate Employee</title>

    <script>
        window.addEventListener("load", function () {
            if (window.history && window.history.replaceState) {
                window.history.replaceState(null, "", window.location.href);
            }
        });
    </script>

    <style>
        :root {
            --bg-dark: #0a0a0a;
            --card-surface: #1c1c1c;
            --text-primary: #ffffff;
            --flag-red: #d00000;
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
            width: 550px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.5);
        }

        h2 {
            text-align: center;
            color: var(--flag-gold);
            margin-bottom: 25px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        label {
            font-weight: 600;
        }

        .input-box {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            border-radius: 6px;
            border: 1px solid #333;
            background: #111;
            color: var(--text-primary);
        }

        .multiline {
            height: 80px;
            resize: vertical;
        }

        .action-btn {
            width: 100%;
            padding: 12px;
            margin-top: 25px;
            background: var(--flag-red);
            border: none;
            border-radius: 8px;
            font-size: 1.1rem;
            color: var(--text-primary);
            cursor: pointer;
            font-weight: 600;
            text-transform: uppercase;
            transition: 0.3s;
        }

        .action-btn:hover {
            background: #a50000;
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(208, 0, 0, 0.4);
        }

        .msg {
            margin-top: 15px;
            font-weight: 600;
            display: block;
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
        Text="← Back to Dashboard"
        CssClass="back-btn"
        PostBackUrl="/Academic/AcHome.aspx" />

    <h2>Evaluate Employee</h2>

    <label>Employee ID:</label><br />
    <asp:TextBox ID="TextBox_EmpID" runat="server" CssClass="input-box"></asp:TextBox>
    <br /><br />

    <label>Rating (1–5):</label><br />
    <asp:TextBox ID="TextBox_Rating" runat="server" CssClass="input-box"></asp:TextBox>
    <br /><br />

    <label>Comment:</label><br />
    <asp:TextBox ID="TextBox_Comment" runat="server" CssClass="input-box multiline" TextMode="MultiLine"></asp:TextBox>
    <br /><br />

    <label>Semester (e.g., W24):</label><br />
    <asp:TextBox ID="TextBox_Semester" runat="server" CssClass="input-box"></asp:TextBox>
    <br /><br />

    <asp:Button ID="Button_Apply" runat="server"
        Text="Submit Evaluation"
        CssClass="action-btn"
        OnClick="apply" />

    <asp:Label ID="Label_Result" runat="server" CssClass="msg"></asp:Label>

</form>
</body>
</html>
