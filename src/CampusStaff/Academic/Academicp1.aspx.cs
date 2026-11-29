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
        }

        private void BindGrid(string query, GridView grid)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                conn.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                grid.DataSource = rdr;
                grid.DataBind();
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
            string q = $"SELECT * FROM dbo.MyPerformance({Session["user_id"]}, '{txtPerfSem.Text}')";
            BindGrid(q, gridPerf);
        }

        protected void btnViewAtt_Click(object sender, EventArgs e)
        {
            string q = $"SELECT * FROM dbo.MyAttendance({Session["user_id"]})";
            BindGrid(q, gridAtt);
        }

        protected void btnViewPay_Click(object sender, EventArgs e)
        {
            string q = $"SELECT * FROM dbo.Last_month_payroll({Session["user_id"]})";
            BindGrid(q, gridFinance);
        }

        protected void btnViewDed_Click(object sender, EventArgs e)
        {
            string q = $"SELECT * FROM dbo.Deductions_Attendance({Session["user_id"]}, {txtDedMonth.Text})";
            BindGrid(q, gridFinance);
        }

        protected void btnLeaveStatus_Click(object sender, EventArgs e)
        {
            string q = $"SELECT * FROM dbo.Status_leaves({Session["user_id"]})";
            BindGrid(q, gridLeaveStatus);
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