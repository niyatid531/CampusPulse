using System;
using System.Collections.Generic;
using System.Data;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;
using CampusPulse.DAL;

// CampusPulse | Niyati Dhandhukia | SY IT A | Roll: 31010924015
namespace CampusPulse.UI
{
    public partial class StudyTracker : Page
    {
        private StudyDAL dal = new StudyDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) { Response.Redirect("~/UI/Login.aspx"); return; }
            
            if (!IsPostBack)
            {
                txtDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
                BindGrid();
                LoadChart();
            }
        }

        private void BindGrid()
        {
            int uid = (int)Session["UserID"];
            DataTable dt = dal.GetStudyByUser(uid);
            gvStudy.DataSource = dt;
            gvStudy.DataBind();
        }

        private void LoadChart()
        {
            int uid = (int)Session["UserID"];
            DataTable dt = dal.GetSubjectSummary(uid);
            var labels = new List<string>();
            var data = new List<decimal>();
            foreach (DataRow r in dt.Rows)
            {
                labels.Add(r["Subject"].ToString());
                data.Add(Convert.ToDecimal(r["TotalHours"]));
            }
            string json = new JavaScriptSerializer().Serialize(new { labels, data });
            ClientScript.RegisterStartupScript(GetType(), "chart", $"loadSubjectChart({json});", true);
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            int uid = (int)Session["UserID"];
            bool ok = dal.AddStudy(uid, txtSubject.Text.Trim(),
                decimal.Parse(txtHours.Text.Trim()),
                DateTime.Parse(txtDate.Text));
            if (ok)
            {
                lblMsg.Text = "<div class='cp-alert cp-alert-success'>✅ Study session logged successfully!</div>";
                lblMsg.Visible = true;
                txtSubject.Text = "";
                txtHours.Text = "";
                txtDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
                BindGrid();
                LoadChart();
            }
        }

        protected void gvStudy_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteRow")
            {
                int idx = Convert.ToInt32(e.CommandArgument);
                int id = Convert.ToInt32(gvStudy.DataKeys[idx].Value);
                dal.DeleteStudy(id, (int)Session["UserID"]);
                lblMsg.Text = "<div class='cp-alert cp-alert-info'>🗑 Entry deleted.</div>";
                lblMsg.Visible = true;
                BindGrid();
                LoadChart();
            }
        }
    }
}
