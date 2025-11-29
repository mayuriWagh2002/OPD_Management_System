<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/MainMaster.Master" AutoEventWireup="true" CodeBehind="PatientDashboard.aspx.cs" Inherits="Small_Hospital_Patient_Record_System.PatientDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   <style>
    body {
        background-image: url('download.png');
        background-size: cover;
        background-position: center center;
        background-attachment: fixed;
        color: #fff;
        margin: 0;
        padding: 0;
    }

    .dash-wrap { 
        max-width: 1000px; 
        margin: 0 auto; 
        padding: 16px 12px 32px; 
    }
    .dash-sub { 
        color: #64748b; 
        margin: 4px 0 18px; 
        font-size: 14px; 
    }

    /* Compact 4-column layout */
.cards { 
    display: grid; 
    grid-template-columns: repeat(4, 1fr); 
    gap: 10px; 
}
@media (max-width: 768px) { 
    .cards { grid-template-columns: 1fr; } 
}

.card {
    background: #fff; 
    border: 1px solid #e5e7eb; 
    border-radius: 8px;
    padding: 8px 6px; 
    box-shadow: 0 1px 4px rgba(0,0,0,.05);
    text-align: center;
    min-height: 80px;
}

.icon { 
    width: 18px; 
    height: 18px; 
    margin-bottom: 4px; 
    color: #0ea5e9; 
}

.metric { 
    font-size: 18px; 
    line-height: 1; 
    font-weight: 700; 
    color: #0b1220; 
}

.label { 
    color: #6b7280; 
    margin-top: 2px; 
    font-size: 11px; 
}

.cta-row { 
    display: flex; 
    justify-content: center;
    margin-top: 6px; 
}

.btn {
    display: inline-flex; 
    align-items: center; 
    justify-content: center;
    padding: 4px 8px; 
    border-radius: 6px; 
    border: 1px solid #e5e7eb;
    background: #fff; 
    color: #111827; 
    font-weight: 600; 
    font-size: 11px;
    cursor: pointer;
    transition: .18s; 
    text-decoration: none;
}
.btn:hover { transform: translateY(-1px); }
.btn-primary { 
    background: #0ea5e9; 
    color: #fff; 
    border-color: #0ea5e9; 
}
.btn-primary:hover { filter: brightness(.95); }

</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageHeading" runat="server">
    <h2 style="font-weight: bold; color: black;">Dashboard</h2>
</asp:Content>


<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-wrap">
        <div class="dash-sub">Overview of your practice</div>

        <div class="cards">
            <!-- Total Patients Card -->
            <div class="card">
                <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" aria-hidden="true" xmlns="http://www.w3.org/2000/svg">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                    <circle cx="8.5" cy="7" r="4"></circle>
                    <polyline points="17 11 19 13 23 9"></polyline>
                </svg>
                <div class="metric"><asp:Literal ID="litTotalPatients" runat="server" Text="0" /></div>
                <div class="label">Total Patients</div>
                <div class="cta-row">
            <asp:HyperLink ID="HyperLink1" runat="server" CssClass="btn btn-primary" NavigateUrl="AddPatient.aspx">Add Patient</asp:HyperLink>
        </div>
            </div>
            
            <!-- Cash Receipt Card -->
            <div class="card">
                <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" aria-hidden="true" xmlns="http://www.w3.org/2000/svg">
                    <path d="M12 2C8.13 2 5 5.13 5 8c0 1.9.78 3.6 2 4.8V18h4v-3h2v3h4v-5.2c1.22-1.2 2-2.9 2-4.8 0-2.87-3.13-6-7-6z"></path>
                </svg>
                <div class="metric"><asp:Literal ID="litTotalCashRecipt" runat="server" Text="0" /></div>
                <div class="label">Cash Receipt</div>
                <div class="cta-row">
            <asp:HyperLink ID="HyperLink2" runat="server" CssClass="btn btn-primary" NavigateUrl="~/AddPaymentReceipt.aspx">Add Cash Receipt</asp:HyperLink>
        </div>
            </div>

            <!-- Fitness Certificate Card -->
            <div class="card">
                <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" aria-hidden="true" xmlns="http://www.w3.org/2000/svg">
                    <path d="M12 2C8.13 2 5 5.13 5 8c0 1.9.78 3.6 2 4.8V18h4v-3h2v3h4v-5.2c1.22-1.2 2-2.9 2-4.8 0-2.87-3.13-6-7-6z"></path>
                </svg>
                <div class="metric"><asp:Literal ID="litTotalFitnessCertificate" runat="server" Text="0" /></div>
                <div class="label">Fitness Certificate</div>
                 <div class="cta-row">
            <asp:HyperLink ID="HyperLink3" runat="server" CssClass="btn btn-primary" NavigateUrl="~/AddFitness.aspx">Add Fitness Certificate</asp:HyperLink>
        </div>
            </div>

            <!-- Illness Certificate Card -->
            <div class="card">
                <svg class="icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" aria-hidden="true" xmlns="http://www.w3.org/2000/svg">
                    <path d="M12 2C8.13 2 5 5.13 5 8c0 1.9.78 3.6 2 4.8V18h4v-3h2v3h4v-5.2c1.22-1.2 2-2.9 2-4.8 0-2.87-3.13-6-7-6z"></path>
                    
                </svg>
                <div class="metric"><asp:Literal ID="litTotalIllnessCertificate" runat="server" Text="0" /></div>
                <div class="label">Illness Certificate</div>
                <div class="cta-row">
            <asp:HyperLink ID="lnkAddPatient4" runat="server" CssClass="btn btn-primary" NavigateUrl="~/AddIllness.aspx">Add Illness Certificate </asp:HyperLink>
        </div>
            </div>
        </div>

        
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="FooterScripts" runat="server">
</asp:Content>