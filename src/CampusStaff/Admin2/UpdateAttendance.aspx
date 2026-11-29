<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UpdateAttendance.aspx.cs"
    Inherits="WebApplication1.UpdateAttendance" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Update Attendance</title>

    <!-- Prevent browser back button from iterating through postbacks -->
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
            box-shadow: 0 10px 40px rgba(0,0,0,0.5);
        }

        h2 {
            text-align: center;
            color: var(--flag-gold);
            margin-bottom: 30px;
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
            margin-bottom: 15px;
            border-radius: 6px;
            border: 1px solid #333;
            background: #111;
            color: var(--text-primary);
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
            transition: 0.3s ease;
            margin-top: 10px;
        }

        .action-btn:hover {
            background: #a50000;
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(208,0,0,0.4);
        }

        .msg {
            font-weight: 600;
            margin-top: 20px;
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
        Text="← Back to Dashboard"
        CssClass="back-btn"
        PostBackUrl="~/Admin2/Home.aspx" />

    <h2>Update Attendance for Today</h2>

    <label>Employee ID:</label>
    <asp:TextBox ID="empIdBox" runat="server" CssClass="input-box" />

    <label>Check-in Time (HH:MM):</label>
    <asp:TextBox ID="checkInBox" runat="server" CssClass="input-box" placeholder="09:00" />

    <label>Check-out Time (HH:MM):</label>
    <asp:TextBox ID="checkOutBox" runat="server" CssClass="input-box" placeholder="17:00" />

    <asp:Button ID="saveAttendanceBtn" runat="server"
        Text="Save Attendance"
        CssClass="action-btn"
        OnClick="saveAttendanceBtn_Click" />

    <asp:Label ID="feedbackLabel" runat="server" CssClass="msg"></asp:Label>

</form>
</body>
</html>
