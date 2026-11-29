<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EmployeesPerDepartment.aspx.cs"
    Inherits="WebApplication1.EmployeesPerDepartment" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Employees per Department</title>

    <!-- Fix back-button postback history -->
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
            width: 600px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.5);
        }

        h2 {
            text-align: center;
            color: var(--flag-gold);
            margin-bottom: 25px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .action-btn {
            width: 100%;
            padding: 12px;
            background: var(--flag-red);
            border: none;
            border-radius: 8px;
            font-size: 1.1rem;
            color: var(--text-primary);
            cursor: pointer;
            font-weight: 600;
            text-transform: uppercase;
            transition: 0.3s;
            margin-bottom: 20px;
        }

        .action-btn:hover {
            background: #a50000;
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(208,0,0,0.4);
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

        .msg {
            font-weight: 600;
            margin-top: 10px;
            display: block;
        }

        .gridview {
            background: #111;
            border: 1px solid #333;
            width: 100%;
            color: white;
        }

        .gridview th {
            background: #222;
            padding: 8px;
            text-transform: uppercase;
            border-bottom: 2px solid #444;
        }

        .gridview td {
            padding: 8px;
            border-bottom: 1px solid #333;
        }

        .gridview tr:hover {
            background: #1f1f1f;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <asp:Button ID="btnBack" runat="server"
        Text="← Back to Dashboard"
        CssClass="back-btn"
        PostBackUrl="~/Admin2/Home.aspx" />

    <h2>Employees per Department</h2>

    <asp:Button ID="btnLoadDeptCounts" runat="server"
        Text="Load Department Counts"
        CssClass="action-btn"
        OnClick="btnLoadDeptCounts_Click" />

    <asp:Label ID="lblMessage" runat="server" CssClass="msg"></asp:Label>

    <asp:GridView ID="gvDeptCounts" runat="server"
        AutoGenerateColumns="True"
        CssClass="gridview">
    </asp:GridView>

</form>
</body>
</html>
