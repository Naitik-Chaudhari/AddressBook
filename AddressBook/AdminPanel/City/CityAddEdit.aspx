<%@ Page Title="" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="CityAddEdit.aspx.cs" Inherits="AddressBook.AdminPanel.City.CityAddEdit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">
    <asp:Label ID="lblPageHeader" runat="server"></asp:Label>
    <br />
    <br />

    Select Country:&nbsp;&nbsp;
    <asp:DropDownList ID="ddlCountry" runat="server" ValidationGroup="vgCity" OnSelectedIndexChanged="ddlCountry_SelectedIndexChanged" AutoPostBack="true">
    </asp:DropDownList>
    <asp:CustomValidator ID="cvCountry" runat="server" ControlToValidate="ddlCountry" ErrorMessage="* Please select a country." ForeColor="Red" ValidationGroup="vgCity" OnServerValidate="cvCountry_ServerValidate"></asp:CustomValidator>
    <br />
    <br />

    Select State:&nbsp;&nbsp;
    <asp:DropDownList ID="ddlState" runat="server" ValidationGroup="vgCity">
        </asp:DropDownList>
    <asp:CustomValidator ID="cvState" runat="server" ControlToValidate="ddlState" ErrorMessage="* Please select a state." ForeColor="Red" ValidationGroup="vgCity" OnServerValidate="cvState_ServerValidate"></asp:CustomValidator>
    <br />
    <br />

    City ID:&nbsp;&nbsp;
    <asp:TextBox ID="txtCityID" runat="server" ReadOnly="True" ValidationGroup="vgCity"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvCityID" runat="server" ControlToValidate="txtCityID" ErrorMessage="* City ID is required." ForeColor="Red" ValidationGroup="vgCity"></asp:RequiredFieldValidator>
    <br />
    <br />

    City Name:&nbsp;&nbsp;
    <asp:TextBox ID="txtCityName" runat="server" ValidationGroup="vgCity"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvCityName" runat="server" ControlToValidate="txtCityName" ErrorMessage="* City Name is required." ForeColor="Red" ValidationGroup="vgCity"></asp:RequiredFieldValidator>
    <br />
    <br />

    <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" ValidationGroup="vgCity" />&nbsp;&nbsp;&nbsp;
    <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" />

    <br />
    <br />
    <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
</asp:Content>
