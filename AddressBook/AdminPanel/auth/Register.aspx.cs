using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AddressBook.AdminPanel.auth
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            SqlConnection objConn = new SqlConnection();
            objConn.ConnectionString = "Data Source=GN-NAITIK-CHAUD;Initial Catalog=AddressBook;Integrated Security=True";

            try
            {
                objConn.Open();

                SqlCommand objCmd = new SqlCommand();
                objCmd.Connection = objConn;
                objCmd.CommandType = System.Data.CommandType.StoredProcedure;
                objCmd.CommandText = "PR_User_Insert";
                objCmd.Parameters.AddWithValue("@UserName", txtUserName.Text.Trim());
                objCmd.Parameters.AddWithValue("@DisplayName", txtDisplayName.Text.Trim());
                objCmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());

                objCmd.ExecuteNonQuery();
                objConn.Close();

                Response.Redirect("~/AdminPanel/auth/Login.aspx");

            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
            }
            finally
            {
                if (objConn.State == System.Data.ConnectionState.Open)
                    objConn.Close();
            }
        }
    }
}