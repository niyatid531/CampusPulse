using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using CampusPulse.DAL;

// CampusPulse | Niyati Dhandhukia | SY IT A | Roll: 31010924015
namespace CampusPulse.UI
{
    public partial class AnonymousFeed : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) { Response.Redirect("~/UI/Login.aspx"); return; }
            
            if (!IsPostBack)
            {
                JournalDAL dal = new JournalDAL();
                DataTable dt = dal.GetAnonymousShared();
                if (dt.Rows.Count == 0) { lblEmpty.Visible = true; }
                else { rptFeed.DataSource = dt; rptFeed.DataBind(); }
            }
        }
    }
}
