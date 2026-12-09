<%@ Page Title="" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="AddressBook.AdminPanel.auth.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">
    <h2>Login</h2>

    User Name:&nbsp;&nbsp;
    <asp:TextBox ID="txtUserName" runat="server" ValidationGroup="vgLogin"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvUserName" runat="server" ControlToValidate="txtUserName" ErrorMessage="* User Name is required." ForeColor="Red" ValidationGroup="vgLogin" ></asp:RequiredFieldValidator>
    <br />
    <br />

    Password:&nbsp;&nbsp;
    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" ValidationGroup="vgLogin"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="* Password is required." ForeColor="Red" ValidationGroup="vgLogin" ></asp:RequiredFieldValidator>
    <br />
    <br />

    <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" ValidationGroup="vgLogin" />&nbsp;&nbsp;&nbsp;
    <asp:Button ID="btnRegister" runat="server" Text="Register" PostBackUrl="~/AdminPanel/auth/Register.aspx" />

    <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>
</asp:Content>
