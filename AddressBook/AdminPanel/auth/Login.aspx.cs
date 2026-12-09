using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AddressBook.AdminPanel.auth
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            SqlConnection objconn = new SqlConnection();
            objconn.ConnectionString = "Data Source=GN-NAITIK-CHAUD;Initial Catalog=AddressBook;Integrated Security=True";

            try
            {
                objconn.Open();

                SqlCommand objCmd = new SqlCommand();
                objCmd.Connection = objconn;
                objCmd.CommandType = System.Data.CommandType.StoredProcedure;
                objCmd.CommandText = "PR_User_SelectByUserNameAndPassword";
                objCmd.Parameters.AddWithValue("@UserName", txtUserName.Text.Trim());
                objCmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());

                SqlDataReader objSDR = objCmd.ExecuteReader();
                if (objSDR.HasRows)
                {
                    while (objSDR.Read())
                    {
                        Session["UserID"] = objSDR["UserID"].ToString();
                        Session["DisplayName"] = objSDR["DisplayName"].ToString();
                    }
                    Response.Redirect("~/AdminPanel/index.aspx");
                }
                else
                {
                    lblMessage.Text = "Invalid User Name or Password";
                }

            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
            }
            finally
            {
                if (objconn.State == System.Data.ConnectionState.Open)
                    objconn.Close();
            }
        }
    }
}