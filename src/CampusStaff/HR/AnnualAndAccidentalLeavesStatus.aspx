<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="AnnualAndAccidentalLeavesStatus.aspx.cs"
    Inherits="Milestone3.HR.AnnualAndAccidentalLeavesStatus" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Pending Leave Requests</title>

    <style>
        :root {
            --bg-dark: #0a0a0a;
            --card-surface: #1c1c1c;
            --text-primary: #ffffff;
            --flag-gold: #ffc400;
            --flag-red: #d00000;
        }

        body {
            background: var(--bg-dark);
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 40px;
            color: var(--text-primary);
            display: flex;
            justify-content: center;
        }

        #form1 {
            width: 100%;
            max-width: 1100px;
        }

        h2 {
            color: var(--flag-gold);
            font-size: 2.2rem;
            text-align: center;
            margin-bottom: 15px;
            text-transform: uppercase;
            letter-spacing: 3px;
        }

        .card {
            background: var(--card-surface);
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.5);
            border: 1px solid #333;
        }

        .back-btn {
            background: #333;
            color: var(--flag-gold);
            padding: 8px 14px;
            border: 1px solid #555;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
            margin-bottom: 15px;
            text-transform: uppercase;
        }

        .back-btn:hover {
            background: #444;
            border-color: var(--flag-gold);
        }

        .status-label {
            font-size: 1rem;
            margin-top: 15px;
            font-weight: bold;
            display: block;
        }

        .process-button {
            background: var(--flag-red);
            color: white;
            border: none;
            padding: 6px 10px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        .process-button:hover {
            background: #a50000;
        }

        .grid-box {
            margin-top: 15px;
            overflow-x: auto;
            border-radius: 6px;
        }

    </style>
</head>

<body>
    <form id="form1" runat="server">

        <asp:Button ID="btnBack" runat="server"
            Text="← Back"
            PostBackUrl="~/HR/HRhome.aspx"
            CssClass="back-btn" />

        <div class="card">
            <h2>Annual & Accidental Leaves</h2>

            <p>These requests are pending your approval:</p>

            <div class="grid-box">
                <asp:GridView ID="PendingLeavesTable" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="request_ID"
                    OnRowCommand="PendingLeavesTable_RowCommand"
                    GridLines="None"
                    CellPadding="6"
                    ForeColor="White"
                    BackColor="#111">

                    <Columns>
                        <asp:BoundField DataField="request_ID" HeaderText="Request ID" />
                        <asp:BoundField DataField="emp_ID" HeaderText="Employee ID" />
                        <asp:BoundField DataField="start_date" HeaderText="Start" DataFormatString="{0:yyyy-MM-dd}" />
                        <asp:BoundField DataField="end_date" HeaderText="End" DataFormatString="{0:yyyy-MM-dd}" />
                        <asp:BoundField DataField="duration_days" HeaderText="Days" />
                        <asp:BoundField DataField="leave_type" HeaderText="Type" />

                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:Button ID="btnProcess" runat="server"
                                    Text="Process"
                                    CssClass="process-button"
                                    CommandName="ProcessLeave"
                                    CommandArgument='<%# Eval("request_ID") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>

            <asp:Label ID="ProcessingStatus" runat="server" CssClass="status-label"></asp:Label>

        </div>

    </form>
</body>
</html>
