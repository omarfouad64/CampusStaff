<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="HRlogin.aspx.cs"
    Inherits="Milestone3.HR.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>HR Login</title>

    <style>
        :root {
            --bg-dark: #0a0a0a;
            --card-surface: #1c1c1c;
            --text-primary: #ffffff;
            --flag-red: #d00000;
            --flag-gold: #ffc400;
        }

        body {
            background: var(--bg-dark);
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: var(--text-primary);
        }

        #LoginForm {
            background: var(--card-surface);
            padding: 40px;
            width: 400px;
            border-radius: 12px;
            box-shadow: 0 10px 35px rgba(0,0,0,0.6);
            text-align: center;
        }

        h2 {
            margin: 0 0 25px 0;
            color: var(--flag-gold);
            text-transform: uppercase;
            letter-spacing: 2px;
            font-size: 1.8rem;
        }

        label {
            font-weight: bold;
            display: block;
            text-align: left;
            margin-top: 12px;
        }

        .input-box {
            width: 100%;
            padding: 12px;
            margin-top: 6px;
            border-radius: 6px;
            background: #111;
            border: 1px solid #333;
            color: var(--text-primary);
        }

        .login-btn {
            width: 100%;
            margin-top: 25px;
            padding: 12px;
            background: var(--flag-red);
            border: none;
            border-radius: 8px;
            font-weight: bold;
            color: var(--text-primary);
            cursor: pointer;
            font-size: 1rem;
            text-transform: uppercase;
            transition: 0.3s;
        }

        .login-btn:hover {
            background: #a50000;
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(208,0,0,0.4);
        }

        .error-label {
            margin-top: 15px;
            color: var(--flag-red);
            font-weight: bold;
            display: block;
            min-height: 20px;
        }
    </style>

</head>
<body>

    <form id="LoginForm" runat="server">

        <h2>HR Login</h2>

        <label>ID:</label>
        <asp:TextBox ID="HRID" runat="server" CssClass="input-box"></asp:TextBox>

        <label>Password:</label>
        <asp:TextBox ID="HREmpPassword" runat="server" CssClass="input-box" TextMode="Password"></asp:TextBox>

        <asp:Button ID="btnLogin" runat="server"
            Text="Log In"
            CssClass="login-btn"
            OnClick="login" />

        <asp:Label ID="LoginError" runat="server" CssClass="error-label"></asp:Label>

    </form>

</body>
</html>
