using System;
using System.Data;
using System.Security.Cryptography;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;
using CampusPulse.DAL;

// CampusPulse | Niyati Dhandhukia | SY IT A | Roll: 31010924015
namespace CampusPulse.UI
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] != null)
                Response.Redirect("~/UI/Dashboard.aspx");
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string email = txtUsername.Text.Trim();
            string pwd = txtPassword.Text.Trim();

            UserDAL dal = new UserDAL();
            DataRow user = dal.GetUserByCredentials(email, pwd);

            if (user != null)
            {
                Session["UserID"] = Convert.ToInt32(user["UserID"]);
                Session["FullName"] = user["FullName"].ToString();
                Session["Email"] = user["Email"].ToString();

                string role = user["Role"].ToString();
                Session["Role"] = role;

                // ✅ ADD REDIRECT HERE
                if (role.Equals("Admin", StringComparison.OrdinalIgnoreCase))
                    Response.Redirect("~/Admin/AdminDashboard.aspx");
                else
                    Response.Redirect("~/UI/Dashboard.aspx");
            }
            else
            {
                lblError.Text = "⚠ Invalid email or password. Please try again.";
                lblError.Visible = true;
            }
        }

        public static string HashPassword(string password)
        {
            using (SHA256 sha = SHA256.Create())
            {
                byte[] bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder sb = new StringBuilder();
                foreach (byte b in bytes) sb.Append(b.ToString("x2"));
                return sb.ToString();
            }
        }
    }
}
