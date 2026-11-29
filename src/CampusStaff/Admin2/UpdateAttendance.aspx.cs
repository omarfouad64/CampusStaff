using System;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Web.Configuration;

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
                if (!int.TryParse(empIdBox.Text, out int employeeId) || employeeId < 1)
                    throw new FormatException("Enter a positive employee ID.");

                object checkIn = ReadTime(checkInBox.Text);
                object checkOut = ReadTime(checkOutBox.Text);
                string connStr = WebConfigurationManager.ConnectionStrings["DBCS"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                using (SqlCommand cmd = new SqlCommand("Update_Attendance", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Employee_id", SqlDbType.Int).Value = employeeId;
                    cmd.Parameters.Add("@check_in_time", SqlDbType.Time).Value = checkIn;
                    cmd.Parameters.Add("@check_out_time", SqlDbType.Time).Value = checkOut;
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

        private static object ReadTime(string input)
        {
            string value = input.Trim();
            if (value.Length == 0)
                return DBNull.Value;

            if (TimeSpan.TryParseExact(value, @"h\:mm", CultureInfo.InvariantCulture, out TimeSpan time))
                return time;

            throw new FormatException("Enter times as HH:MM or leave the field empty.");
        }
    }
}
