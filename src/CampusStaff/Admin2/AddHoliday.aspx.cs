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
    public partial class AddHoliday : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void saveHolidayButton_Click(object sender, EventArgs e)
        {
            try
            {
                string holidayName = holidayNameBox.Text.Trim();
                string startText = startDateBox.Text.Trim();
                string endText = endDateBox.Text.Trim();

                if (string.IsNullOrEmpty(holidayName) ||string.IsNullOrEmpty(startText) || string.IsNullOrEmpty(endText))
                {
                    statusLabel.Text = "Please fill all fields.";
                    statusLabel.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                DateTime fromDate = DateTime.Parse(startText);
                DateTime toDate = DateTime.Parse(endText);


                string connStr = WebConfigurationManager .ConnectionStrings["DBCS"].ToString();
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("Add_Holiday", conn);
                    cmd.CommandType = System.Data.CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@holiday_name", holidayName);
                    cmd.Parameters.AddWithValue("@from_date", fromDate);
                    cmd.Parameters.AddWithValue("@to_date", toDate);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
                statusLabel.Text = "Holiday added successfully.";
                statusLabel.ForeColor = System.Drawing.Color.Green;
            }
            catch (Exception ex)
            {
                statusLabel.Text = "Error while adding holiday: " + ex.Message;
                statusLabel.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}