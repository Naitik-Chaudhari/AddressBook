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
            if(!IsPostBack)
            {
                FillStateGridView();
            }
        }
        #endregion Page Load Event

        #region Fill State GridView
        protected void FillStateGridView()
        {
            SqlConnection objConn = new SqlConnection();
            objConn.ConnectionString = "Data Source=GN-NAITIK-CHAUD;Initial Catalog=AddressBook;Integrated Security=True";
            
            try
            {
                objConn.Open();
                SqlCommand objCmd = new SqlCommand();
                objCmd.Connection = objConn;
                objCmd.CommandType = CommandType.StoredProcedure;
                objCmd.CommandText = "PR_State_SelectAll";

                SqlDataReader objSDR = objCmd.ExecuteReader();
                gvStateList.DataSource = objSDR;
                gvStateList.DataBind();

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
                FillStateGridView();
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
    }
}