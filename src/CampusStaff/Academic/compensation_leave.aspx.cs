using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;
using System.Web.UI;

namespace WebApplication2
{
    public partial class compensation_leave : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Apply(object sender, EventArgs e)
        {
            string connStr = WebConfigurationManager.ConnectionStrings["DBCS"].ToString();
            SqlConnection conn = new SqlConnection(connStr);

            try
            {
                int employeeID = int.Parse(TextBox_EmpID.Text);
                DateTime compensationDate = DateTime.Parse(TextBox_CompDate.Text);
                string reason = TextBox_Reason.Text.ToString();
                DateTime originalWorkday = DateTime.Parse(TextBox_OrigWorkDate.Text);
                int replacementEmp = int.Parse(TextBox_Replacement.Text);

                SqlCommand cmd = new SqlCommand("Submit_compensation", conn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add(new SqlParameter("@employee_ID", employeeID));
                cmd.Parameters.Add(new SqlParameter("@compensation_date", compensationDate));
                cmd.Parameters.Add(new SqlParameter("@reason", reason));
                cmd.Parameters.Add(new SqlParameter("@date_of_original_workday", originalWorkday));
                cmd.Parameters.Add(new SqlParameter("@rep_emp_id", replacementEmp));


                conn.Open();
                cmd.ExecuteNonQuery();

                Label_Result.Text = "Compensation leave submitted successfully!";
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
