using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;
using System.Web.UI.WebControls;

namespace WebApplication2
{
    public partial class Academicp1 : System.Web.UI.Page
    {
        string connStr = WebConfigurationManager.ConnectionStrings["DBCS"].ToString();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!(Session["user_id"] is int))
                Response.Redirect("AcademicLogin.aspx");
        }

        private void BindGrid(string query, GridView grid, params SqlParameter[] filters)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.Add("@employee_ID", SqlDbType.Int).Value = (int)Session["user_id"];
                cmd.Parameters.AddRange(filters);
                conn.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    grid.DataSource = reader;
                    grid.DataBind();
                }
            }
        }

        private void RunProc(string procName, Action<SqlCommand> paramsAction)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand(procName, conn);
                cmd.CommandType = CommandType.StoredProcedure;
                if (paramsAction != null) paramsAction(cmd);

                try
                {
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    lblMsg.Text = "Action completed successfully.";
                    lblMsg.ForeColor = System.Drawing.Color.Green;
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Error: " + ex.Message;
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
        }

        protected void btnViewPerf_Click(object sender, EventArgs e)
        {
            string semester = txtPerfSem.Text.Trim();
            if (semester.Length != 3)
            {
                lblMsg.Text = "Enter a three-character semester such as W25.";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }
            lblMsg.Text = string.Empty;
            BindGrid("SELECT * FROM dbo.MyPerformance(@employee_ID, @semester)", gridPerf,
                new SqlParameter("@semester", SqlDbType.Char, 3) { Value = semester });
        }

        protected void btnViewAtt_Click(object sender, EventArgs e)
        {
            BindGrid("SELECT * FROM dbo.MyAttendance(@employee_ID)", gridAtt);
        }

        protected void btnViewPay_Click(object sender, EventArgs e)
        {
            BindGrid("SELECT * FROM dbo.Last_month_payroll(@employee_ID)", gridFinance);
        }

        protected void btnViewDed_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(txtDedMonth.Text, out int month) || month < 1 || month > 12)
            {
                lblMsg.Text = "Enter a month from 1 to 12.";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }
            lblMsg.Text = string.Empty;
            BindGrid("SELECT * FROM dbo.Deductions_Attendance(@employee_ID, @month)", gridFinance,
                new SqlParameter("@month", SqlDbType.Int) { Value = month });
        }

        protected void btnLeaveStatus_Click(object sender, EventArgs e)
        {
            BindGrid("SELECT * FROM dbo.Status_leaves(@employee_ID)", gridLeaveStatus);
        }

        protected void btnSubAnnual_Click(object sender, EventArgs e)
        {
            RunProc("Submit_annual", cmd => {
                cmd.Parameters.AddWithValue("@employee_ID", Session["user_id"]);
                cmd.Parameters.AddWithValue("@replacement_emp", txtAnnRep.Text);
                cmd.Parameters.AddWithValue("@start_date", txtAnnStart.Text);
                cmd.Parameters.AddWithValue("@end_date", txtAnnEnd.Text);
            });
        }
    }
}
