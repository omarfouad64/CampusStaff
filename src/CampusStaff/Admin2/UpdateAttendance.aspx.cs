using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class UpdateAttendance : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void saveAttendanceBtn_Click(object sender, EventArgs e)
        {
            try
            {
                int employeeId = int.Parse(empIdBox.Text.Trim());
                string checkInText = checkInBox.Text.Trim();
                string checkOutText = checkOutBox.Text.Trim();

                string connStr = WebConfigurationManager.ConnectionStrings["DBCS"] .ToString();
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("Update_Attendance", conn);
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Employee_id", employeeId);
                    cmd.Parameters.AddWithValue("@check_in", checkInText);
                    cmd.Parameters.AddWithValue("@check_out", checkOutText);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                feedbackLabel.Text = "Attendance updated successfully.";
                feedbackLabel.ForeColor = System.Drawing.Color.Green;
            }
            catch (Exception ex)
            {
                feedbackLabel.Text = "Error while updating attendance: " + ex.Message;
                feedbackLabel.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}