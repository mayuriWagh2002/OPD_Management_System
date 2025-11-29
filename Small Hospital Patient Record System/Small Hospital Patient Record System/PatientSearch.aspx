    <%@ Page Title="Search Patient History" Language="C#" MasterPageFile="~/MainMaster.Master" AutoEventWireup="true" CodeBehind="PatientSearch.aspx.cs" Inherits="Small_Hospital_Patient_Record_System.PatientSearch" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-grid { display: grid; gap: 16px }
        /* CHANGED: Adjusted grid for 3 filter items */
        .form-filters { grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)) }
        .form-label { font-size: 13px; font-weight: 700; margin-bottom: 4px; color: #111827 }
        .form-control { width: 100%; border: 1px solid #e5e7eb; border-radius: 12px; padding: 10px 12px; font-size: 14px }
        
        .results-table { width: 100% }
        /* CHANGED: Updated to a 4-column layout */
        .results-row { display: grid; grid-template-columns: 1.5fr 1fr 1fr .5fr; align-items: center; padding: 14px 8px; border-top: 1px solid #e5e7eb }
        .results-head { font-weight: 700; color: #374151; background: #fff }
        
        .patient-name { font-weight: 700 }
        .patient-sub { font-size: 12px; color: #6b7280 }
        
        .btn-pill { background: #f9fafb; color: #111827; border: 1px solid #e5e7eb; border-radius: 999px; padding: 6px 12px; font-weight: 600; cursor: pointer; text-decoration:none; }
        .btn { background: #111827; color: #fff; border: none; border-radius: 10px; padding: 10px 14px; font-weight: 600; cursor: pointer }
        .btn.secondary { background: #f3f4f6; color: #111827; border: 1px solid #e5e7eb }
        
        .mb-6 { margin-bottom: 24px } .mb-4 { margin-bottom: 16px } .mb-2 { margin-bottom: 8px } .mt-4 { margin-top: 16px }
        .card { background: #fff; border: 1px solid #e5e7eb; border-radius: 14px; padding: 16px }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageHeading" runat="server">
    Patient Search
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

    <div class="card mb-6">
        <h3 class="mb-4">Search Filters</h3>
        <div class="form-grid form-filters">
            <div>
                <label class="form-label" for="<%= txtQuery.ClientID %>">Search</label>
                <asp:TextBox ID="txtQuery" runat="server" CssClass="form-control" placeholder="Search by name or phone" />
            </div>
            <div>
                <label class="form-label" for="<%= txtFrom.ClientID %>">From Date</label>
                <asp:TextBox ID="txtFrom" runat="server" CssClass="form-control" TextMode="Date" />
            </div>
            <div>
                <label class="form-label" for="<%= txtTo.ClientID %>">To Date</label>
                <asp:TextBox ID="txtTo" runat="server" CssClass="form-control" TextMode="Date" />
            </div>
            </div>

        <div class="mt-4" style="display: flex; gap: 10px; flex-wrap: wrap">
            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn" OnClick="btnSearch_Click" />
            <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn secondary" OnClick="btnReset_Click" UseSubmitBehavior="false" CausesValidation="false" />
        </div>
    </div>

    <div class="card">
        <h3 class="mb-2">
            Search Results (<asp:Literal ID="litCount" runat="server" Text="0"></asp:Literal> patients)
        </h3>

        <div class="results-row results-head" role="row">
            <div>Patient</div>
            <div>Phone</div>
            <div>Visit Date</div>
            <div></div>
        </div>

        <asp:Repeater ID="rptResults" runat="server" OnItemCommand="rptResults_ItemCommand">
            <ItemTemplate>
                <div class="results-row" role="row">
                    <div>
                        <div class="patient-name"><%# Eval("Name") %></div>
                        <div class="patient-sub"><%# Eval("Age") %> years, <%# Eval("Gender") %></div>
                    </div>
                    <div><%# Eval("Phone") %></div>
                    <div><%# Convert.ToDateTime(Eval("VisitDate")).ToString("dd MMM yyyy") %></div>
                    <div>
                        <asp:LinkButton ID="btnOpen" runat="server" CssClass="btn-pill" CommandName="open" CommandArgument='<%# Eval("PatientId") %>'>Open</asp:LinkButton>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="results-row">
            <div class="patient-sub" style="grid-column: 1 / -1;">No patients found.</div>
        </asp:Panel>
    </div>

</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="FooterScripts" runat="server">
   
</asp:Content>