<%@ Page Title="" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="CityList.aspx.cs" Inherits="AddressBook.AdminPanel.City.CityList" %>
<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">
    <h2>City List</h2>

    <asp:Button ID="btnAddCity" runat="server" Text="Add New City" OnClick="btnAddCity_Click" />
    <br />
    <br />

    <asp:Label ID="lblMessage" runat="server" ForeColor="Green" Visible="True"></asp:Label>
    <br />
    <br />

    Select Country:&nbsp;&nbsp;
    <asp:DropDownList ID="ddlCountryFilter" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlCountryFilter_SelectedIndexChanged">
    </asp:DropDownList>
    <br />
    <br />

    Select State:&nbsp;&nbsp;
    <asp:DropDownList ID="ddlStateFilter" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlStateFilter_SelectedIndexChanged">
    </asp:DropDownList>
    <br />
    <br />
    
    <asp:GridView ID="gvCityList" runat="server" AutoGenerateColumns="False" OnRowCommand="gvCityList_RowCommand">
        <Columns>
             <asp:TemplateField>
                <ItemTemplate>
                     <%#Container.DataItemIndex+1 %>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="CityID" HeaderText="City ID" SortExpression="CityID" Visible="false" />
            <asp:BoundField DataField="CityName" HeaderText="City Name" SortExpression="CityName" />
            <asp:BoundField DataField="StateName" HeaderText="State Name" SortExpression="StateName" />
            <asp:BoundField DataField="CountryName" HeaderText="Country Name" SortExpression="CountryName" />
            <asp:TemplateField HeaderText="Delete">
                <ItemTemplate>
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="DeleteRecord" CommandArgument='<%# Eval("CityID") %>' />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Edit">
                <ItemTemplate>
                    <asp:Button ID="btnEdit" runat="server" Text="Edit" CommandName="EditRecord" CommandArgument='<%# Eval("CityID") %>' />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</asp:Content>
