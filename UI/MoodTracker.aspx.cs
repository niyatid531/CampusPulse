using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;
using CampusPulse.DAL;

// CampusPulse | Niyati Dhandhukia | SY IT A | Roll: 31010924015
// MoodTracker: ID, UserID, Mood, Date
namespace CampusPulse.UI
{
    public partial class MoodTracker : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) { Response.Redirect("~/UI/Login.aspx"); return; }
            if (!IsPostBack) { BindGrid(); LoadChart(); }
        }

        private void BindGrid()
        {
            int uid = (int)Session["UserID"];
            using (SqlConnection con = DBConnection.GetConnection())
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT ID, Date, Mood FROM MoodTracker WHERE UserID=@uid ORDER BY Date DESC", con);
                cmd.Parameters.AddWithValue("@uid", uid);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvMood.DataSource = dt;
                gvMood.DataBind();
            }
        }

        private void LoadChart()
        {
            int uid = (int)Session["UserID"];
            JournalDAL jdal = new JournalDAL();
            DataTable dt = jdal.GetMoodTrend(uid);
            var labels = new List<string>();
            var data   = new List<int>();
            foreach (DataRow r in dt.Rows)
            {
                labels.Add(r["EntryDay"].ToString());
                data.Add(Convert.ToInt32(r["MoodScore"]));
            }
            string json = new JavaScriptSerializer().Serialize(new { labels, data });
            ClientScript.RegisterStartupScript(GetType(), "moodChart", $"loadMoodChart({json});", true);
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            int uid = (int)Session["UserID"];
            using (SqlConnection con = DBConnection.GetConnection())
            {
                SqlCommand cmd = new SqlCommand(
                    "INSERT INTO MoodTracker(UserID, Mood, Date) VALUES(@uid,@m,GETDATE())", con);
                cmd.Parameters.AddWithValue("@uid", uid);
                cmd.Parameters.AddWithValue("@m", ddlMood.SelectedValue);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            lblMsg.Text    = "<div class='cp-alert cp-alert-success'>✅ Mood logged!</div>";
            lblMsg.Visible = true;
            BindGrid(); LoadChart();
        }
    }
}
