<%@ Page Title="Admin Login" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="AddressBook.AdminPanel.auth.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">

    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-5">

            <div class="card shadow border-0 mt-4">
                <div class="card-header bg-primary text-white text-center py-3">
                    <h3 class="mb-0">Admin Login</h3>
                </div>

                <div class="card-body p-4">

                    <!-- Username -->
                    <div class="mb-3">
                        <asp:Label ID="lblUserName" runat="server"
                            Text="User Name"
                            AssociatedControlID="txtUserName"
                            CssClass="form-label fw-semibold">
                        </asp:Label>

                        <asp:TextBox ID="txtUserName" runat="server"
                            CssClass="form-control"
                            placeholder="Enter your username"
                            ValidationGroup="vgLogin">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvUserName" runat="server"
                            ControlToValidate="txtUserName"
                            ErrorMessage="User Name is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="vgLogin">
                        </asp:RequiredFieldValidator>
                    </div>

                    <!-- Password -->
                    <div class="mb-3">
                        <asp:Label ID="lblPassword" runat="server"
                            Text="Password"
                            AssociatedControlID="txtPassword"
                            CssClass="form-label fw-semibold">
                        </asp:Label>

                        <asp:TextBox ID="txtPassword" runat="server"
                            TextMode="Password"
                            CssClass="form-control"
                            placeholder="Enter your password"
                            ValidationGroup="vgLogin">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                            ControlToValidate="txtPassword"
                            ErrorMessage="Password is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="vgLogin">
                        </asp:RequiredFieldValidator>
                    </div>

                    <!-- Message -->
                    <div class="mb-3">
                        <asp:Label ID="lblMessage" runat="server"
                            CssClass="text-danger small fw-semibold">
                        </asp:Label>
                    </div>

                    <!-- Buttons -->
                    <div class="d-grid gap-2">
                        <asp:Button ID="btnLogin" runat="server"
                            Text="Login"
                            CssClass="btn btn-primary"
                            OnClick="btnLogin_Click"
                            ValidationGroup="vgLogin" />

                        <asp:Button ID="btnRegister" runat="server"
                            Text="Create New Account"
                            CssClass="btn btn-outline-secondary"
                            PostBackUrl="~/AdminPanel/auth/Register.aspx" />
                    </div>

                </div>
            </div>

        </div>
    </div>

</asp:Content>