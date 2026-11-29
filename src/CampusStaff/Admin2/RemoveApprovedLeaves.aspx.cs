using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Milestone3.Admin2
{
    public partial class RemoveApprovedLeaves : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            this.UnobtrusiveValidationMode = System.Web.UI.UnobtrusiveValidationMode.None;
        }

        private readonly string cs =
            ConfigurationManager.ConnectionStrings["DBCS"].ConnectionString;

        protected void btnRemove_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtEmpId.Text))
            {
                lblMessage.Text = "Employee ID must be entered.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            if (!int.TryParse(txtEmpId.Text, out int empId))
            {
                lblMessage.Text = "Employee ID must be a valid number.";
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
                        check.Parameters.AddWithValue("@id", empId);
                        int exists = (int)check.ExecuteScalar();

                        if (exists == 0)
                        {
                            lblMessage.Text = "No employee with this ID exists.";
                            lblMessage.ForeColor = System.Drawing.Color.Red;
                            return;
                        }
                    }

                    using (var cmd = new SqlCommand("Remove_Approved_Leaves", con))
                    {
                        cmd.CommandType = System.Data.CommandType.StoredProcedure;
                        cmd.Parameters.AddWithValue("@Employee_id", empId);

                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            lblMessage.Text = $"Attendance entries removed ({rowsAffected} row(s)).";
                            lblMessage.ForeColor = System.Drawing.Color.Green;
                        }
                        else
                        {
                            lblMessage.Text = "No attendance entries were removed for this employee.";
                            lblMessage.ForeColor = System.Drawing.Color.OrangeRed;
                        }
                    }
                }
            }
            catch (Exception)
            {
                lblMessage.Text = "An unexpected error occurred.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
