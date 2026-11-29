using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;

namespace WebApplication2
{
    public partial class evaluate_employee : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void apply(object sender, EventArgs e)
        {
            string connStr = WebConfigurationManager.ConnectionStrings["DBCS"].ToString();
            SqlConnection conn = new SqlConnection(connStr);

            try
            {
                int employeeID = int.Parse(TextBox_EmpID.Text);
                int rating = int.Parse(TextBox_Rating.Text);
                string comment = TextBox_Comment.Text.ToString();
                string semester = TextBox_Semester.Text.ToString();

                SqlCommand cmd = new SqlCommand("Dean_andHR_Evaluation", conn);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.Add(new SqlParameter("@employee_ID", employeeID));
                cmd.Parameters.Add(new SqlParameter("@rating", rating));
                cmd.Parameters.Add(new SqlParameter("@comment", comment));
                cmd.Parameters.Add(new SqlParameter("@semester", semester));

                conn.Open();
                cmd.ExecuteNonQuery();

                Label_Result.Text = "Employee evaluated successfully!";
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
