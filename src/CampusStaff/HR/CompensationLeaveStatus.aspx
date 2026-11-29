<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="CompensationLeaveStatus.aspx.cs"
    Inherits="Milestone3.HR.CompensationLeaveStatus" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Compensation Leave Requests</title>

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

        #CompensationForm {
            width: 100%;
            max-width: 1100px;
        }

        h2 {
            color: var(--flag-gold);
            font-size: 2.1rem;
            text-align: center;
            text-transform: uppercase;
            letter-spacing: 3px;
            margin-bottom: 20px;
        }

        .card {
            background: var(--card-surface);
            border: 1px solid #333;
            border-radius: 10px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, .55);
            padding: 25px;
        }

        .back-btn {
            background: #333;
            color: var(--flag-gold);
            padding: 8px 14px;
            border-radius: 6px;
            border: 1px solid #555;
            cursor: pointer;
            font-weight: bold;
            text-transform: uppercase;
            margin-bottom: 15px;
        }

        .back-btn:hover {
            background: #444;
            border-color: var(--flag-gold);
        }

        .grid-box {
            margin-top: 15px;
            overflow-x: auto;
        }

        .process-btn {
            background: var(--flag-red);
            color: #fff;
            border: none;
            padding: 6px 11px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        .process-btn:hover {
            background: #a50000;
        }

        .status-label {
            margin-top: 15px;
            font-weight: bold;
            display: block;
        }
    </style>

</head>

<body>
    <form id="CompensationForm" runat="server">

        <asp:Button ID="btnBack" runat="server"
            Text="← Back"
            PostBackUrl="~/HR/HRhome.aspx"
            CssClass="back-btn" />

        <div class="card">

            <h2>Compensation Leave Requests</h2>

            <p>List of Compensation leaves pending HR approval:</p>

            <div class="grid-box">
                <asp:GridView ID="CompensationLeavesTable"
                    runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="request_ID"
                    OnRowCommand="CompensationLeavesTable_RowCommand"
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

                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:Button ID="btnProcess" runat="server"
                                    Text="Process"
                                    CssClass="process-btn"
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
