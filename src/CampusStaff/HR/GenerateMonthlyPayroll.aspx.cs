using System;
using System.Drawing;
using System.Web.UI.WebControls;

namespace Milestone3.HR
{
    public partial class GenerateMonthlyPayroll : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnGeneratePayroll_Click(object sender, EventArgs e)
        {
            Label StatusLabel = Status;

            if (!int.TryParse(TMonth.Text, out int month) || month < 1 || month > 12)
            {
                StatusLabel.Text = "Invalid Month (1-12)";
                StatusLabel.ForeColor = Color.Red;
                return;
            }

            if (!int.TryParse(TYear.Text, out int year) || year < 1 || year > 9999)
            {
                StatusLabel.Text = "Invalid Year";
                StatusLabel.ForeColor = Color.Red;
                return;
            }


            StatusLabel.Text = $"Payroll generation for {GetMonthName(month)} {year} is unavailable in this demo.";
            StatusLabel.ForeColor = Color.Orange;
            StatusLabel.Font.Bold = true;
            StatusLabel.Font.Size = FontUnit.Large;

            TMonth.Text = "";
            TYear.Text = "";
        }

        private string GetMonthName(int month)
        {
            string[] months = { "", "January", "February", "March", "April", "May", "June",
                              "July", "August", "September", "October", "November", "December" };
            return months[month];
        }
    }
}
