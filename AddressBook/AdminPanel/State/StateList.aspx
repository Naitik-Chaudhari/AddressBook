<%@ Page Title="State List" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="StateList.aspx.cs" Inherits="AddressBook.AdminPanel.State.StateList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">

    <div class="card shadow-sm border-0">

        <!-- Card Header -->
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center py-3">
            <h4 class="mb-0">State Management</h4>

            <asp:Button ID="btnAddState" runat="server"
                Text="+ Add New State"
                CssClass="btn btn-light btn-sm fw-semibold"
                OnClick="btnAddState_Click" />
        </div>

        <div class="card-body">

            <!-- Message -->
            <asp:Label ID="lblMessage" runat="server"
                CssClass="text-success fw-semibold d-block mb-3"
                Visible="True">
            </asp:Label>

            <!-- Country Filter -->
            <div class="row mb-4">
                <div class="col-md-5 col-lg-4">

                    <asp:Label ID="lblCountryFilter" runat="server"
                        Text="Filter by Country"
                        AssociatedControlID="ddlCountryFilter"
                        CssClass="form-label fw-semibold">
                    </asp:Label>

                    <asp:DropDownList ID="ddlCountryFilter" runat="server"
                        CssClass="form-select"
                        AutoPostBack="true"
                        OnSelectedIndexChanged="ddlCountryFilter_SelectedIndexChanged">
                    </asp:DropDownList>

                </div>
            </div>

            <!-- State Grid -->
            <div class="table-responsive">

                <asp:GridView ID="gvStateList" runat="server"
                    AutoGenerateColumns="False"
                    OnRowCommand="gvStateList_RowCommand"
                    CssClass="table table-bordered table-striped table-hover align-middle mb-0"
                    GridLines="None"
                    HeaderStyle-CssClass="table-dark"
                    RowStyle-CssClass="align-middle"
                    EmptyDataText="No state records found.">

                    <Columns>

                        <asp:TemplateField HeaderText="No." ItemStyle-Width="70px">
                            <ItemTemplate>
                                <%# Container.DataItemIndex + 1 %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="StateID"
                            HeaderText="State ID"
                            SortExpression="StateID"
                            Visible="false" />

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
                                    CommandArgument='<%# Eval("StateID") %>'
                                    CssClass="btn btn-sm btn-outline-primary me-2" />

                                <asp:Button ID="btnDelete" runat="server"
                                    Text="Delete"
                                    CommandName="DeleteRecord"
                                    CommandArgument='<%# Eval("StateID") %>'
                                    CssClass="btn btn-sm btn-outline-danger"
                                    OnClientClick="return confirm('Are you sure you want to delete this state?');" />

                                <asp:Label ID="lblNoCity" runat="server"
                                    Text='<%# Eval("NoOfCity") %>'
                                    CssClass="d-none"
                                    Visible="false" />

                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>

        </div>
    </div>

</asp:Content>