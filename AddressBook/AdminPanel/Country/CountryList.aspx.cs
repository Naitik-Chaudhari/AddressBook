using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Data.SqlTypes;

namespace AddressBook.AdminPanel.Country
{
    public partial class CountryList : System.Web.UI.Page
    {
            #region Page Load Event
            protected void Page_Load(object sender, EventArgs e)
            {
                if(Session["UserID"] == null)
                {
                    Response.Redirect("~/AdminPanel/auth/Login.aspx");
                }

                if (!IsPostBack)
                {
                    FillCountryGridView();
                }

            }
            #endregion Page Load Event

            #region Fill Country GridView
            protected void FillCountryGridView()
            {

                SqlConnection objConn = new SqlConnection();
                objConn.ConnectionString = "Data Source=GN-NAITIK-CHAUD;Initial Catalog=AddressBook;Integrated Security=True";

                try
                {
                    objConn.Open();

                    SqlCommand objCmd = new SqlCommand();
                    objCmd.Connection = objConn;
                    objCmd.CommandType = CommandType.StoredProcedure;
                    objCmd.CommandText = "PR_Country_SelectAll";
                    objCmd.Parameters.AddWithValue("@UserID", Session["UserID"].ToString());

                    SqlDataReader objSDR = objCmd.ExecuteReader();
                    gvCountryList.DataSource = objSDR;
                    gvCountryList.DataBind();

                    objConn.Close();

                    foreach(GridViewRow row in gvCountryList.Rows)
                    {
                        Label lblNoState = (Label)row.FindControl("lblNoState");
                        Button btnDelete = (Button)row.FindControl("btnDelete");
                        if (lblNoState != null && btnDelete != null)
                        {
                            if (lblNoState.Text == "0")
                            {
                                btnDelete.Enabled = true;
                            }
                            else
                            {
                                btnDelete.Enabled = false;
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = ex.Message;
                }
                finally
                {
                    if (objConn.State == ConnectionState.Open)
                        objConn.Close();
                }

            }
            #endregion Fill Country GridView

            #region GridView RowCommand Event
            protected void gvCountryList_RowCommand(object sender, GridViewCommandEventArgs e)
            {
                if (e.CommandName == "DeleteRecord")
                {
                    if(e.CommandArgument.ToString().Trim() != "")
                    {
                        DeleteCountry(Convert.ToInt32(e.CommandArgument.ToString().Trim()));
                    }
                }

                if(e.CommandName == "EditRecord")
                {
                    Response.Redirect("~/AdminPanel/Country/CountryAddEdit.aspx?CountryID=" + e.CommandArgument.ToString().Trim());
                }
            }
            #endregion GridView RowCommand Event

            #region Delete Country
            private void DeleteCountry(SqlInt32 CountryID)
            {
                SqlConnection objConn = new SqlConnection();
                objConn.ConnectionString = "Data Source=GN-NAITIK-CHAUD;Initial Catalog=AddressBook;Integrated Security=True";

                try
                {
                    if (objConn.State != ConnectionState.Open)
                        objConn.Open();

                    SqlCommand objCmd = new SqlCommand();
                    objCmd.Connection = objConn;
                    objCmd.CommandType = CommandType.StoredProcedure;
                    objCmd.CommandText = "PR_Country_DeleteByPK";
                    objCmd.Parameters.AddWithValue("@CountryID", CountryID.ToString().Trim());
                    objCmd.ExecuteNonQuery();

                    FillCountryGridView();
                }
                catch (Exception ex)
                {
                    lblMessage.Text = ex.Message;
                }
                finally
                {
                    if (objConn.State == ConnectionState.Open)
                        objConn.Close();
                }
            }
            #endregion Delete Country

            #region Add Country Button Click Event
            protected void btnAddCountry_Click(object sender, EventArgs e)
            {
                Response.Redirect("~/AdminPanel/Country/CountryAddEdit.aspx");
            }
            #endregion Add Country Button Click Event

    }
}