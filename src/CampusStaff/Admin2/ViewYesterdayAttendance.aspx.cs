using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Milestone3.Admin2
{
    public partial class ViewYesterdayAttendance : System.Web.UI.Page
    {
        private readonly string cs =
            ConfigurationManager.ConnectionStrings["DBCS"].ConnectionString;

        protected void btnLoadYesterday_Click(object sender, EventArgs e)
        {
            LoadData("SELECT * FROM allEmployeeAttendance");
        }

        protected void btnLoadAll_Click(object sender, EventArgs e)
        {

            LoadData("SELECT * FROM Attendance");
        }

        private void LoadData(string query)
        {
            using (var con = new SqlConnection(cs))
            using (var cmd = new SqlCommand(query, con))
            using (var da = new SqlDataAdapter(cmd))
            {
                var dt = new DataTable();
                da.Fill(dt);

                gvAttendance.DataSource = dt;
                gvAttendance.DataBind();

                lblMessage.Text = dt.Rows.Count == 0
                    ? "No attendance records found."
                    : "Loaded " + dt.Rows.Count + " record(s).";


                lblMessage.ForeColor = dt.Rows.Count == 0 ? System.Drawing.Color.Red: System.Drawing.Color.Green;
            }
        }
    }
}
