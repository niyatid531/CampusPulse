using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using CampusPulse.DAL;

// CampusPulse | Niyati Dhandhukia | SY IT A | Roll: 31010924015
namespace CampusPulse.UI
{
    public partial class Profile : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) { Response.Redirect("~/UI/Login.aspx"); return; }
            if (!IsPostBack) LoadProfile();
        }

        private void LoadProfile()
        {
            int uid = (int)Session["UserID"];
            using (SqlConnection con = DBConnection.GetConnection())
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT UserID, FullName, Email, Role, CreatedAt FROM Users WHERE UserID=@uid", con);
                cmd.Parameters.AddWithValue("@uid", uid);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                if (dt.Rows.Count > 0)
                {
                    DataRow r    = dt.Rows[0];
                    string name  = r["FullName"].ToString();
                    litAvatarInitial.Text = name.Substring(0, 1).ToUpper();
                    litFullName.Text  = name;
                    litUsername.Text  = r["Email"].ToString();
                    litEmail.Text     = r["Email"].ToString();
                    litRole.Text      = Convert.ToInt32(r["Role"]) == 1 ? "Admin" : "Student";
                    litJoined.Text    = Convert.ToDateTime(r["CreatedAt"]).ToString("dd MMM yyyy");
                    litScore.Text     = new AnalyticsDAL().GetProductivityScore(uid).ToString();
                }
            }
        }

        protected void btnChange_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            int uid = (int)Session["UserID"];
            string currentHash = Login.HashPassword(txtCurrent.Text.Trim());

            using (SqlConnection con = DBConnection.GetConnection())
            {
                SqlCommand check = new SqlCommand(
                    "SELECT COUNT(*) FROM Users WHERE UserID=@uid AND PasswordHash=@p", con);
                check.Parameters.AddWithValue("@uid", uid);
                check.Parameters.AddWithValue("@p", currentHash);
                con.Open();
                if (Convert.ToInt32(check.ExecuteScalar()) == 0)
                {
                    lblMsg.Text    = "<div class='cp-alert cp-alert-danger'>❌ Current password is incorrect.</div>";
                    lblMsg.Visible = true;
                    return;
                }
                SqlCommand upd = new SqlCommand(
                    "UPDATE Users SET PasswordHash=@np WHERE UserID=@uid", con);
                upd.Parameters.AddWithValue("@np", Login.HashPassword(txtNew.Text.Trim()));
                upd.Parameters.AddWithValue("@uid", uid);
                upd.ExecuteNonQuery();
            }
            lblMsg.Text    = "<div class='cp-alert cp-alert-success'>✅ Password updated!</div>";
            lblMsg.Visible = true;
            txtCurrent.Text = txtNew.Text = txtConfirm.Text = "";
        }
    }
}
