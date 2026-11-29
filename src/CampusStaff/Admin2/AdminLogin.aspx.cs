using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void login(object sender, EventArgs e)
        {
            string adminId = Username.Text.Trim();
            string pass = password.Text.Trim();

            const string correctId = "admin";
            const string correctPass = "admin123";

            if (adminId == correctId && pass == correctPass)
            {
                Session["AdminLoggedIn"] = true;
                Response.Redirect("Home.aspx");
            }
            else
            {
                Response.Write("<script>alert('Invalid ID or Password');</script>");
            }
        }

    }
}