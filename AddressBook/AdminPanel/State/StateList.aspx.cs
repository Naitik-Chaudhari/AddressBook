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
    public partial class StateList : System.Web.UI.Page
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
                FillStateGridView(Convert.ToInt32(ddlCountryFilter.SelectedValue));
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

        #region Fill State GridView
        protected void FillStateGridView(SqlInt32 CountryID)
        {
            SqlConnection objConn = new SqlConnection();
            objConn.ConnectionString = "Data Source=GN-NAITIK-CHAUD;Initial Catalog=AddressBook;Integrated Security=True";
            
            try
            {
                objConn.Open();
                SqlCommand objCmd = new SqlCommand();
                objCmd.Connection = objConn;
                objCmd.CommandType = CommandType.StoredProcedure;
                objCmd.CommandText = "PR_State_SelectByCountryID";
                if(CountryID == -1)
                {
                    CountryID = 0;
                }
                objCmd.Parameters.AddWithValue("@CountryID", CountryID.ToString());
                objCmd.Parameters.AddWithValue("@UserID", Session["UserID"].ToString());

                SqlDataReader objSDR = objCmd.ExecuteReader();
                gvStateList.DataSource = objSDR;
                gvStateList.DataBind();

                objConn.Close();

                foreach (GridViewRow row in gvStateList.Rows)
                {
                    Label lblNoCity = (Label)row.FindControl("lblNoCity");
                    Button btnDelete = (Button)row.FindControl("btnDelete");
                    if (lblNoCity != null && btnDelete != null)
                    {
                        if (lblNoCity.Text == "0")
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
        #endregion Fill State GridView

        #region GridView Row Command Event
        protected void gvStateList_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteRecord")
            {
                if (e.CommandArgument != null)
                {
                    DeleteState(Convert.ToInt32(e.CommandArgument.ToString().Trim()));
                }
            }
            if(e.CommandName == "EditRecord")
            {
                if (e.CommandArgument != null)
                {
                    Response.Redirect("~/AdminPanel/State/StateAddEdit.aspx?StateID=" + e.CommandArgument.ToString().Trim());
                }
            }
        }
        #endregion GridView Row Command Event

        #region Delete State
        private void DeleteState(SqlInt32 StateID)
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
                objCmd.CommandText = "PR_State_DeleteByPK";
                objCmd.Parameters.AddWithValue("@StateID", StateID.ToString().Trim());

                objCmd.ExecuteNonQuery();
                FillStateGridView(Convert.ToInt32(ddlCountryFilter.SelectedValue));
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
        #endregion Delete State

        #region Add State Button Click Event
        protected void btnAddState_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/AdminPanel/State/StateAddEdit.aspx");
        }
        #endregion Add State Button Click Event

        #region Country Filter DropDownList SelectedIndexChanged Event
        protected void ddlCountryFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
                FillStateGridView(Convert.ToInt32(ddlCountryFilter.SelectedValue));
        }
        #endregion Country Filter DropDownList SelectedIndexChanged Event
    }
}