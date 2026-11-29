using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Milestone3.Admin2
{
    public partial class ReplaceEmployee : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            this.UnobtrusiveValidationMode = System.Web.UI.UnobtrusiveValidationMode.None;
        }

        private readonly string cs =
            ConfigurationManager.ConnectionStrings["DBCS"].ConnectionString;

        protected void btnReplace_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtEmp1.Text) ||
                string.IsNullOrWhiteSpace(txtEmp2.Text) ||
                string.IsNullOrWhiteSpace(txtFrom.Text) ||
                string.IsNullOrWhiteSpace(txtTo.Text))
            {
                lblMessage.Text = "All fields are required.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            if (!int.TryParse(txtEmp1.Text, out int emp1) ||
                !int.TryParse(txtEmp2.Text, out int emp2))
            {
                lblMessage.Text = "Employee IDs must be valid numbers.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            if (!DateTime.TryParse(txtFrom.Text, out DateTime fromDate) ||
                !DateTime.TryParse(txtTo.Text, out DateTime toDate))
            {
                lblMessage.Text = "Dates must be valid.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            try
            {
                using (var con = new SqlConnection(cs))
                {
                    con.Open();

                    using (var check = new SqlCommand(
                        "SELECT COUNT(*) FROM Employee WHERE employee_ID = @id", con))
                    {
                        check.Parameters.AddWithValue("@id", emp1);
                        int e1 = (int)check.ExecuteScalar();

                        check.Parameters.Clear();
                        check.Parameters.AddWithValue("@id", emp2);
                        int e2 = (int)check.ExecuteScalar();

                        if (e1 == 0 || e2 == 0)
                        {
                            lblMessage.Text = "One or both employee IDs do not exist.";
                            lblMessage.ForeColor = System.Drawing.Color.Red;
                            return;
                        }
                    }

                    using (var cmd = new SqlCommand("Replace_employee", con))
                    {
                        cmd.CommandType = System.Data.CommandType.StoredProcedure;

                        cmd.Parameters.AddWithValue("@Emp1_ID", emp1);
                        cmd.Parameters.AddWithValue("@Emp2_ID", emp2);
                        cmd.Parameters.AddWithValue("@from_date", fromDate);
                        cmd.Parameters.AddWithValue("@to_date", toDate);

                        int rows = cmd.ExecuteNonQuery();

                        if (rows > 0)
                        {
                            lblMessage.Text = "Replacement saved.";
                            lblMessage.ForeColor = System.Drawing.Color.Green;
                        }
                        else
                        {
                            lblMessage.Text = "No replacement was saved.";
                            lblMessage.ForeColor = System.Drawing.Color.OrangeRed;
                        }
                    }
                }
            }
            catch
            {
                lblMessage.Text = "Failed to save replacement.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
