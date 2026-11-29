using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication2
{
    public partial class special_accept_reject_annual_leave : System.Web.UI.Page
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
                int upperboardID = int.Parse(TextBox_UpperID.Text);
                int requestID = int.Parse(TextBox_RequestID.Text);
                int replacementID = int.Parse(TextBox_ReplacementID.Text);

                SqlCommand cmd = new SqlCommand("Upperboard_approve_annual", conn);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.Add(new SqlParameter("@request_ID", requestID));
                cmd.Parameters.Add(new SqlParameter("@Upperboard_ID", upperboardID));
                cmd.Parameters.Add(new SqlParameter("@replacement_ID", replacementID));

                conn.Open();
                cmd.ExecuteNonQuery();

                Label_Result.Text = "Annual leave approval processed successfully!";
                Label_Result.ForeColor = System.Drawing.Color.Green;

            }
            catch { }
        }
    }
}