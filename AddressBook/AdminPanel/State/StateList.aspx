<%@ Page Title="" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="StateList.aspx.cs" Inherits="AddressBook.AdminPanel.State.StateList" %>
<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">
    <h2>State List</h2>
    
    <asp:Button ID="btnAddState" runat="server" Text="Add New State" OnClick="btnAddState_Click" />
    <br />
    <br />

    <asp:Label ID="lblMessage" runat="server" ForeColor="Green" Visible="True"></asp:Label>
    <br />
    <asp:DropDownList ID="ddlCountryFilter" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlCountryFilter_SelectedIndexChanged">
    </asp:DropDownList>

    <asp:GridView ID="gvStateList" runat="server" AutoGenerateColumns="False" OnRowCommand="gvStateList_RowCommand">
        <Columns>
             <asp:TemplateField>
                <ItemTemplate>
                     <%#Container.DataItemIndex+1 %>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="StateID" HeaderText="State ID" SortExpression="StateID" Visible="false" />
            <asp:BoundField DataField="StateName" HeaderText="State Name" SortExpression="StateName" />
            <asp:BoundField DataField="CountryName" HeaderText="Country Name" SortExpression="CountryName" />
            <asp:TemplateField HeaderText="Delete">
                <ItemTemplate>
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="DeleteRecord" CommandArgument='<%# Eval("StateID") %>' />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Edit">
                <ItemTemplate>
                    <asp:Button ID="btnEdit" runat="server" Text="Edit" CommandName="EditRecord" CommandArgument='<%# Eval("StateID") %>' />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
        </asp:GridView>
</asp:Content>
