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
    public partial class special_apply_reject_leave : System.Web.UI.Page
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
                int upperID = int.Parse(TextBox_UpperID.Text);
                int requestID = int.Parse(TextBox_RequestID.Text);

                SqlCommand cmd = new SqlCommand("Upperboard_approve_unpaids", conn);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.Add(new SqlParameter("@request_ID", requestID));
                cmd.Parameters.Add(new SqlParameter("@Upperboard_ID", upperID));

                conn.Open();
                cmd.ExecuteNonQuery();

                Label_Result.Text = "Unpaid leave approval processed successfully!";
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