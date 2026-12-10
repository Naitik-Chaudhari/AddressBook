<%@ Page Title="Add/Edit Country" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="CountryAddEdit.aspx.cs" Inherits="AddressBook.AdminPanel.Country.CountryAddEdit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">

    <div class="row justify-content-center">
        <div class="col-md-7 col-lg-6">

            <div class="card shadow-sm border-0 mt-3">

                <!-- Card Header -->
                <div class="card-header bg-primary text-white py-3">
                    <h4 class="mb-0">
                        <asp:Label ID="lblPageHeader" runat="server"></asp:Label>
                    </h4>
                </div>

                <div class="card-body p-4">

                    <!-- Country ID -->
                    <div class="mb-3">
                        <asp:Label ID="lblCountryID" runat="server"
                            Text="Country ID"
                            AssociatedControlID="txtCountryID"
                            CssClass="form-label fw-semibold">
                        </asp:Label>

                        <asp:TextBox ID="txtCountryID" runat="server"
                            ReadOnly="True"
                            CssClass="form-control bg-light"
                            ValidationGroup="vgCountry">
                        </asp:TextBox>
                    </div>

                    <!-- Country Name -->
                    <div class="mb-4">
                        <asp:Label ID="lblCountryName" runat="server"
                            Text="Country Name"
                            AssociatedControlID="txtCountryName"
                            CssClass="form-label fw-semibold">
                        </asp:Label>

                        <asp:TextBox ID="txtCountryName" runat="server"
                            CssClass="form-control"
                            placeholder="Enter country name"
                            ValidationGroup="vgCountry">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvCountryName" runat="server"
                            ControlToValidate="txtCountryName"
                            ErrorMessage="Country Name is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="vgCountry">
                        </asp:RequiredFieldValidator>
                    </div>

                    <!-- Message -->
                    <div class="mb-3">
                        <asp:Label ID="lblMessage" runat="server"
                            CssClass="text-success fw-semibold">
                        </asp:Label>
                    </div>

                    <!-- Buttons -->
                    <div class="d-flex gap-2">
                        <asp:Button ID="btnSave" runat="server"
                            Text="Save"
                            CssClass="btn btn-primary px-4"
                            OnClick="btnSave_Click"
                            ValidationGroup="vgCountry" />

                        <asp:Button ID="btnCancel" runat="server"
                            Text="Cancel"
                            CssClass="btn btn-outline-secondary px-4"
                            OnClick="btnCancel_Click" />
                    </div>

                </div>
            </div>

        </div>
    </div>

</asp:Content>