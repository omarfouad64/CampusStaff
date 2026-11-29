using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication2
{
    public partial class AcademicLogin : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void login(object sender, EventArgs e)
        {
            lblError.Text = string.Empty;

            int employeeID;
            if (!int.TryParse(txtEmployeeID.Text, out employeeID))
            {
                lblError.Text = "Employee ID must be a valid number.";
                return;
            }

            string password = txtPassword.Text;

            string connStr = ConfigurationManager.ConnectionStrings["DBCS"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sqlQuery = "SELECT dbo.EmployeeLoginValidation(@employee_ID, @password)";
                SqlCommand cmd = new SqlCommand(sqlQuery, conn);

                cmd.Parameters.AddWithValue("@employee_ID", employeeID);
                cmd.Parameters.AddWithValue("@password", password);

                try
                {
                    conn.Open();
                    object result = cmd.ExecuteScalar();

                    if (result != null && (bool)result == true)
                    {
                        Session["user_id"] = employeeID;
                        Session["user_type"] = "Academic";

                        Response.Redirect("AcHome.aspx");
                    }
                    else
                    {
                        lblError.Text = "Invalid ID or password. Access Denied.";
                    }
                }
                catch (Exception ex)
                {
                    lblError.Text = "Database error: " + ex.Message;
                }
            }
        }
    }
}
