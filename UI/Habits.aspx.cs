using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using CampusPulse.DAL;

// CampusPulse | Niyati Dhandhukia | SY IT A | Roll: 31010924015
namespace CampusPulse.UI
{
    public partial class Habits : Page
    {
        private HabitDAL dal = new HabitDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) { Response.Redirect("~/UI/Login.aspx"); return; }
            
            if (!IsPostBack)
            {
                txtDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
                BindGrid();
                LoadStats();
            }
        }

        private void BindGrid()
        {
            int uid = (int)Session["UserID"];
            DataTable dt = dal.GetHabitsByUser(uid);
            gvHabits.DataSource = dt;
            gvHabits.DataBind();
        }

        private void LoadStats()
        {
            int uid = (int)Session["UserID"];
            DataTable dt = dal.GetHabitsByUser(uid);
            if (dt.Rows.Count == 0)
            {
                litAvgStudy.Text = "0.0"; litAvgSleep.Text = "0.0";
                litDays.Text = "0"; litAvgEx.Text = "0";
                return;
            }
            decimal sumStudy = 0, sumSleep = 0, sumEx = 0;
            foreach (DataRow r in dt.Rows)
            {
                sumStudy += Convert.ToDecimal(r["StudyHours"]);
                sumSleep += Convert.ToDecimal(r["SleepHours"]);
                sumEx += Convert.ToDecimal(r["ExerciseMinutes"]);
            }
            int count = dt.Rows.Count;
            litAvgStudy.Text = (sumStudy / count).ToString("0.0");
            litAvgSleep.Text = (sumSleep / count).ToString("0.0");
            litAvgEx.Text = ((int)(sumEx / count)).ToString();
            litDays.Text = count.ToString();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            int uid = (int)Session["UserID"];
            bool ok = dal.AddHabit(uid,
                DateTime.Parse(txtDate.Text),
                decimal.Parse(txtStudyH.Text),
                decimal.Parse(txtSleepH.Text),
                int.Parse(txtExercise.Text),
                decimal.Parse(txtScreen.Text),
                ddlMood.SelectedValue,
                txtNotes.Text.Trim());

            if (ok)
            {
                lblMsg.Text = "<div class='cp-alert cp-alert-success'>✅ Habit log saved!</div>";
                lblMsg.Visible = true;
                txtStudyH.Text = txtSleepH.Text = txtExercise.Text = txtScreen.Text = txtNotes.Text = "";
                txtDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
                BindGrid();
                LoadStats();
            }
        }
    }
}
