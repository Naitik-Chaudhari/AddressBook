using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Data.SqlTypes;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AddressBook.AdminPanel.Country
{
    public partial class CountryAddEdit : System.Web.UI.Page
    {
        #region Page Load Event
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/AdminPanel/auth/Login.aspx");
            }

            if (!IsPostBack)
            {
                if(Request.QueryString["CountryID"] != null)
                {
                    lblPageHeader.Text = "Edit Country";

                    FillControls(Convert.ToInt32(Request.QueryString["CountryID"]));
                }
                else
                {
                    lblPageHeader.Text = "Add Country";

                    txtCountryID.ReadOnly = true;
                    txtCountryID.BackColor = System.Drawing.Color.LightGray;
                    txtCountryID.Text = "Auto Generated";
                }
            }
        }
        #endregion Page Load Event

        #region Fill Controls
        private void FillControls(SqlInt32 CountryID)
        {
            SqlConnection objConn = new SqlConnection();
            objConn.ConnectionString = "Data Source=GN-NAITIK-CHAUD;Initial Catalog=AddressBook;Integrated Security=True";

            try
            {
                objConn.Open();

                SqlCommand objCmd = new SqlCommand();
                objCmd.Connection = objConn;
                objCmd.CommandType = CommandType.StoredProcedure;
                objCmd.CommandText = "PR_Country_SelectByPK";
                objCmd.Parameters.AddWithValue("@CountryID", CountryID.ToString().Trim());
                objCmd.Parameters.AddWithValue("@UserID", Session["UserID"].ToString());

                SqlDataReader objSDR = objCmd.ExecuteReader();
                if (objSDR.HasRows)
                {
                    while (objSDR.Read())
                    {
                        txtCountryID.Text = objSDR["CountryID"].ToString().Trim();
                        txtCountryID.ReadOnly = true;
                        txtCountryID.BackColor = System.Drawing.Color.LightGray;
                        txtCountryName.Text = objSDR["CountryName"].ToString().Trim();
                    }
                }

                objConn.Close();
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
        #endregion Fill Controls

        #region Button: Save
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (Request.QueryString["CountryID"] != null)
            {
                UpdateCountry(Convert.ToInt32(Request.QueryString["CountryID"]));
            }
            else
            {
                AddCountry();
            }
        }
        #endregion Button: Save

        #region Update Country
        private void UpdateCountry(SqlInt32 CountryID)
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
                objCmd.CommandText = "PR_Country_UpdateByPK";
                objCmd.Parameters.AddWithValue("@CountryID", CountryID.ToString().Trim());
                objCmd.Parameters.AddWithValue("@CountryName", txtCountryName.Text.Trim());
                objCmd.ExecuteNonQuery();

                Response.Redirect("~/AdminPanel/Country/CountryList.aspx");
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
        #endregion Update Country

        #region Add Country
        private void AddCountry()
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
                objCmd.CommandText = "PR_Country_Insert";
                objCmd.Parameters.AddWithValue("@CountryName", txtCountryName.Text.Trim());
                objCmd.Parameters.AddWithValue("@UserID", Session["UserID"].ToString());

                objCmd.ExecuteNonQuery();

                lblMessage.Text = "Data Inserted Successfully";
                lblMessage.ForeColor = System.Drawing.Color.Green;

                txtCountryName.Text = "";
                txtCountryName.Focus();
                //Response.Redirect("~/AdminPanel/Country/CountryList.aspx");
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
        #endregion Add Country

        #region Cancel Button Click Event
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/AdminPanel/Country/CountryList.aspx");
        }
        #endregion Cancel Button Click Event
    }
}