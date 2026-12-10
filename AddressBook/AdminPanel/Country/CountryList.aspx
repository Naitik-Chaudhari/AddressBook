<%@ Page Title="Country List" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="CountryList.aspx.cs" Inherits="AddressBook.AdminPanel.Country.CountryList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">

    <div class="card shadow-sm border-0">

        <!-- Card Header -->
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center py-3">
            <h4 class="mb-0">Country Management</h4>

            <asp:Button ID="btnAddCountry" runat="server"
                Text="+ Add New Country"
                CssClass="btn btn-light btn-sm fw-semibold"
                OnClick="btnAddCountry_Click" />
        </div>

        <div class="card-body">

            <!-- Message -->
            <asp:Label ID="lblMessage" runat="server"
                CssClass="text-success fw-semibold d-block mb-3"
                Visible="True">
            </asp:Label>

            <!-- Country Grid -->
            <div class="table-responsive">

                <asp:GridView ID="gvCountryList" runat="server"
                    AutoGenerateColumns="False"
                    OnRowCommand="gvCountryList_RowCommand"
                    CssClass="table table-bordered table-striped table-hover align-middle mb-0"
                    GridLines="None"
                    HeaderStyle-CssClass="table-dark"
                    RowStyle-CssClass="align-middle"
                    EmptyDataText="No country records found.">

                    <Columns>

                        <asp:TemplateField HeaderText="No." ItemStyle-Width="70px">
                            <ItemTemplate>
                                <%# Container.DataItemIndex + 1 %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="CountryID"
                            HeaderText="Country ID"
                            SortExpression="CountryID"
                            Visible="false" />

                        <asp:BoundField DataField="CountryName"
                            HeaderText="Country Name"
                            SortExpression="CountryName" />

                        <asp:TemplateField HeaderText="Actions" ItemStyle-Width="200px">
                            <ItemTemplate>

                                <asp:Button ID="btnEdit" runat="server"
                                    Text="Edit"
                                    CommandName="EditRecord"
                                    CommandArgument='<%# Eval("CountryID") %>'
                                    CssClass="btn btn-sm btn-outline-primary me-2" />

                                <asp:Button ID="btnDelete" runat="server"
                                    Text="Delete"
                                    CommandName="DeleteRecord"
                                    CommandArgument='<%# Eval("CountryID") %>'
                                    CssClass="btn btn-sm btn-outline-danger"
                                    OnClientClick="return confirm('Are you sure you want to delete this country?');" />

                                <asp:Label ID="lblNoState" runat="server"
                                    Text='<%# Eval("NoState") %>'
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