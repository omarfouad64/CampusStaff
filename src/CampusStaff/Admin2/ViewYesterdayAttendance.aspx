<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewYesterdayAttendance.aspx.cs"
    Inherits="Milestone3.Admin2.ViewYesterdayAttendance" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Attendance for Yesterday</title>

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
            font-family: 'Roboto', 'Segoe UI', Tahoma, sans-serif;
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
            width: 900px;
            border-radius: 12px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.6);
        }

        h2 {
            text-align: center;
            color: var(--flag-gold);
            font-size: 1.8rem;
            margin-bottom: 25px;
            text-transform: uppercase;
            letter-spacing: 1.5px;
        }

        .msg {
            display: block;
            margin-bottom: 15px;
            font-size: 1rem;
            font-weight: 600;
        }

        .action-btn {
            padding: 10px 18px;
            background: var(--flag-red);
            border: none;
            border-radius: 8px;
            color: var(--text-primary);
            cursor: pointer;
            font-weight: 600;
            text-transform: uppercase;
            margin-right: 10px;
            transition: 0.3s;
        }

        .action-btn:hover {
            background: #a50000;
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(208,0,0,0.4);
        }

        .grid {
            width: 100%;
            background: #111;
            color: var(--text-primary);
            border: 1px solid #333;
        }

        .grid th {
            background: var(--flag-gold);
            color: #000;
            font-weight: bold;
            padding: 8px;
        }

        .grid td {
            padding: 8px;
            border-bottom: 1px solid #333;
        }

        .grid tr:nth-child(even) {
            background: #1a1a1a;
        }

        .grid tr:hover {
            background: #222;
        }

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

    <h2>Attendance Records</h2>

    <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

    <asp:Button ID="btnLoadYesterday" runat="server"
        Text="Load Yesterday"
        CssClass="action-btn"
        OnClick="btnLoadYesterday_Click" />

    <asp:Button ID="btnLoadAll" runat="server"
        Text="Load All Attendance"
        CssClass="action-btn"
        OnClick="btnLoadAll_Click" />

    <br /><br />

    <asp:GridView ID="gvAttendance" runat="server"
        AutoGenerateColumns="true"
        CssClass="grid" />

</form>
</body>
</html>
