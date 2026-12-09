<%@ Page Title="" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="AddressBook.AdminPanel.auth.Register" %>
<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">
    <h2>Register</h2>

    User Name:&nbsp;&nbsp;
    <asp:TextBox ID="txtUserName" runat="server" ValidationGroup="vgRegister"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvUserName" runat="server" ControlToValidate="txtUserName" ErrorMessage="* User Name is required." ForeColor="Red" ValidationGroup="vgRegister"></asp:RequiredFieldValidator>
    <br />
    <br />

    Display Name:&nbsp;&nbsp;
    <asp:TextBox ID="txtDisplayName" runat="server" ValidationGroup="vgRegister"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvDisplayName" runat="server" ControlToValidate="txtDisplayName" ErrorMessage="* Display Name is required." ForeColor="Red" ValidationGroup="vgRegister"></asp:RequiredFieldValidator>
    <br />
    <br />  

    Password:&nbsp;&nbsp;
    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" ValidationGroup="vgRegister"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="* Password is required." ForeColor="Red" ValidationGroup="vgRegister" ClientIDMode="Inherit"></asp:RequiredFieldValidator>
    <br />
    <br />

    Confirm Password:&nbsp;&nbsp;
    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" ValidationGroup="vgRegister"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword" ErrorMessage="* Confirm Password is required." ForeColor="Red" ValidationGroup="vgRegister" ClientIDMode="Inherit"></asp:RequiredFieldValidator>
    <asp:CompareValidator ID="cvPassword" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtPassword" ErrorMessage="* Password and Confirm Password do not match." ForeColor="Red" ValidationGroup="vgRegister"></asp:CompareValidator>
    <br />
    <br />

    <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click" ValidationGroup="vgRegister" />&nbsp;&nbsp;&nbsp;

    <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
</asp:Content>
