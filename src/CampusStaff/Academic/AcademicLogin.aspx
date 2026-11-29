<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AcademicLogin.aspx.cs"
    Inherits="WebApplication2.AcademicLogin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Academic Employee Login</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f0f0f0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        #form1 {
            background: #fff;
            padding: 40px;
            width: 400px;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #007bff;
        }
        .input-box {
            width: 100%;
            padding: 10px;
            margin-top: 8px;
            margin-bottom: 15px;
            border-radius: 6px;
            border: 1px solid #ccc;
        }
        .login-btn {
            width: 100%;
            padding: 12px;
            background: #007bff;
            border: none;
            border-radius: 6px;
            font-size: 1rem;
            color: white;
            font-weight: 600;
            cursor: pointer;
        }
        .login-btn:hover {
            background: #0056b3;
        }
        .error {
            color: red;
            text-align: center;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Academic Employee Login</h2>

        <asp:Label ID="lblError" runat="server" CssClass="error" />

        <label>Employee ID</label><br />
        <asp:TextBox ID="txtEmployeeID" runat="server" CssClass="input-box" />

        <label>Password</label><br />
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input-box" />

        <asp:Button ID="btnLogin" runat="server"
            Text="Log In"
            CssClass="login-btn"
            OnClick="login" />
    </form>
</body>
</html>
