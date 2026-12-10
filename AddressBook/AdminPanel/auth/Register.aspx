<%@ Page Title="Register" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="AddressBook.AdminPanel.auth.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">

    <div class="row justify-content-center">
        <div class="col-md-7 col-lg-6">

            <div class="card shadow border-0 mt-4">

                <!-- Card Header -->
                <div class="card-header bg-primary text-white text-center py-3">
                    <h3 class="mb-0">Create Account</h3>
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
                            placeholder="Enter username"
                            ValidationGroup="vgRegister">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvUserName" runat="server"
                            ControlToValidate="txtUserName"
                            ErrorMessage="User Name is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="vgRegister">
                        </asp:RequiredFieldValidator>
                    </div>

                    <!-- Display Name -->
                    <div class="mb-3">
                        <asp:Label ID="lblDisplayName" runat="server"
                            Text="Display Name"
                            AssociatedControlID="txtDisplayName"
                            CssClass="form-label fw-semibold">
                        </asp:Label>

                        <asp:TextBox ID="txtDisplayName" runat="server"
                            CssClass="form-control"
                            placeholder="Enter display name"
                            ValidationGroup="vgRegister">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvDisplayName" runat="server"
                            ControlToValidate="txtDisplayName"
                            ErrorMessage="Display Name is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="vgRegister">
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
                            placeholder="Enter password"
                            ValidationGroup="vgRegister">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                            ControlToValidate="txtPassword"
                            ErrorMessage="Password is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="vgRegister">
                        </asp:RequiredFieldValidator>
                    </div>

                    <!-- Confirm Password -->
                    <div class="mb-3">
                        <asp:Label ID="lblConfirmPassword" runat="server"
                            Text="Confirm Password"
                            AssociatedControlID="txtConfirmPassword"
                            CssClass="form-label fw-semibold">
                        </asp:Label>

                        <asp:TextBox ID="txtConfirmPassword" runat="server"
                            TextMode="Password"
                            CssClass="form-control"
                            placeholder="Confirm your password"
                            ValidationGroup="vgRegister">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server"
                            ControlToValidate="txtConfirmPassword"
                            ErrorMessage="Confirm Password is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="vgRegister">
                        </asp:RequiredFieldValidator>

                        <asp:CompareValidator ID="cvPassword" runat="server"
                            ControlToValidate="txtConfirmPassword"
                            ControlToCompare="txtPassword"
                            ErrorMessage="Password and Confirm Password do not match."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="vgRegister">
                        </asp:CompareValidator>
                    </div>

                    <!-- Message -->
                    <div class="mb-3">
                        <asp:Label ID="lblMessage" runat="server"
                            CssClass="text-success small fw-semibold">
                        </asp:Label>
                    </div>

                    <!-- Register Button -->
                    <div class="d-grid">
                        <asp:Button ID="btnRegister" runat="server"
                            Text="Create Account"
                            CssClass="btn btn-primary"
                            OnClick="btnRegister_Click"
                            ValidationGroup="vgRegister" />
                    </div>

                    <div class="text-center mt-3">
                        <small class="text-muted">
                            Already have an account?
                            <a href="Login.aspx" class="text-decoration-none">Login here</a>
                        </small>
                    </div>

                </div>
            </div>

        </div>
    </div>

</asp:Content>