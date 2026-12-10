<%@ Page Title="Add/Edit City" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="CityAddEdit.aspx.cs" Inherits="AddressBook.AdminPanel.City.CityAddEdit" %>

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
                            ValidationGroup="vgCity"
                            OnSelectedIndexChanged="ddlCountry_SelectedIndexChanged"
                            AutoPostBack="true">
                        </asp:DropDownList>

                        <asp:CustomValidator ID="cvCountry" runat="server"
                            ControlToValidate="ddlCountry"
                            ErrorMessage="Please select a country."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="vgCity"
                            OnServerValidate="cvCountry_ServerValidate">
                        </asp:CustomValidator>

                    </div>

                    <!-- State Dropdown -->
                    <div class="mb-3">

                        <asp:Label ID="lblState" runat="server"
                            Text="Select State"
                            AssociatedControlID="ddlState"
                            CssClass="form-label fw-semibold">
                        </asp:Label>

                        <asp:DropDownList ID="ddlState" runat="server"
                            CssClass="form-select"
                            ValidationGroup="vgCity">
                        </asp:DropDownList>

                        <asp:CustomValidator ID="cvState" runat="server"
                            ControlToValidate="ddlState"
                            ErrorMessage="Please select a state."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="vgCity"
                            OnServerValidate="cvState_ServerValidate">
                        </asp:CustomValidator>

                    </div>

                    <!-- City ID -->
                    <div class="mb-3">

                        <asp:Label ID="lblCityID" runat="server"
                            Text="City ID"
                            AssociatedControlID="txtCityID"
                            CssClass="form-label fw-semibold">
                        </asp:Label>

                        <asp:TextBox ID="txtCityID" runat="server"
                            ReadOnly="True"
                            CssClass="form-control bg-light"
                            ValidationGroup="vgCity">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvCityID" runat="server"
                            ControlToValidate="txtCityID"
                            ErrorMessage="City ID is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="vgCity">
                        </asp:RequiredFieldValidator>

                    </div>

                    <!-- City Name -->
                    <div class="mb-4">

                        <asp:Label ID="lblCityName" runat="server"
                            Text="City Name"
                            AssociatedControlID="txtCityName"
                            CssClass="form-label fw-semibold">
                        </asp:Label>

                        <asp:TextBox ID="txtCityName" runat="server"
                            CssClass="form-control"
                            placeholder="Enter city name"
                            ValidationGroup="vgCity">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvCityName" runat="server"
                            ControlToValidate="txtCityName"
                            ErrorMessage="City Name is required."
                            CssClass="text-danger small"
                            Display="Dynamic"
                            ValidationGroup="vgCity">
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
                            ValidationGroup="vgCity" />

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