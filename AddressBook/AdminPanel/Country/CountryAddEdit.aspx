<%@ Page Title="" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="CountryAddEdit.aspx.cs" Inherits="AddressBook.AdminPanel.Country.CountryAddEdit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">
    <h2>Add/Edit Country</h2>
    Country Name:
    <asp:TextBox ID="txtCountryName" runat="server"></asp:TextBox>
</asp:Content>
