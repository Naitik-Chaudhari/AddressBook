<%@ Page Title="" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="CountryList.aspx.cs" Inherits="AddressBook.AdminPanel.Country.CountryList" %>
<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">
    <div row="1">
        <h2>Country List</h2>
        <asp:GridView ID="gvCountryList" runat="server">
        </asp:GridView>
    </div>
</asp:Content>
