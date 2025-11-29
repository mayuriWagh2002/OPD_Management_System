<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.Master"
    AutoEventWireup="true" CodeBehind="FitnessHistory.aspx.cs"
    Inherits="Small_Hospital_Patient_Record_System.FitnessHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .page-wrap {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px 10px 60px;
        }

        .card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(15, 23, 42, 0.06);
            overflow: hidden;
        }

        .card-header {
            padding: 14px 16px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: linear-gradient(90deg, #0f766e, #14b8a6);
            color: #fff;
            flex-wrap: wrap;
        }

        .card-header h3 {
            margin: 0;
            font-size: 1.1rem;
            font-weight: 600;
        }

        .search-box {
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .search-input {
            padding: 6px 10px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            width: 200px;
            font-size: 0.9rem;
        }

        .search-btn {
            background: #0ea5e9;
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
        }

        .search-btn:hover {
            background: #0284c7;
        }

        .grid {
            width: 100%;
            border-collapse: collapse;
        }

        .grid th {
            background: #f1f5f9;
            color: #0f172a;
            padding: 10px;
            font-weight: 600;
            border-bottom: 1px solid #e2e8f0;
            text-align: left;
        }

        .grid td {
            padding: 10px;
            border-bottom: 1px solid #f1f5f9;
            font-size: 0.95rem;
        }

        .btn-print {
            background: #0ea5e9;
            color: #fff;
            padding: 5px 10px;
            border-radius: 6px;
            border: none;
            font-size: .78rem;
            cursor: pointer;
        }

        .btn-delete {
            background: #ef4444;
            color: #fff;
            padding: 5px 10px;
            border-radius: 6px;
            border: none;
            font-size: .78rem;
            cursor: pointer;
        }

        .btn-delete:hover {
            background: #dc2626;
        }

        .btn-print:hover {
            background: #0284c7;
        }

        .empty-box {
            padding: 20px;
            text-align: center;
            color: #475569;
        }

        .action-cell {
            white-space: nowrap;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageHeading" runat="server">
    Fitness Certificate History
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-wrap">
        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" Visible="false"></asp:Label>

        <asp:Panel ID="pnlTable" runat="server" Visible="false" CssClass="card">
            <div class="card-header">
                <h3>Medical Fitness Certificates</h3>

                <div class="search-box">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input" placeholder="Search by name or type"></asp:TextBox>
                    <asp:Button ID="btnSearch" runat="server" CssClass="search-btn" Text="Search" OnClick="btnSearch_Click" />
                    <asp:Button ID="btnReset" runat="server" CssClass="search-btn" Text="Reset" OnClick="btnReset_Click" />
                </div>
            </div>

            <asp:GridView ID="gvFitnessHistory" runat="server"
                AutoGenerateColumns="False"
                CssClass="grid"
                OnRowCommand="gvFitnessHistory_RowCommand"
                DataKeyNames="CertificateId">
                <Columns>
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnPrint" runat="server"
                                CommandName="PrintRow"
                                CommandArgument='<%# Eval("CertificateId") %>'
                                CssClass="btn-print">Print</asp:LinkButton>

                            <asp:LinkButton ID="btnDelete" runat="server"
                                CommandName="DeleteRow"
                                CommandArgument='<%# Eval("CertificateId") %>'
                                CssClass="btn-delete"
                                OnClientClick="return confirm('Delete this certificate permanently?');">
                                Delete
                            </asp:LinkButton>
                        </ItemTemplate>
                        <ItemStyle CssClass="action-cell" />
                    </asp:TemplateField>

                    <asp:BoundField DataField="CertificateId" HeaderText="ID" />
                    <asp:BoundField DataField="PatientName" HeaderText="Patient" />
                    <asp:BoundField DataField="Age" HeaderText="Age" />
                    <asp:BoundField DataField="Gender" HeaderText="Gender" />
                    <asp:BoundField DataField="ExaminationDate"
                        HeaderText="Exam Date"
                        DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
                    <asp:BoundField DataField="FitnessType" HeaderText="Type" />
                    <asp:BoundField DataField="CreatedAt"
                        HeaderText="Created At"
                        DataFormatString="{0:dd MMM yyyy hh:mm tt}"
                        HtmlEncode="False" />
                </Columns>
            </asp:GridView>
        </asp:Panel>

        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="card">
            <div class="empty-box">No fitness certificates found.</div>
        </asp:Panel>
    </div>
</asp:Content>
