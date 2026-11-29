<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="Milestone3.Home" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>CampusStaff</title>

    <style>
        :root {
            --bg-dark: #000000;
            --card: #1a1a1a;
            --gold: #ffc400;
            --red: #d00000;
            --text: #ffffff;
        }

        body {
            margin: 0;
            background: var(--bg-dark);
            font-family: 'Segoe UI', sans-serif;
            color: var(--text);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            overflow: hidden;
        }

        .container {
            text-align: center;
            width: 100%;
            max-width: 900px;
            padding: 20px;
        }

        h1 {
            font-size: 4.5rem;
            margin-bottom: 60px;
            color: var(--gold);
            font-weight: 900;
            letter-spacing: 10px;
            text-shadow: 0 0 25px var(--gold), 0 0 50px var(--gold);
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 40px;
        }

        .card {
            background: var(--card);
            padding: 40px 0;
            border-radius: 20px;
            cursor: pointer;
            transition: 0.35s;
            border-left: 8px solid var(--red);
            box-shadow: 0 10px 35px rgba(0, 0, 0, 0.8);
            text-decoration: none;
            color: var(--text);
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .card:hover {
            transform: translateY(-15px);
            box-shadow: 0 25px 60px rgba(255, 196, 0, 0.4);
        }

        .card h3 {
            font-size: 1.8rem;
            margin: 0;
            margin-bottom: 8px;
            color: var(--gold);
            font-weight: bold;
        }

        .card p {
            font-size: 1rem;
            opacity: 0.85;
        }

        @media (max-width: 1000px) {
            .grid { grid-template-columns: 1fr; }
            h1 { font-size: 3.2rem; }
        }
    </style>

</head>

<body>
    <form id="form1" runat="server">
        <div class="container">

            <h1>CampusStaff</h1>

            <div class="grid">

                <asp:LinkButton ID="btnHR" runat="server" CssClass="card"
                    PostBackUrl="~/HR/HRlogin.aspx">
                    <h3>HR Login</h3>
                    <p>Access HR management tools & approvals</p>
                </asp:LinkButton>

                <asp:LinkButton ID="btnAdmin" runat="server" CssClass="card"
                    PostBackUrl="~/Admin2/AdminLogin.aspx">
                    <h3>Admin Login</h3>
                    <p>Administrative controls & system management</p>
                </asp:LinkButton>

                <asp:LinkButton ID="btnAcademic" runat="server" CssClass="card"
                    PostBackUrl="~/Academic/AcademicLogin.aspx">
                    <h3>Academic Login</h3>
                    <p>Academic dashboard, performance & leaves</p>
                </asp:LinkButton>

            </div>

        </div>
    </form>
</body>
</html>
