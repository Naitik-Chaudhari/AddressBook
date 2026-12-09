<%@ Page Title="" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="AddressBook.AdminPanel.Index" %>
<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">
    <h2>Index</h2>
    <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
    <br />
    <br />

    <asp:Button ID="btnCountry" runat="server" Text="Country List" PostBackUrl="~/AdminPanel/Country/CountryList.aspx" />
    <br />
    <br />

    <asp:Button ID="btnState" runat="server" Text="State List" PostBackUrl="~/AdminPanel/State/StateList.aspx" />
    <br />
    <br />

    <asp:Button ID="btnCity" runat="server" Text="City List" PostBackUrl="~/AdminPanel/City/CityList.aspx" />
</asp:Content>
