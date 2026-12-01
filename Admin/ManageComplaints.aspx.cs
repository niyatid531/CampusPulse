using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using CampusPulse.DAL;

// CampusPulse | Niyati Dhandhukia | SY IT A | Roll: 31010924015
namespace CampusPulse.Admin
{
    public partial class ManageComplaints : Page
    {
        private ComplaintDAL dal = new ComplaintDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) { Response.Redirect("~/UI/Login.aspx"); return; }
            if (Session["Role"]?.ToString() != "Admin") { Response.Redirect("~/UI/Dashboard.aspx"); return; }
            if (!IsPostBack) BindGrid();
        }

        private void BindGrid()
        {
            string statusFilter = ddlFilter.SelectedValue;
            using (SqlConnection con = DBConnection.GetConnection())
            {
                string sql = @"SELECT c.ComplaintID, c.Subject, c.Description,
                               c.Status, c.CreatedOn, u.FullName AS StudentName
                               FROM Complaints c JOIN Users u ON c.UserID=u.UserID WHERE 1=1";
                if (!string.IsNullOrEmpty(statusFilter)) sql += " AND c.Status=@s";
                sql += " ORDER BY c.CreatedOn DESC";

                SqlCommand cmd = new SqlCommand(sql, con);
                if (!string.IsNullOrEmpty(statusFilter))
                    cmd.Parameters.AddWithValue("@s", statusFilter);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvComplaints.DataSource = dt;
                gvComplaints.DataBind();
            }
        }

        protected void ddlFilter_Changed(object sender, EventArgs e)
        { gvComplaints.PageIndex = 0; BindGrid(); }

        protected void gvComplaints_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id     = Convert.ToInt32(e.CommandArgument);
            string status = e.CommandName == "SetResolved" ? "Resolved" : "In Progress";
            dal.UpdateStatus(id, status);
            lblMsg.Text    = $"<div class='cp-alert cp-alert-success'>✅ Updated to <strong>{status}</strong>.</div>";
            lblMsg.Visible = true;
            BindGrid();
        }

        protected void gvComplaints_PageIndexChanging(object sender, GridViewPageEventArgs e)
        { gvComplaints.PageIndex = e.NewPageIndex; BindGrid(); }

        protected string GetStatusBadge(string status)
        {
            switch (status)
            {
                case "Resolved":    return "cp-badge-green";
                case "In Progress": return "cp-badge-indigo";
                default:            return "cp-badge-yellow";
            }
        }
    }
}
