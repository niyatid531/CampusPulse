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
    public partial class Dashboard : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) { Response.Redirect("~/UI/Login.aspx"); return; }
            if (!IsPostBack)
            {
                int uid = (int)Session["UserID"];
                string name = Session["FullName"]?.ToString() ?? "Student";

                // litInitial and litNavName are handled by Site.Master — DO NOT set here
                litGreetName.Text = name.Split(' ')[0];
                litDate.Text = DateTime.Now.ToString("dddd, dd MMMM yyyy");
                int hour = DateTime.Now.Hour;
                litGreeting.Text = hour < 12 ? "morning" : hour < 17 ? "afternoon" : "evening";

                StudyDAL studyDal = new StudyDAL();
                HabitDAL habitDal = new HabitDAL();
                JournalDAL journalDal = new JournalDAL();
                AnalyticsDAL analyticsDal = new AnalyticsDAL();

                litStudyHrs.Text = studyDal.GetTotalHours(uid).ToString("0.0");
                litHabits.Text = habitDal.GetHabitCount(uid).ToString();
                litJournals.Text = journalDal.GetJournalCount(uid).ToString();
                int score = analyticsDal.GetProductivityScore(uid);
                litScore.Text = score + "%";

                LoadStudyChart(uid, studyDal);
                LoadMoodChart(uid, journalDal);
                LoadHabitChart(uid, habitDal);
                LoadProductivityChart(score);
            }
        }

        private void LoadStudyChart(int uid, StudyDAL dal)
        {
            DataTable dt = dal.GetSubjectSummary(uid);
            var labels = new List<string>();
            var data = new List<decimal>();
            foreach (DataRow r in dt.Rows)
            {
                labels.Add(r["Subject"].ToString());
                data.Add(Convert.ToDecimal(r["TotalHours"]));
            }
            string json = new JavaScriptSerializer().Serialize(new { labels, data });
            ClientScript.RegisterStartupScript(GetType(), "studyChart", $"loadStudyChart({json});", true);
        }

        private void LoadMoodChart(int uid, JournalDAL dal)
        {
            DataTable dt = dal.GetMoodTrend(uid);
            var labels = new List<string>();
            var data = new List<int>();
            foreach (DataRow r in dt.Rows)
            {
                labels.Add(r["EntryDay"].ToString());
                data.Add(Convert.ToInt32(r["MoodScore"]));
            }
            string json = new JavaScriptSerializer().Serialize(new { labels, data });
            ClientScript.RegisterStartupScript(GetType(), "moodChart", $"loadMoodChart({json});", true);
        }

        private void LoadHabitChart(int uid, HabitDAL dal)
        {
            DataTable dt = dal.GetLast7Days(uid);
            var labels = new List<string>();
            var data = new List<decimal>();
            foreach (DataRow r in dt.Rows)
            {
                labels.Add(Convert.ToDateTime(r["HabitDate"]).ToString("dd-MM"));
                data.Add(Convert.ToDecimal(r["StudyHours"]));
            }
            string json = new JavaScriptSerializer().Serialize(new { labels, data });
            ClientScript.RegisterStartupScript(GetType(), "habitChart", $"loadHabitChart({json});", true);
        }

        private void LoadProductivityChart(int score)
        {
            ClientScript.RegisterStartupScript(GetType(), "productivityChart",
                $"loadProductivityChart({score});", true);
        }
    }
}
