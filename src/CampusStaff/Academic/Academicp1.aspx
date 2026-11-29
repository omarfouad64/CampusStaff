<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Academicp1.aspx.cs"
    Inherits="WebApplication2.Academicp1" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Academic Dashboard</title>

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
            width: 100%;
            max-width: 1300px;
        }

        h1 {
            text-align: center;
            font-family: 'Montserrat', sans-serif;
            color: var(--flag-gold);
            font-size: 3rem;
            letter-spacing: 3px;
            text-transform: uppercase;
            margin-bottom: 35px;
            text-shadow: 0 0 10px rgba(255,196,0,0.5);
        }

        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(450px, 1fr));
            gap: 30px;
        }

        .section-card {
            background: var(--card-surface);
            padding: 25px;
            border-radius: 12px;
            border: 1px solid #333;
            box-shadow: 0 8px 25px rgba(0,0,0,0.5);
        }

        .section-title {
            font-size: 1.4rem;
            font-weight: 700;
            color: var(--flag-gold);
            border-bottom: 2px solid var(--flag-gold);
            margin-bottom: 15px;
            padding-bottom: 5px;
            text-transform: uppercase;
        }

        label {
            font-weight: 600;
            display: block;
            margin-top: 10px;
        }

        .input-box {
            width: 100%;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #333;
            background: #111;
            color: var(--text-primary);
            margin-top: 5px;
        }

        .grid-container {
            margin-top: 10px;
            background: #111;
            padding: 8px;
            border-radius: 6px;
            max-height: 250px;
            overflow-y: auto;
        }

        .action-btn {
            padding: 12px 15px;
            margin-top: 15px;
            width: 100%;
            background: var(--flag-red);
            border: none;
            border-radius: 8px;
            color: var(--text-primary);
            font-weight: 600;
            cursor: pointer;
            text-transform: uppercase;
            transition: 0.3s;
        }

        .action-btn:hover {
            background: #a50000;
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(208,0,0,0.4);
        }

        #lblMsg {
            font-weight: bold;
            margin-bottom: 20px;
            display: block;
            font-size: 1.1rem;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <h1>Academic Dashboard</h1>
        <asp:Label ID="lblMsg" runat="server"></asp:Label>

        <div class="dashboard-grid">

            <!-- ============ LEFT COLUMN: VIEW DATA ============ -->
            <div class="section-card">
                <div class="section-title">My Data</div>

                <label>Semester (e.g., W24):</label>
                <asp:TextBox ID="txtPerfSem" runat="server" CssClass="input-box"></asp:TextBox>
                <asp:Button ID="btnViewPerf" runat="server" Text="View Performance"
                    OnClick="btnViewPerf_Click" CssClass="action-btn" />

                <div class="grid-container">
                    <asp:GridView ID="gridPerf" runat="server"></asp:GridView>
                </div>


                <label>Attendance (This Month):</label>
                <asp:Button ID="btnViewAtt" runat="server" Text="Load Attendance"
                    OnClick="btnViewAtt_Click" CssClass="action-btn" />

                <div class="grid-container">
                    <asp:GridView ID="gridAtt" runat="server"></asp:GridView>
                </div>


                <label>Payroll:</label>
                <asp:Button ID="btnViewPay" runat="server" Text="Last Month Payroll"
                    OnClick="btnViewPay_Click" CssClass="action-btn" />

                <label style="margin-top:15px;">Deductions Month (1–12):</label>
                <asp:TextBox ID="txtDedMonth" runat="server" CssClass="input-box" Width="100px"></asp:TextBox>
                <asp:Button ID="btnViewDed" runat="server" Text="View Deductions"
                    OnClick="btnViewDed_Click" CssClass="action-btn" />

                <div class="grid-container">
                    <asp:GridView ID="gridFinance" runat="server"></asp:GridView>
                </div>


                <asp:Button ID="btnLeaveStatus" runat="server"
                    Text="View Leave Status"
                    OnClick="btnLeaveStatus_Click"
                    CssClass="action-btn" />

                <div class="grid-container">
                    <asp:GridView ID="gridLeaveStatus" runat="server"></asp:GridView>
                </div>
            </div>

            <!-- ============ RIGHT COLUMN: APPLY FOR LEAVE ============ -->
            <div class="section-card">
                <div class="section-title">Apply for Leave</div>

                <label>Start Date:</label>
                <asp:TextBox ID="txtAnnStart" runat="server"
                    TextMode="Date" CssClass="input-box"></asp:TextBox>

                <label>End Date:</label>
                <asp:TextBox ID="txtAnnEnd" runat="server"
                    TextMode="Date" CssClass="input-box"></asp:TextBox>

                <label>Replacement Employee (Annual only):</label>
                <asp:TextBox ID="txtAnnRep" runat="server"
                    CssClass="input-box"></asp:TextBox>

                <asp:Button ID="btnSubAnnual" runat="server"
                    Text="Submit Annual Leave"
                    CssClass="action-btn"
                    OnClick="btnSubAnnual_Click" />
            </div>

        </div>

    </form>
</body>
</html>
