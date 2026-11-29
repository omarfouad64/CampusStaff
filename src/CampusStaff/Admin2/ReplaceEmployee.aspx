<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ReplaceEmployee.aspx.cs"
    Inherits="Milestone3.Admin2.ReplaceEmployee" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Replace Employee</title>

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
        #form1 { background:var(--card-surface); padding:40px; border-radius:12px; width:550px; box-shadow:0 10px 40px rgba(0,0,0,.5); }
        h2 { text-align:center; color:var(--flag-gold); margin-bottom:25px; text-transform:uppercase; }
        .input-box { width:100%; padding:10px; border-radius:6px; background:#111; border:1px solid #333; color:white; margin-bottom:12px; }
        .action-btn { width:100%; padding:12px; margin-top:20px; background:var(--flag-red); border:none; font-weight:600; color:#fff; border-radius:8px; cursor:pointer; }
        .action-btn:hover { background:#a50000; transform:translateY(-3px); }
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

    <h2>Replace Employee</h2>

    <asp:Label ID="lblMessage" runat="server" CssClass="msg" />

    Employee 1 ID:
    <asp:TextBox ID="txtEmp1" runat="server" CssClass="input-box" />

    Employee 2 ID:
    <asp:TextBox ID="txtEmp2" runat="server" CssClass="input-box" />

    From Date:
    <asp:TextBox ID="txtFrom" runat="server" CssClass="input-box" />

    To Date:
    <asp:TextBox ID="txtTo" runat="server" CssClass="input-box" />

    <asp:Button ID="btnReplace" runat="server" Text="Replace" CssClass="action-btn"
        OnClick="btnReplace_Click" />

</form>
</body>
</html>
