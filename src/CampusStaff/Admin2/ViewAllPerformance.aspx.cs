using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Milestone3.Admin2
{
    public partial class ViewAllPerformance : System.Web.UI.Page
    {
        private readonly string cs =
            ConfigurationManager.ConnectionStrings["DBCS"].ConnectionString;

        protected void btnLoad_Click(object sender, EventArgs e)
        {
            try
            {
                using (var con = new SqlConnection(cs))
                using (var cmd = new SqlCommand("SELECT * FROM allPerformance", con))
                using (var da = new SqlDataAdapter(cmd))
                {
                    var dt = new DataTable();
                    da.Fill(dt);

                    gvPerformance.DataSource = dt;
                    gvPerformance.DataBind();

                    if (dt.Rows.Count == 0)
                    {
                        lblMessage.Text = "No records.";
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                    }
                    else
                    {
                        lblMessage.Text = "Loaded " + dt.Rows.Count + " record(s).";
                        lblMessage.ForeColor = System.Drawing.Color.Green;
                    }
                }
            }
            catch
            {
                lblMessage.Text = "Failed to load performance data.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
