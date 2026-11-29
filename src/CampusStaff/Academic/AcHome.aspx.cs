using System;
using System.Web.UI;

namespace Milestone3.Academic
{
    public partial class AcHome : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnAccidental_Click(object sender, EventArgs e)
        {
            Response.Redirect("/Academic/apply_accidental.aspx");
        }

        protected void btnMedical_Click(object sender, EventArgs e)
        {
            Response.Redirect("/Academic/apply_medical_leave.aspx");
        }

        protected void btnUnpaid_Click(object sender, EventArgs e)
        {
            Response.Redirect("/Academic/apply_unpaid_leave.aspx");
        }

        protected void btnCompensation_Click(object sender, EventArgs e)
        {
            Response.Redirect("/Academic/compensation_leave.aspx");
        }

        protected void btnEvaluate_Click(object sender, EventArgs e)
        {
            Response.Redirect("/Academic/evaluate_employee.aspx");
        }

        protected void btnAcademicp1_Click(object sender, EventArgs e)
        {
            Response.Redirect("/Academic/Academicp1.aspx");
        }

        protected void btnSpecial_Click(object sender, EventArgs e)
        {
            Response.Redirect("/Academic/special_apply_reject_leave.aspx");
        }
    }
}
