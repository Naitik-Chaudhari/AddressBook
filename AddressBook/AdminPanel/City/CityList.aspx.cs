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
    public partial class CityList : System.Web.UI.Page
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
                FillddlCountryFilter();
            }
        }
        #endregion Page Load Event

        #region Fill Country DropDownList
        protected void FillddlCountryFilter()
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
                ddlCountryFilter.DataSource = objSDR;
                ddlCountryFilter.DataValueField = "CountryID";
                ddlCountryFilter.DataTextField = "CountryName";
                ddlCountryFilter.DataBind();
                ddlCountryFilter.Items.Insert(0, new ListItem("--Select Country--", "-1"));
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

        #region Country Filter DropDownList Selected Index Changed Event
        protected void ddlCountryFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlCountryFilter.SelectedIndex > 0)
            {
                FillddlStateFilter(Convert.ToInt32(ddlCountryFilter.SelectedValue));
                FillCityGridView(Convert.ToInt32(ddlCountryFilter.SelectedValue), Convert.ToInt32(ddlStateFilter.SelectedValue));
            }
        }
        #endregion Country Filter DropDownList Selected Index Changed Event

        #region State Filter DropDownList Selected Index Changed Event
        protected void ddlStateFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
                FillCityGridView(Convert.ToInt32(ddlCountryFilter.SelectedValue), Convert.ToInt32(ddlStateFilter.SelectedValue));
        }
        #endregion State Filter DropDownList Selected Index Changed Event

        #region Fill State DropDownList
        protected void FillddlStateFilter(SqlInt32 CountryID)
        {
            SqlConnection objConn = new SqlConnection();
            objConn.ConnectionString = "Data Source=GN-NAITIK-CHAUD;Initial Catalog=AddressBook;Integrated Security=True";

            try
            {
                objConn.Open();

                SqlCommand objCmd = new SqlCommand();
                objCmd.Connection = objConn;
                objCmd.CommandType = CommandType.StoredProcedure;
                objCmd.CommandText = "PR_State_SelectForDropDownListByCountryID";
                objCmd.Parameters.AddWithValue("@CountryID", CountryID);
                objCmd.Parameters.AddWithValue("@UserID", Session["UserID"].ToString());

                SqlDataReader objSDR = objCmd.ExecuteReader();
                ddlStateFilter.DataSource = objSDR;
                ddlStateFilter.DataValueField = "StateID";
                ddlStateFilter.DataTextField = "StateName";
                ddlStateFilter.DataBind();
                ddlStateFilter.Items.Insert(0, new ListItem("--Select State--", "-1"));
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
        #endregion Fill State DropDownList

        #region Fill City GridView
        protected void FillCityGridView(SqlInt32 CountryID, SqlInt32 StateID)
        {
            SqlConnection objConn = new SqlConnection();
            objConn.ConnectionString = "Data Source=GN-NAITIK-CHAUD;Initial Catalog=AddressBook;Integrated Security=True";

            try
            {
                objConn.Open();

                SqlCommand objCmd = new SqlCommand();
                objCmd.Connection = objConn;
                objCmd.CommandType = CommandType.StoredProcedure;
                objCmd.CommandText = "PR_City_SelectByCountryAndState";

                if(CountryID == -1)
                {
                    CountryID = 0;
                }
                if(StateID == -1)
                {
                    StateID = 0;
                }

                objCmd.Parameters.AddWithValue("@CountryID", CountryID);
                objCmd.Parameters.AddWithValue("@StateID", StateID);
                objCmd.Parameters.AddWithValue("@UserID", Session["UserID"].ToString());

                SqlDataReader objSDR = objCmd.ExecuteReader();
                gvCityList.DataSource = objSDR;
                gvCityList.DataBind();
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
        #endregion Fill City GridView

        #region GridView Row Command Event
        protected void gvCityList_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if(e.CommandName == "DeleteRecord")
            {
                if (e.CommandArgument != null)
                {
                    DeleteCity(Convert.ToInt32(e.CommandArgument.ToString().Trim()));
                    FillCityGridView(Convert.ToInt32(ddlCountryFilter.SelectedValue), Convert.ToInt32(ddlStateFilter.SelectedValue));
                }
            }
            if(e.CommandName == "EditRecord")
            {
                if (e.CommandArgument != null)
                {
                    Response.Redirect("~/AdminPanel/City/CityAddEdit.aspx?CityID=" + e.CommandArgument.ToString().Trim());
                }
            }
        }
        #endregion GridView Row Command Event

        #region Delete City
        private void DeleteCity(SqlInt32 CityID)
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
                objCmd.CommandText = "PR_City_DeleteByPK";
                objCmd.Parameters.AddWithValue("@CityID", CityID.ToString().Trim());

                objCmd.ExecuteNonQuery();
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
        #endregion Delete City

        #region Add City Button Click Event
        protected void btnAddCity_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/AdminPanel/City/CityAddEdit.aspx");
        }
        #endregion Add City Button Click Event
    }
}