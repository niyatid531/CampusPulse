using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using CampusPulse.DAL;

// CampusPulse | Niyati Dhandhukia | SY IT A | Roll: 31010924015
namespace CampusPulse.UI
{
    public partial class Register : Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            UserDAL dal = new UserDAL();

            if (dal.EmailExists(txtEmail.Text.Trim()))
            {
                lblMsg.Text    = "<div class='cp-alert cp-alert-danger'>Email already registered. Please sign in.</div>";
                lblMsg.Visible = true;
                return;
            }

            string hashedPwd = txtPassword.Text.Trim();
            // Role 2 = Student
            bool success = dal.RegisterUser(txtFullName.Text.Trim(),txtEmail.Text.Trim(),hashedPwd);
            if (success)
            {
                lblMsg.Text    = "<div class='cp-alert cp-alert-success'>✅ Account created! <a href='Login.aspx'>Sign in now</a></div>";
                lblMsg.Visible = true;
                txtFullName.Text = txtEmail.Text = "";
            }
            else
            {
                lblMsg.Text    = "<div class='cp-alert cp-alert-danger'>Registration failed. Please try again.</div>";
                lblMsg.Visible = true;
            }
        }
    }
}
