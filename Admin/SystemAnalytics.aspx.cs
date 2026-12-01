using System.Configuration;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;
using CampusPulse.DAL;

// CampusPulse | Niyati Dhandhukia | SY IT A | Roll: 31010924015
namespace CampusPulse.Admin
{
    public partial class SystemAnalytics : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) { Response.Redirect("~/UI/Login.aspx"); return; }
            if (Session["Role"]?.ToString() != "Admin") { Response.Redirect("~/UI/Dashboard.aspx"); return; }
            if (!IsPostBack) LoadData();
        }

        private void LoadData()
        {
            var dal = new AnalyticsDAL();
            litStudents.Text = dal.GetTotalStudents().ToString();

            using (SqlConnection con = DBConnection.GetConnection())
            {
                con.Open();
                litJournals.Text = new SqlCommand("SELECT COUNT(*) FROM JournalEntries", con).ExecuteScalar().ToString();
                litStudySessions.Text = new SqlCommand("SELECT COUNT(*) FROM StudyTracker", con).ExecuteScalar().ToString();
                litHabitLogs.Text = new SqlCommand("SELECT COUNT(*) FROM Habits", con).ExecuteScalar().ToString();
            }

            DataTable mDt = dal.GetMoodDistribution();
            var mLabels = new List<string>(); var mData = new List<int>();
            foreach (DataRow r in mDt.Rows) { mLabels.Add(r["Mood"].ToString()); mData.Add(Convert.ToInt32(r["Count"])); }

            DataTable cDt = dal.GetComplaintsByCategory();
            var cLabels = new List<string>(); var cData = new List<int>();
            foreach (DataRow r in cDt.Rows) { cLabels.Add(r["Category"].ToString()); cData.Add(Convert.ToInt32(r["Total"])); }

            var js = new JavaScriptSerializer();
            ClientScript.RegisterStartupScript(GetType(), "charts",
                $"loadSysCharts({js.Serialize(new { labels = mLabels, data = mData })},{js.Serialize(new { labels = cLabels, data = cData })});", true);

            DataTable sDt = dal.GetTopStudySubjects();
            gvSubjects.DataSource = sDt;
            gvSubjects.DataBind();
        }
    }
}
