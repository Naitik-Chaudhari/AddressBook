using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Data.SqlTypes;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AddressBook.AdminPanel.State
{
    public partial class StateAddEdit : System.Web.UI.Page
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
                if (Request.QueryString["StateID"] != null)
                {
                    lblPageHeader.Text = "Edit State";
                    FillddlCountry();

                    FillControls(Convert.ToInt32(Request.QueryString["StateID"]));
                }
                else
                {
                    lblPageHeader.Text = "Add State";
                    FillddlCountry();
                    txtStateID.ReadOnly = true;
                    txtStateID.BackColor = System.Drawing.Color.LightGray;
                    txtStateID.Text = "Auto Generated";
                }
            }
        }
        #endregion Page Load Event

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
        #endregion Fill Country DropDownList

        #region Fill Controls
        private void FillControls(SqlInt32 StateID)
        {
            SqlConnection objConn = new SqlConnection();
            objConn.ConnectionString = "Data Source=GN-NAITIK-CHAUD;Initial Catalog=AddressBook;Integrated Security=True";

            try
            {
                objConn.Open();

                SqlCommand objCmd = new SqlCommand();
                objCmd.Connection = objConn;
                objCmd.CommandType = CommandType.StoredProcedure;
                objCmd.CommandText = "PR_State_SelectByPK";
                objCmd.Parameters.AddWithValue("@StateID", StateID.ToString().Trim());
                objCmd.Parameters.AddWithValue("@UserID", Session["UserID"].ToString());

                SqlDataReader objSDR = objCmd.ExecuteReader();
                if (objSDR.HasRows)
                {
                    while (objSDR.Read())
                    {
                        txtStateID.Text = objSDR["StateID"].ToString().Trim();
                        txtStateID.ReadOnly = true;
                        txtStateID.BackColor = System.Drawing.Color.LightGray;
                        ddlCountry.SelectedValue = objSDR["CountryID"].ToString().Trim();
                        txtStateName.Text = objSDR["StateName"].ToString().Trim();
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

        #region Save Button Click Event
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (ddlCountry.SelectedIndex == 0)
            {
                lblMessage.Text = "Please select a country.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            if (string.IsNullOrEmpty(txtStateName.Text.Trim()))
            {
                lblMessage.Text = "Please enter a state name.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            if (Request.QueryString["StateID"] != null)
            {
                UpdateState(Convert.ToInt32(Request.QueryString["StateID"]));
            }
            else
            {
                AddState();
            }
        }
        #endregion Save Button Click Event

        #region Update State
        private void UpdateState(SqlInt32 StateID)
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
                objCmd.CommandText = "PR_State_UpdateByPK";
                objCmd.Parameters.AddWithValue("@StateID", StateID.ToString().Trim());
                objCmd.Parameters.AddWithValue("@CountryID", ddlCountry.SelectedValue.ToString().Trim());
                objCmd.Parameters.AddWithValue("@StateName", txtStateName.Text.Trim());

                objCmd.ExecuteNonQuery();
                Response.Redirect("~/AdminPanel/State/StateList.aspx");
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
        #endregion Update State

        #region Add State
        private void AddState()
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
                objCmd.CommandText = "PR_State_Insert";
                objCmd.Parameters.AddWithValue("@CountryID", ddlCountry.SelectedValue.ToString().Trim());
                objCmd.Parameters.AddWithValue("@StateName", txtStateName.Text.Trim());
                objCmd.Parameters.AddWithValue("@UserID", Session["UserID"].ToString());

                objCmd.ExecuteNonQuery();
                objConn.Close();

                ddlCountry.SelectedIndex = 0;
                txtStateName.Text = "";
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
        #endregion Add State

        #region Cancel Button Click Event
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/AdminPanel/State/StateList.aspx");
        }
        #endregion Cancel Button Click Event

        #region Custom Validator Server Validate Event
        protected void cvCountry_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if(ddlCountry.SelectedIndex == 0)
            {
                args.IsValid = false;
            }
            else
            {
                args.IsValid = true;
            }
        }
        #endregion Custom Validator Server Validate Event
    }
}