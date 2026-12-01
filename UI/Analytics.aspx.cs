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
    public partial class Analytics : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) { Response.Redirect("~/UI/Login.aspx"); return; }
            
            if (!IsPostBack)
            {
                int uid = (int)Session["UserID"];
                var studyDal = new StudyDAL();
                var habitDal = new HabitDAL();
                var journalDal = new JournalDAL();
                var analyticsDal = new AnalyticsDAL();

                int score = analyticsDal.GetProductivityScore(uid);
                decimal totalStudy = studyDal.GetTotalHours(uid);
                int habitCount = habitDal.GetHabitCount(uid);
                int journalCount = journalDal.GetJournalCount(uid);

                litProd.Text = score + "%";
                litStudy.Text = totalStudy.ToString("0.0");
                litHabits.Text = habitCount.ToString();
                litJournals.Text = journalCount.ToString();

                int studyScore = Math.Min(40, (int)totalStudy);
                int habitScore = Math.Min(30, habitCount * 2);
                int journalScore = Math.Min(30, journalCount);

                litStudyScore.Text = studyScore.ToString();
                litHabitScore.Text = habitScore.ToString();
                litJournalScore.Text = journalScore.ToString();

                // Study chart data
                DataTable studyDt = studyDal.GetSubjectSummary(uid);
                var sLabels = new List<string>(); var sData = new List<decimal>();
                foreach (DataRow r in studyDt.Rows) { sLabels.Add(r["Subject"].ToString()); sData.Add(Convert.ToDecimal(r["TotalHours"])); }

                // Mood chart data
                DataTable moodDt = analyticsDal.GetMoodDistribution();
                var mLabels = new List<string>(); var mData = new List<int>();
                foreach (DataRow r in moodDt.Rows) { mLabels.Add(r["Mood"].ToString()); mData.Add(Convert.ToInt32(r["Count"])); }

                var js = new JavaScriptSerializer();
                string json = $"loadCharts({js.Serialize(new { labels = sLabels, data = sData })},{js.Serialize(new { labels = mLabels, data = mData })},{js.Serialize(new { study = studyScore, habit = habitScore, journal = journalScore })});";
                ClientScript.RegisterStartupScript(GetType(), "charts", json, true);
            }
        }
    }
}
