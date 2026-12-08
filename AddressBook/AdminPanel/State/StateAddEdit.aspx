<%@ Page Title="" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="StateAddEdit.aspx.cs" Inherits="AddressBook.AdminPanel.State.StateAddEdit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">
    <asp:Label ID="lblPageHeader" runat="server"></asp:Label>
    <br />
    <br />  

    Select Country:&nbsp;&nbsp;
    <asp:DropDownList ID="ddlCountry" runat="server" ValidationGroup="vgState">
    </asp:DropDownList>
    <asp:CustomValidator ID="cvCountry" runat="server" ControlToValidate="ddlCountry" ErrorMessage="* Please select a country." ForeColor="Red" ValidationGroup="vgState" OnServerValidate="cvCountry_ServerValidate"></asp:CustomValidator>
    <br />
    <br />

    State ID:&nbsp;&nbsp;
    <asp:TextBox ID="txtStateID" runat="server" ReadOnly="True" ValidationGroup="vgState"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvStateID" runat="server" ControlToValidate="txtStateID" ErrorMessage="* State ID is required." ForeColor="Red" ValidationGroup="vgState"></asp:RequiredFieldValidator>
    <br />
    <br />

    State Name:&nbsp;&nbsp;
    <asp:TextBox ID="txtStateName" runat="server" ValidationGroup="vgState"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvStateName" runat="server" ControlToValidate="txtStateName" ErrorMessage="* State Name is required." ForeColor="Red" ValidationGroup="vgState"></asp:RequiredFieldValidator>
    <br />
    <br />

    <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" ValidationGroup="vgState" />&nbsp;&nbsp;&nbsp;
    <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" />

    <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
</asp:Content>
