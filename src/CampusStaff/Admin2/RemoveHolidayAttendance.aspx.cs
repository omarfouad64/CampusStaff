using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Milestone3.Admin2
{
    public partial class RemoveHolidayAttendance : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            this.UnobtrusiveValidationMode = System.Web.UI.UnobtrusiveValidationMode.None;
        }

        private readonly string cs =
            ConfigurationManager.ConnectionStrings["DBCS"].ConnectionString;

        protected void btnRemove_Click(object sender, EventArgs e)
        {
            try
            {
                using (var con = new SqlConnection(cs))
                {
                    con.Open();

                    using (var cmd = new SqlCommand("Remove_Holiday", con))
                    {
                        cmd.CommandType = System.Data.CommandType.StoredProcedure;

                        int rows = cmd.ExecuteNonQuery();

                        if (rows > 0)
                        {
                            lblMessage.Text = $"Holiday attendance removed ({rows} row(s)).";
                            lblMessage.ForeColor = System.Drawing.Color.Green;
                        }
                        else
                        {
                            lblMessage.Text = "No holiday attendance entries were removed.";
                            lblMessage.ForeColor = System.Drawing.Color.OrangeRed;
                        }
                    }
                }
            }
            catch
            {
                lblMessage.Text = "Failed to remove holiday attendance.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
