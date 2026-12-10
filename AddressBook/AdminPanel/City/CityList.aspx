<%@ Page Title="City List" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="CityList.aspx.cs" Inherits="AddressBook.AdminPanel.City.CityList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">

    <div class="card shadow-sm border-0">

        <!-- Card Header -->
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center py-3">
            <h4 class="mb-0">City Management</h4>

            <asp:Button ID="btnAddCity" runat="server"
                Text="+ Add New City"
                CssClass="btn btn-light btn-sm fw-semibold"
                OnClick="btnAddCity_Click" />
        </div>

        <div class="card-body">

            <!-- Message -->
            <asp:Label ID="lblMessage" runat="server"
                CssClass="text-success fw-semibold d-block mb-3"
                Visible="True">
            </asp:Label>

            <!-- Filters -->
            <div class="row g-3 mb-4">

                <!-- Country Filter -->
                <div class="col-md-6 col-lg-4">
                    <asp:Label ID="lblCountryFilter" runat="server"
                        Text="Select Country"
                        AssociatedControlID="ddlCountryFilter"
                        CssClass="form-label fw-semibold">
                    </asp:Label>

                    <asp:DropDownList ID="ddlCountryFilter" runat="server"
                        CssClass="form-select"
                        AutoPostBack="true"
                        OnSelectedIndexChanged="ddlCountryFilter_SelectedIndexChanged">
                    </asp:DropDownList>
                </div>

                <!-- State Filter -->
                <div class="col-md-6 col-lg-4">
                    <asp:Label ID="lblStateFilter" runat="server"
                        Text="Select State"
                        AssociatedControlID="ddlStateFilter"
                        CssClass="form-label fw-semibold">
                    </asp:Label>

                    <asp:DropDownList ID="ddlStateFilter" runat="server"
                        CssClass="form-select"
                        AutoPostBack="true"
                        OnSelectedIndexChanged="ddlStateFilter_SelectedIndexChanged">
                    </asp:DropDownList>
                </div>

            </div>

            <!-- City Grid -->
            <div class="table-responsive">

                <asp:GridView ID="gvCityList" runat="server"
                    AutoGenerateColumns="False"
                    OnRowCommand="gvCityList_RowCommand"
                    CssClass="table table-bordered table-striped table-hover align-middle mb-0"
                    GridLines="None"
                    HeaderStyle-CssClass="table-dark"
                    RowStyle-CssClass="align-middle"
                    EmptyDataText="No city records found.">

                    <Columns>

                        <asp:TemplateField HeaderText="No." ItemStyle-Width="70px">
                            <ItemTemplate>
                                <%# Container.DataItemIndex + 1 %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="CityID"
                            HeaderText="City ID"
                            SortExpression="CityID"
                            Visible="false" />

                        <asp:BoundField DataField="CityName"
                            HeaderText="City Name"
                            SortExpression="CityName" />

                        <asp:BoundField DataField="StateName"
                            HeaderText="State Name"
                            SortExpression="StateName" />

                        <asp:BoundField DataField="CountryName"
                            HeaderText="Country Name"
                            SortExpression="CountryName" />

                        <asp:TemplateField HeaderText="Actions" ItemStyle-Width="200px">
                            <ItemTemplate>

                                <asp:Button ID="btnEdit" runat="server"
                                    Text="Edit"
                                    CommandName="EditRecord"
                                    CommandArgument='<%# Eval("CityID") %>'
                                    CssClass="btn btn-sm btn-outline-primary me-2" />

                                <asp:Button ID="btnDelete" runat="server"
                                    Text="Delete"
                                    CommandName="DeleteRecord"
                                    CommandArgument='<%# Eval("CityID") %>'
                                    CssClass="btn btn-sm btn-outline-danger"
                                    OnClientClick="return confirm('Are you sure you want to delete this city?');" />

                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>

        </div>
    </div>

</asp:Content>