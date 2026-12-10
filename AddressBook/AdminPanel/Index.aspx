<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/content/AddressBook.Master" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="AddressBook.AdminPanel.Index" %>

<asp:Content ID="Content1" ContentPlaceHolderID="cphHead" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="cphMainContent" runat="server">

    <!-- Dashboard Heading -->
    <div class="mb-4">
        <h2 class="fw-bold text-dark">Admin Dashboard</h2>
        <p class="text-muted">Manage countries, states and cities from here.</p>
        <asp:Label ID="lblMessage" runat="server" CssClass="text-success fw-semibold"></asp:Label>
    </div>

    <!-- Dashboard Cards -->
    <div class="row g-4">

        <!-- Country Card -->
        <div class="col-md-4">
            <div class="card shadow-sm border-0 h-100">
                <div class="card-body text-center p-4">
                    <h4 class="card-title fw-bold">Countries</h4>
                    <p class="card-text text-muted">
                        View and manage country records.
                    </p>

                    <asp:Button ID="btnCountry" runat="server"
                        Text="Country List"
                        CssClass="btn btn-primary w-100"
                        PostBackUrl="~/AdminPanel/Country/CountryList.aspx" />
                </div>
            </div>
        </div>

        <!-- State Card -->
        <div class="col-md-4">
            <div class="card shadow-sm border-0 h-100">
                <div class="card-body text-center p-4">
                    <h4 class="card-title fw-bold">States</h4>
                    <p class="card-text text-muted">
                        View and manage state records.
                    </p>

                    <asp:Button ID="btnState" runat="server"
                        Text="State List"
                        CssClass="btn btn-success w-100"
                        PostBackUrl="~/AdminPanel/State/StateList.aspx" />
                </div>
            </div>
        </div>

        <!-- City Card -->
        <div class="col-md-4">
            <div class="card shadow-sm border-0 h-100">
                <div class="card-body text-center p-4">
                    <h4 class="card-title fw-bold">Cities</h4>
                    <p class="card-text text-muted">
                        View and manage city records.
                    </p>

                    <asp:Button ID="btnCity" runat="server"
                        Text="City List"
                        CssClass="btn btn-warning w-100"
                        PostBackUrl="~/AdminPanel/City/CityList.aspx" />
                </div>
            </div>
        </div>

    </div>

</asp:Content>