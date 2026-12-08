<%@ Page Title="" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="CountryAddEdit.aspx.cs" Inherits="AddressBook.AdminPanel.Country.CountryAddEdit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">
    <asp:Label ID="lblPageHeader" runat="server"></asp:Label>
    <br />
     <br />

    Country ID:
    <asp:TextBox ID="txtCountryID" runat="server" ReadOnly="True" ValidationGroup="vgCountry"></asp:TextBox>

    <br />
     <br />

    Country Name:
    <asp:TextBox ID="txtCountryName" runat="server" ValidationGroup="vgCountry"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvCountryName" runat="server" ControlToValidate="txtCountryName" ErrorMessage="* Country Name is required." ForeColor="Red" ValidationGroup="vgCountry"></asp:RequiredFieldValidator>

     <br />
     <br />

    <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" ValidationGroup="vgCountry" />&nbsp;&nbsp;&nbsp;
    <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" />

     <br />
        <br />

    <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>

</asp:Content>
