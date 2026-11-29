using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Milestone3.HR
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void login(object sender, EventArgs e)
        {
            LoginError.Text = "";

            if (!int.TryParse(HRID.Text.Trim(), out int employeeID))
            {
                LoginError.Text = "Enter a valid ID";
                return;
            }

            string password = HREmpPassword.Text.Trim();
            string connStr = ConfigurationManager.ConnectionStrings["DBCS"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"SELECT COUNT(*) FROM Employee
                                 WHERE employee_id = @id
                                   AND password = @pass
                                   AND dept_name = 'HR'";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@id", employeeID);
                    cmd.Parameters.AddWithValue("@pass", password);

                    conn.Open();
                    int count = (int)cmd.ExecuteScalar();

                    if (count > 0)
                    {
                        Session["UserID"] = employeeID;
                        Session["IsHR"] = true;
                        Response.Redirect("HRhome.aspx");
                    }
                    else
                    {
                        LoginError.Text = "Wrong HR ID or Password!";
                    }
                }
            }
        }
    }
}
