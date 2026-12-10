<%@ Page Title="Add/Edit State" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="StateAddEdit.aspx.cs" Inherits="AddressBook.AdminPanel.State.StateAddEdit" %>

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

                    <!-- Country Dropdown -->
                    <div class="mb-3">

                        <asp:Label ID="lblCountry" runat="server"
                            Text="Select Country"
                            AssociatedControlID="ddlCountry"
                            CssClass="form-label fw-semibold">
                        </asp:Label>

                        <asp:DropDownList ID="ddlCountry" runat="server"
                            CssClass="form-select"
                            ValidationGroup="vgState">
                        </asp:DropDownList>

                        <asp:CustomValidator ID="cvCountry" runat="server"
                            ControlToValidate="ddlCountry"
                            ErrorMessage="Please select a country."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="vgState"
                            OnServerValidate="cvCountry_ServerValidate">
                        </asp:CustomValidator>

                    </div>

                    <!-- State ID -->
                    <div class="mb-3">

                        <asp:Label ID="lblStateID" runat="server"
                            Text="State ID"
                            AssociatedControlID="txtStateID"
                            CssClass="form-label fw-semibold">
                        </asp:Label>

                        <asp:TextBox ID="txtStateID" runat="server"
                            ReadOnly="True"
                            CssClass="form-control bg-light"
                            ValidationGroup="vgState">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvStateID" runat="server"
                            ControlToValidate="txtStateID"
                            ErrorMessage="State ID is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="vgState">
                        </asp:RequiredFieldValidator>

                    </div>

                    <!-- State Name -->
                    <div class="mb-4">

                        <asp:Label ID="lblStateName" runat="server"
                            Text="State Name"
                            AssociatedControlID="txtStateName"
                            CssClass="form-label fw-semibold">
                        </asp:Label>

                        <asp:TextBox ID="txtStateName" runat="server"
                            CssClass="form-control"
                            placeholder="Enter state name"
                            ValidationGroup="vgState">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvStateName" runat="server"
                            ControlToValidate="txtStateName"
                            ErrorMessage="State Name is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="vgState">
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
                            ValidationGroup="vgState" />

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