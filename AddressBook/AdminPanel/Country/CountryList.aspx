<%@ Page Title="" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="CountryList.aspx.cs" Inherits="AddressBook.AdminPanel.Country.CountryList" %>
<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">
    <div class="row">
        <h2>Country List</h2>

        <asp:Button ID="btnAddCountry" runat="server" Text="Add New Country" OnClick="btnAddCountry_Click" />
        <br />
        <br />

        <asp:Label ID="lblMessage" runat="server" ForeColor="Green" Visible="True"></asp:Label>
        <asp:GridView ID="gvCountryList" runat="server" AutoGenerateColumns="False" OnRowCommand="gvCountryList_RowCommand">
        <Columns>
             <asp:TemplateField>
                <ItemTemplate>
                     <%#Container.DataItemIndex+1 %>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="CountryID" HeaderText="Country ID" SortExpression="CountryID" Visible="false" />
            <asp:BoundField DataField="CountryName" HeaderText="Country Name" SortExpression="CountryName" />
            <asp:TemplateField HeaderText="Delete">
                <ItemTemplate>
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="DeleteRecord" CommandArgument='<%# Eval("CountryID") %>' />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Edit">
                <itemtemplate>
                    <asp:Button ID="btnEdit" runat="server" Text="Edit" CommandName="EditRecord" CommandArgument='<%# Eval("CountryID") %>' />
                </itemtemplate>
            </asp:TemplateField>
        </Columns>
        </asp:GridView>
    </div>
</asp:Content>
