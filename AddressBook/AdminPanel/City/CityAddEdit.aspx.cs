using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Data.SqlTypes;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AddressBook.AdminPanel.City
{
    public partial class CityAddEdit : System.Web.UI.Page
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
                if (Request.QueryString["CityID"] != null)
                {
                    lblPageHeader.Text = "Edit City";
                    FillddlCountry();
                    FillControls(Convert.ToInt32(Request.QueryString["CityID"]));
                }
                else
                {
                    lblPageHeader.Text = "Add City";
                    FillddlCountry();
                    ddlState.Items.Insert(0, new ListItem("Select State", "-1"));
                    txtCityID.ReadOnly = true;
                    txtCityID.BackColor = System.Drawing.Color.LightGray;
                    txtCityID.Text = "Auto Generated";
                }
            }

        }
        #endregion Page Load Event

        #region Fill Controls
        protected void FillControls(SqlInt32 CityID)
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
                objCmd.CommandText = "PR_City_SelectByPK";
                objCmd.Parameters.AddWithValue("@CityID", CityID.ToString().Trim());
                objCmd.Parameters.AddWithValue("@UserID", Session["UserID"].ToString());

                SqlDataReader objSDR = objCmd.ExecuteReader();
                if (objSDR.HasRows)
                {
                    while (objSDR.Read())
                    {
                        if (!objSDR["CityID"].Equals(DBNull.Value))
                        {
                            txtCityID.Text = objSDR["CityID"].ToString().Trim();
                            txtCityID.ReadOnly = true;
                            txtCityID.BackColor = System.Drawing.Color.LightGray;
                        }
                        if (!objSDR["CityName"].Equals(DBNull.Value))
                            txtCityName.Text = objSDR["CityName"].ToString().Trim();
                        if (!objSDR["CountryID"].Equals(DBNull.Value))
                            ddlCountry.SelectedValue = objSDR["CountryID"].ToString().Trim();
                        if (!objSDR["StateID"].Equals(DBNull.Value))
                        {
                            FillddlState(Convert.ToInt32(objSDR["CountryID"].ToString().Trim()));
                            ddlState.SelectedValue = objSDR["StateID"].ToString().Trim();
                        }
                    }
                }
                else
                {
                    lblMessage.Text = "No Data Available for the CityID=" + CityID.ToString();
                }
                if (objConn.State == ConnectionState.Open)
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

        #region Fill Country DropDownList
        protected void FillddlCountry()
        {
            SqlConnection objConn = new SqlConnection();
            objConn.ConnectionString = "Data Source=GN-NAITIK-CHAUD;Initial Catalog=AddressBook;Integrated Security=True";
            
            try
            {
                objConn.Open();

                SqlCommand objCmd = new SqlCommand();
                objCmd.Connection = objConn;
                objCmd.CommandType = CommandType.StoredProcedure;
                objCmd.CommandText = "PR_Country_SelectForDropDownList";
                objCmd.Parameters.AddWithValue("@UserID", Session["UserID"].ToString());

                SqlDataReader objSDR = objCmd.ExecuteReader();
                ddlCountry.DataSource = objSDR;
                ddlCountry.DataValueField = "CountryID";
                ddlCountry.DataTextField = "CountryName";
                ddlCountry.DataBind();
                ddlCountry.Items.Insert(0, new ListItem("Select Country", "-1"));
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
        #endregion Fill Country DropDownList

        #region Fill State DropDownList
        protected void FillddlState(SqlInt32 CountryId)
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
                objCmd.CommandText = "PR_State_SelectForDropDownListByCountryID";
                objCmd.Parameters.AddWithValue("@CountryID", CountryId.ToString().Trim());
                objCmd.Parameters.AddWithValue("@UserID", Session["UserID"].ToString());

                SqlDataReader objSDR = objCmd.ExecuteReader();
                ddlState.DataSource = objSDR;
                ddlState.DataValueField = "StateID";
                ddlState.DataTextField = "StateName";
                ddlState.DataBind();
                ddlState.Items.Insert(0, new ListItem("Select State", "-1"));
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
        #endregion Fill State DropDownList

        #region Custom Validator Server Validate Event
        protected void cvCountry_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (ddlCountry.SelectedIndex == 0)
            {
                args.IsValid = false;
            }
            else
            {
                args.IsValid = true;
            }
        }

        protected void cvState_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (ddlState.SelectedIndex == 0)
            {
                args.IsValid = false;
            }
            else
            {
                args.IsValid = true;
            }
        }
        #endregion Custom Validator Server Validate Event

        #region Button Click Event
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if(ddlCountry.SelectedIndex == 0)
            {
                lblMessage.Text = "Please select a country.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }
            if(ddlState.SelectedIndex == 0)
            {
                lblMessage.Text = "Please select a state.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }
            if (string.IsNullOrEmpty(txtCityName.Text.Trim()))
            {
                lblMessage.Text = "Please enter a city name.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            if (Request.QueryString["CityID"] != null)
            {
                UpdateCity(Convert.ToInt32(Request.QueryString["CityID"]));
            }
            else
            {
                AddCity();
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/AdminPanel/City/CityList.aspx");
        }
        #endregion Button Click Event

        #region Update City
        private void UpdateCity(SqlInt32 CityID)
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
                objCmd.CommandText = "PR_City_UpdateByPK";
                objCmd.Parameters.AddWithValue("@CityID", CityID.ToString().Trim());
                objCmd.Parameters.AddWithValue("@StateID", ddlState.SelectedValue.ToString().Trim());
                objCmd.Parameters.AddWithValue("@CityName", txtCityName.Text.Trim());

                objCmd.ExecuteNonQuery();
                Response.Redirect("~/AdminPanel/City/CityList.aspx");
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
        #endregion Update City

        #region Add City
        private void AddCity()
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
                objCmd.CommandText = "PR_City_Insert";
                objCmd.Parameters.AddWithValue("@StateID", ddlState.SelectedValue.ToString().Trim());
                objCmd.Parameters.AddWithValue("@CityName", txtCityName.Text.Trim());
                objCmd.Parameters.AddWithValue("@UserID", Session["UserID"].ToString());

                objCmd.ExecuteNonQuery();
                objConn.Close();

                ddlCountry.SelectedIndex = 0;
                ddlState.Items.Clear();
                ddlState.Items.Insert(0, new ListItem("Select State", "-1"));
                txtCityName.Text = "";
                ddlCountry.Focus();
                lblMessage.Text = "Data Inserted Successfully";
                lblMessage.ForeColor = System.Drawing.Color.Green;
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
        #endregion Add City

        #region ddlCountry SelectedIndexChanged Event
        protected void ddlCountry_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlCountry.SelectedIndex > 0)
            {
                FillddlState(Convert.ToInt32(ddlCountry.SelectedValue));
            }
        }
        #endregion ddlCountry SelectedIndexChanged Event
    }
}