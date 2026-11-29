<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RemoveHolidayAttendance.aspx.cs"
    Inherits="Milestone3.Admin2.RemoveHolidayAttendance" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Remove Holiday Attendance</title>

    <script>
        window.addEventListener("load", function () {
            if (window.history && window.history.replaceState) {
                window.history.replaceState(null, "", window.location.href);
            }
        });
    </script>

    <style>
        :root { --bg-dark:#0a0a0a; --card-surface:#1c1c1c; --text-primary:#fff; --flag-red:#d00000; --flag-gold:#ffc400; }
        body { font-family:'Roboto'; background:var(--bg-dark); padding:40px; display:flex; justify-content:center; color:#fff; }
        #form1 { background:var(--card-surface); padding:40px; border-radius:12px; width:500px; box-shadow:0 10px 40px rgba(0,0,0,.5); }
        h2 { text-align:center; color:var(--flag-gold); margin-bottom:25px; text-transform:uppercase; }
        .action-btn { width:100%; padding:12px; margin-top:20px; background:var(--flag-red); border:none; border-radius:8px; color:#fff; font-size:1.1rem; cursor:pointer; font-weight:600; }
        .action-btn:hover { background:#a50000; transform:translateY(-3px); box-shadow:0 8px 20px rgba(208,0,0,0.4); }
        .msg { margin-bottom:15px; font-weight:600; }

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

    <h2>Remove Holiday Attendance</h2>

    <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

    <asp:Button ID="btnRemove" runat="server"
        Text="Remove Holiday Attendance"
        CssClass="action-btn"
        OnClick="btnRemove_Click" />

</form>
</body>
</html>
