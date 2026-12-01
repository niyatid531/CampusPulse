using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.Script.Serialization;
using System.Web.UI;
using CampusPulse.DAL;

namespace CampusPulse.Admin
{
    public partial class AdminDashboard : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔒 Proper security check
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/UI/Login.aspx");
                return;
            }

            if (Session["Role"] == null ||
                !Session["Role"].ToString().Equals("Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/UI/Dashboard.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadData();
            }
        }

        private void LoadData()
        {
            try
            {
                var dal = new AnalyticsDAL();

                // ✅ Basic stats
                litStudents.Text = dal.GetTotalStudents().ToString();
                litComplaints.Text = dal.GetTotalComplaints().ToString();

                LoadComplaintStatusCounts();
                LoadCharts(dal);
                LoadSubjects(dal);
            }
            catch (Exception ex)
            {
                // ⚠ Helps debugging
                litStudents.Text = "Error";
                litComplaints.Text = "Error";
                litOpen.Text = "Error";
                litResolved.Text = "Error";

                // Optional: log error
                System.Diagnostics.Debug.WriteLine(ex.Message);
            }
        }

        // ✅ Clean separation of logic
        private void LoadComplaintStatusCounts()
        {
            using (SqlConnection con = DBConnection.GetConnection())
            {
                con.Open();

                SqlCommand oc = new SqlCommand(
                    "SELECT COUNT(*) FROM Complaints WHERE Status='Open'", con);

                SqlCommand rc = new SqlCommand(
                    "SELECT COUNT(*) FROM Complaints WHERE Status='Resolved'", con);

                litOpen.Text = oc.ExecuteScalar()?.ToString() ?? "0";
                litResolved.Text = rc.ExecuteScalar()?.ToString() ?? "0";
            }
        }

        private void LoadCharts(AnalyticsDAL dal)
        {
            // 📊 Complaints by Category
            DataTable cDt = dal.GetComplaintsByCategory();
            var cLabels = new List<string>();
            var cData = new List<int>();

            foreach (DataRow r in cDt.Rows)
            {
                cLabels.Add(r["Category"].ToString());
                cData.Add(Convert.ToInt32(r["Total"]));
            }

            // 😊 Mood distribution
            DataTable mDt = dal.GetMoodDistribution();
            var mLabels = new List<string>();
            var mData = new List<int>();

            foreach (DataRow r in mDt.Rows)
            {
                mLabels.Add(r["Mood"].ToString());
                mData.Add(Convert.ToInt32(r["Count"]));
            }

            var js = new JavaScriptSerializer();

            string script = $"loadAdminCharts(" +
                $"{js.Serialize(new { labels = cLabels, data = cData })}," +
                $"{js.Serialize(new { labels = mLabels, data = mData })});";

            ClientScript.RegisterStartupScript(this.GetType(), "charts", script, true);
        }

        private void LoadSubjects(AnalyticsDAL dal)
        {
            DataTable sDt = dal.GetTopStudySubjects();

            gvSubjects.DataSource = sDt;
            gvSubjects.DataBind();
        }
    }
}