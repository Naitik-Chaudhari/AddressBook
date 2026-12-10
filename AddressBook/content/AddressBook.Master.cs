using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AddressBook.content
{
    public partial class AddressBook : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(Session["UserID"] == null)
            {
                btnLogout.Visible = false;
            }
            if(Session["DisplayName"] != null)
            {
                lblUserName.Text = "Welcome, " + Session["DisplayName"].ToString();
            }

        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            if(Session["UserID"] != null)
            {
                Session.Clear();
                Session.Abandon();
                Response.Redirect("~/AdminPanel/auth/Login.aspx");
            }
        }

        protected void btnHome_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/AdminPanel/Index.aspx");
        }
    }
}