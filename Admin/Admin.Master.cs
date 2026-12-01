using System;
using System.Web.UI;

// CampusPulse | Niyati Dhandhukia | SY IT A | Roll: 31010924015
namespace CampusPulse
{
    public partial class AdminMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) { Response.Redirect("~/UI/Login.aspx"); return; }
            if (Session["Role"]?.ToString() != "Admin") { Response.Redirect("~/UI/Dashboard.aspx"); return; }

            string path = Request.Url.AbsolutePath.ToLower();

            if (path.Contains("admindashboard"))    { lnkAdminDash.Attributes["class"] = "active"; sbAdminDash.Attributes["class"] = "cp-sidebar-link active"; }
            else if (path.Contains("managecomplaints")) { lnkManageComplaints.Attributes["class"] = "active"; sbManageComplaints.Attributes["class"] = "cp-sidebar-link active"; }
            else if (path.Contains("systemanalytics"))  { lnkSysAnalytics.Attributes["class"] = "active"; sbSysAnalytics.Attributes["class"] = "cp-sidebar-link active"; }

            foreach (var id in new[] { "sbAdminDash", "sbManageComplaints", "sbSysAnalytics" })
            {
                var ctrl = FindControl(id) as System.Web.UI.HtmlControls.HtmlAnchor;
                if (ctrl != null && string.IsNullOrEmpty(ctrl.Attributes["class"]))
                    ctrl.Attributes["class"] = "cp-sidebar-link";
            }
        }
    }
}
