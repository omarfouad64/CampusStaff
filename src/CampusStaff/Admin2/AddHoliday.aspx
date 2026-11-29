<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddHoliday.aspx.cs"
    Inherits="WebApplication1.AddHoliday" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add New Official Holiday</title>

    <!-- Prevent browser back-button from stepping through postbacks -->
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
            box-shadow: 0 10px 40px rgba(0,0,0,.5);
        }

        h2 {
            text-align: center;
            color: var(--flag-gold);
            margin-bottom: 25px;
            text-transform: uppercase;
            font-size: 1.8rem;
            letter-spacing: 1px;
        }

        label {
            font-weight: 600;
        }

        .input-box {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            margin-bottom: 15px;
            border-radius: 6px;
            border: 1px solid #333;
            background: #111;
            color: var(--text-primary);
        }

        .action-btn {
            width: 100%;
            padding: 12px;
            margin-top: 15px;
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
            box-shadow: 0 8px 20px rgba(208,0,0,0.4);
        }

        .msg {
            margin-top: 20px;
            display: block;
            font-weight: 600;
            font-size: 1rem;
        }

        /* Back Button */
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
        PostBackUrl="~/Admin2/Home.aspx" />

    <h2>Add New Official Holiday</h2>

    <label>Holiday Name:</label>
    <asp:TextBox ID="holidayNameBox" runat="server" CssClass="input-box" />

    <label>From Date:</label>
    <asp:TextBox ID="startDateBox" runat="server" CssClass="input-box" TextMode="Date" />

    <label>To Date:</label>
    <asp:TextBox ID="endDateBox" runat="server" CssClass="input-box" TextMode="Date" />

    <asp:Button ID="saveHolidayButton" runat="server"
        Text="Save Holiday"
        CssClass="action-btn"
        OnClick="saveHolidayButton_Click" />

    <asp:Label ID="statusLabel" runat="server" CssClass="msg"></asp:Label>

</form>
</body>
</html>
