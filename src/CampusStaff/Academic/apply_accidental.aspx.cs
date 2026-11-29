using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;

namespace WebApplication2
{
    public partial class apply_accidental : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button_Submit_Click(object sender, EventArgs e)
        {
            string connStr = WebConfigurationManager.ConnectionStrings["DBCS"].ToString();
            SqlConnection conn = new SqlConnection(connStr);

            try
            {
                int employeeID = int.Parse(TextBox_ID.Text);
                DateTime startDate = DateTime.Parse(TextBox_Start_Date.Text);
                DateTime endDate = DateTime.Parse(TextBox_End_Date.Text);

                SqlCommand cmd = new SqlCommand("Submit_Accidental", conn);
                cmd.CommandType = CommandType.StoredProcedure;


                cmd.Parameters.Add(new SqlParameter("@employee_ID", employeeID));
                cmd.Parameters.Add(new SqlParameter("@start_date", startDate));
                cmd.Parameters.Add(new SqlParameter("@end_date", endDate));

                conn.Open();
                cmd.ExecuteNonQuery();

                Label_Result.Text = "Accidental leave submitted successfully!";
                Label_Result.ForeColor = System.Drawing.Color.Green;
            }
            catch (Exception ex)
            {
                Label_Result.Text = "Error: " + ex.Message;
                Label_Result.ForeColor = System.Drawing.Color.Red;
            }
            finally
            {
                conn.Close();
            }
        }
    }
}
