<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RemoveApprovedLeaves.aspx.cs"
    Inherits="Milestone3.Admin2.RemoveApprovedLeaves" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Remove Approved Leaves Attendance</title>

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
            font-family: 'Roboto', 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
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
            box-shadow: 0 10px 40px rgba(0,0,0,0.5);
        }

        h2 {
            text-align: center;
            color: var(--flag-gold);
            font-size: 1.8rem;
            margin-bottom: 25px;
            text-transform: uppercase;
            letter-spacing: 1px;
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
            transition: 0.3s ease;
        }

        .action-btn:hover {
            background: #a50000;
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(208,0,0,0.4);
        }

        .msg { display:block; margin-bottom: 15px; font-weight: 600; }
        .validator { color: red; }

        .back-btn {
            background: #333;
            color: var(--flag-gold);
            padding: 8px 14px;
            border-radius: 6px;
            border: 1px solid #555;
            cursor: pointer;
            font-weight: 600;
            margin-bottom: 15px;
            text-transform: uppercase;
            font-size: 0.9rem;
            transition: 0.25s ease;
        }

        .back-btn:hover {
            background: #444;
            border-color: var(--flag-gold);
            color: #fff;
            transform: translateY(-2px);
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <asp:Button ID="btnBack" runat="server"
        Text="← Back to Dashboard"
        CssClass="back-btn"
        PostBackUrl="~/Admin2/Home.aspx" />

    <h2>Remove Approved Leave Attendance</h2>

    <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

    <label>Employee ID:</label><br />
    <asp:TextBox ID="txtEmpId" runat="server" CssClass="input-box"></asp:TextBox>

    <asp:RequiredFieldValidator ID="rfvEmpId" runat="server"
        ControlToValidate="txtEmpId" ErrorMessage="Required"
        CssClass="validator" />

    <asp:Button ID="btnRemove" runat="server"
        Text="Remove"
        CssClass="action-btn"
        OnClick="btnRemove_Click" />

</form>
</body>
</html>
