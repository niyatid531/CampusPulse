using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using CampusPulse.DAL;

// CampusPulse | Niyati Dhandhukia | SY IT A | Roll: 31010924015
namespace CampusPulse.UI
{
    public partial class Complaints : Page
    {
        private readonly ComplaintDAL dal = new ComplaintDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            Response.ContentEncoding = System.Text.Encoding.UTF8;
            Response.Charset = "utf-8";
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/UI/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindGrid();
                LoadStats();
                Page.DataBind(); // ⭐ THIS IS THE FINAL FIX
            }
        }

        private void BindGrid()
        {
            int uid = (int)Session["UserID"];
            gvComplaints.DataSource = dal.GetComplaintsByUser(uid);
            gvComplaints.DataBind();
        }

        private void LoadStats()
        {
            int uid = (int)Session["UserID"];
            DataTable dt = dal.GetComplaintsByUser(uid);
            int total = dt.Rows.Count, resolved = 0, open = 0;
            foreach (DataRow r in dt.Rows)
            {
                if (r["Status"].ToString() == "Resolved") resolved++;
                else open++;
            }
            litTotal.Text    = total.ToString();
            litResolved.Text = resolved.ToString();
            litOpen.Text     = open.ToString();
        }

        protected void BtnSubmit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            int uid  = (int)Session["UserID"];
            bool ok  = dal.AddComplaint(uid, txtSubject.Text.Trim(), txtDesc.Text.Trim());
            if (ok)
            {
                lblMsg.Text    = "<div class='cp-alert cp-alert-success'>✅ Complaint submitted!</div>";
                lblMsg.Visible = true;
                txtSubject.Text = txtDesc.Text = "";
                BindGrid(); LoadStats();
            }
        }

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
