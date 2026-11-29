<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs"
    Inherits="WebApplication1.AdminLogin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Login</title>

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
            --flag-red-hover: #a50000;
        }

        body {
            font-family: 'Roboto', 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: var(--bg-dark);
            margin: 0;
            padding: 0;
            color: var(--text-primary);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        #form1 {
            background: var(--card-surface);
            padding: 50px;
            width: 420px;
            border-radius: 14px;
            box-shadow: 0 15px 55px rgba(0,0,0,0.7);
        }

        h2 {
            text-align: center;
            color: var(--flag-gold);
            margin-bottom: 35px;
            font-size: 2rem;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        label {
            font-size: 1rem;
            font-weight: 600;
        }

        .input-box {
            width: 100%;
            padding: 12px;
            margin-top: 6px;
            margin-bottom: 18px;
            border-radius: 6px;
            border: 1px solid #444;
            background: #111;
            color: var(--text-primary);
            font-size: 1rem;
        }

        .login-btn {
            width: 100%;
            padding: 14px;
            background: var(--flag-red);
            border: none;
            border-radius: 8px;
            font-size: 1.15rem;
            color: white;
            font-weight: 700;
            cursor: pointer;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: 0.3s ease;
            margin-top: 10px;
        }

        .login-btn:hover {
            background: var(--flag-red-hover);
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(208, 0, 0, 0.4);
        }

        .error {
            color: var(--flag-red);
            font-weight: 600;
            margin-bottom: 12px;
            display: block;
            text-align: center;
        }
    </style>

</head>

<body>
    <form id="form1" runat="server">

        <h2>Admin Login</h2>

        <asp:Label ID="lblMessage" runat="server" CssClass="error" />

        <label>Username</label><br />
        <asp:TextBox ID="Username" runat="server" CssClass="input-box" />

        <label>Password</label><br />
        <asp:TextBox ID="password" runat="server" TextMode="Password" CssClass="input-box" />

        <asp:Button ID="signin" runat="server"
            Text="Log In"
            CssClass="login-btn"
            OnClick="login" />

    </form>
</body>
</html>
