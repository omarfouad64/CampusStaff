using System;
using System.Web.UI;

namespace Milestone3
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnHR_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/HR/HRlogin.aspx");
        }

        protected void btnAdmin_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin2/AdminLogin.aspx");
        }

        protected void btnAcademic_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Academic/AcademicLogin.aspx");
        }
    }
}
