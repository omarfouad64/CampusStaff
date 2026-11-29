using System;

namespace Milestone3.Admin2
{
    public partial class Home : System.Web.UI.Page
    {


        protected void btnInitiateAttendance_Click(object sender, EventArgs e)
        {
            Response.Redirect("InitiateAttendance.aspx");
        }


        protected void btnUpdateAttendance_Click(object sender, EventArgs e)
        {
            Response.Redirect("UpdateAttendance.aspx");
        }

        protected void btnViewYesterday_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewYesterdayAttendance.aspx");
        }

        protected void btnViewPerformance_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewAllPerformance.aspx");
        }

        protected void btnViewEmployees_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewEmployees.aspx");
        }

        protected void btnDeptCounts_Click(object sender, EventArgs e)
        {
            Response.Redirect("EmployeesPerDepartment.aspx");
        }



        protected void btnRemoveApproved_Click(object sender, EventArgs e)
        {
            Response.Redirect("RemoveApprovedLeaves.aspx");
        }

        protected void btnRemoveDayOff_Click(object sender, EventArgs e)
        {
            Response.Redirect("RemoveDayOff.aspx");
        }

        protected void btnRemoveHoliday_Click(object sender, EventArgs e)
        {
            Response.Redirect("RemoveHolidayAttendance.aspx");
        }

        protected void btnRejectedMedicals_Click(object sender, EventArgs e)
        {
            Response.Redirect("RejectedMedicalLeaves.aspx");
        }

        protected void btnAddHoliday_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddHoliday.aspx");
        }

        protected void btnReplace_Click(object sender, EventArgs e)
        {
            Response.Redirect("ReplaceEmployee.aspx");
        }

        protected void btnUpdateStatus_Click(object sender, EventArgs e)
        {
            Response.Redirect("UpdateEmploymentStatus.aspx");
        }

        protected void btnRemoveDeductions_Click(object sender, EventArgs e)
        {
            Response.Redirect("RemoveDeductions.aspx");
        }
    }
}
