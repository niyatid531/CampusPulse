using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using CampusPulse.DAL;

// CampusPulse | Niyati Dhandhukia | SY IT A | Roll: 31010924015
namespace CampusPulse.UI
{
    public partial class Journal : Page
    {
        private JournalDAL dal = new JournalDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) { Response.Redirect("~/UI/Login.aspx"); return; }
            if (!IsPostBack) BindGrid();
        }

        private void BindGrid()
        {
            int uid = (int)Session["UserID"];
            DataTable dt = dal.GetJournalsByUser(uid);
            gvJournal.DataSource = dt;
            gvJournal.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            int uid    = (int)Session["UserID"];
            int editId = Convert.ToInt32(hfEditID.Value);
            bool ok;
            if (editId > 0)
                ok = dal.UpdateJournal(editId, uid, txtEntry.Text.Trim(),
                    txtEntry.Text.Trim(), ddlMood.SelectedValue,
                    "General", 5, chkPrivate.Checked);
            else
                ok = dal.AddJournal(uid, "Journal Entry", txtEntry.Text.Trim(),
                    ddlMood.SelectedValue, "General", 5, chkPrivate.Checked);

            if (ok)
            {
                lblMsg.Text = "<div class='cp-alert cp-alert-success'>✅ Journal entry saved!</div>";
                lblMsg.Visible = true;
                ResetForm(); BindGrid();
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e) { ResetForm(); }

        protected void gvJournal_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int idx = Convert.ToInt32(e.CommandArgument);
            int id  = Convert.ToInt32(gvJournal.DataKeys[idx].Value);
            int uid = (int)Session["UserID"];

            if (e.CommandName == "DeleteRow")
            {
                dal.DeleteJournal(id, uid);
                lblMsg.Text = "<div class='cp-alert cp-alert-info'>🗑 Entry deleted.</div>";
                lblMsg.Visible = true;
                BindGrid();
            }
            else if (e.CommandName == "EditRow")
            {
                DataRow r = dal.GetJournalById(id, uid);
                if (r != null)
                {
                    hfEditID.Value      = id.ToString();
                    txtEntry.Text       = r["EntryContent"].ToString();
                    ddlMood.SelectedValue = r["Mood"].ToString();
                    chkPrivate.Checked  = Convert.ToBoolean(r["IsPrivate"]);
                    litFormTitle.Text   = "✏️ Edit Journal Entry";
                    btnCancel.Visible   = true;
                }
            }
        }

        private void ResetForm()
        {
            hfEditID.Value        = "0";
            txtEntry.Text         = "";
            ddlMood.SelectedIndex = 0;
            chkPrivate.Checked    = false;
            litFormTitle.Text     = "Add / Edit Journal Entry";
            btnCancel.Visible     = false;
        }
    }
}
