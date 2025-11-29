<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.Master" AutoEventWireup="true" CodeBehind="IllnessHistory.aspx.cs" Inherits="Small_Hospital_Patient_Record_System.IllnessHistory" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* ====== Layout ====== */
        .page-wrap {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px 10px 60px;
        }

        /* ====== Card ====== */
        .card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(15, 23, 42, 0.08);
            overflow: hidden;
            transition: all 0.2s ease-in-out;
        }

        .card:hover {
            box-shadow: 0 8px 20px rgba(15, 23, 42, 0.12);
        }

        .card-header {
            padding: 14px 16px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            background: linear-gradient(90deg, #0f766e, #14b8a6);
            color: #fff;
        }

        .card-header h3 {
            margin: 0;
            font-size: 1.15rem;
            font-weight: 600;
            letter-spacing: 0.3px;
        }

        /* ====== Search Section ====== */
        .search-box {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
            justify-content: flex-end;
        }

        .search-input {
            padding: 6px 10px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            width: 220px;
            font-size: 0.9rem;
            outline: none;
        }

        .search-input:focus {
            border-color: #14b8a6;
            box-shadow: 0 0 3px #14b8a6;
        }

        .search-btn {
            background: #0ea5e9;
            color: white;
            border: none;
            padding: 7px 14px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            transition: 0.2s;
        }

        .search-btn:hover {
            background: #0284c7;
        }

        /* ====== Grid ====== */
        .grid {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.95rem;
        }

        .grid th, .grid td {
            padding: 10px 12px;
            border-bottom: 1px solid #e2e8f0;
            text-align: left;
        }

        .grid th {
            background: #f1f5f9;
            font-weight: 600;
            color: #0f172a;
        }

        .grid tr:hover {
            background: #f8fafc;
        }

        /* ====== Buttons ====== */
        .btn-print, .btn-delete {
            padding: 5px 10px;
            border-radius: 6px;
            border: none;
            font-size: 0.8rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .btn-print {
            background: #0ea5e9;
            color: #fff;
        }

        .btn-print:hover {
            background: #0284c7;
        }

        .btn-delete {
            background: #ef4444;
            color: #fff;
        }

        .btn-delete:hover {
            background: #dc2626;
        }

        .action-cell {
            white-space: nowrap;
        }

        /* ====== Empty State ====== */
        .empty-box {
            padding: 40px 20px;
            text-align: center;
            color: #475569;
            font-size: 1rem;
        }

        /* ====== Responsive ====== */
        @media (max-width: 768px) {
            .search-box {
                flex-direction: column;
                align-items: stretch;
            }

            .search-input {
                width: 100%;
            }

            .search-btn {
                width: 100%;
            }

            .grid th, .grid td {
                font-size: 0.85rem;
                padding: 8px;
            }
        }
        /* Keep text on a single line */
.nowrap-grid th,
.nowrap-grid td {
    white-space: nowrap !important;   /* Prevent line breaks */
}

/* Add horizontal scroll for overflow */
.table-scroll {
    overflow-x: auto;
    max-width: 100%;
}

/* Optional: Better scrollbar styling */
.table-scroll::-webkit-scrollbar {
    height: 8px;
}
.table-scroll::-webkit-scrollbar-thumb {
    background-color: #94a3b8;
    border-radius: 10px;
}
.table-scroll::-webkit-scrollbar-thumb:hover {
    background-color: #64748b;
}

    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageHeading" runat="server">
    Illness Certificate History
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-wrap">
        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" Visible="false"></asp:Label>

        <!-- ===== Certificate Table ===== -->
        <asp:Panel ID="pnlTable" runat="server" Visible="false" CssClass="card">
            <div class="card-header">
                <h3>Medical Illness Certificates</h3>

                <div class="search-box">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input" placeholder="Search by name or type"></asp:TextBox>
                    <asp:Button ID="btnSearch" runat="server" CssClass="search-btn" Text="Search" OnClick="btnSearch_Click" />
                    <asp:Button ID="btnReset" runat="server" CssClass="search-btn" Text="Reset" OnClick="btnReset_Click" />
                </div>
            </div>

            <!-- Add a scrollable wrapper --><div class="table-scroll">
    <asp:GridView ID="gvFitnessHistory" runat="server"
        AutoGenerateColumns="False"
        CssClass="grid nowrap-grid"
        OnRowCommand="gvFitnessHistory_RowCommand"
        DataKeyNames="CertificateId"
        GridLines="None">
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
            <asp:BoundField DataField="ExaminationDate" HeaderText="Exam Date"
                DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
            <asp:BoundField DataField="Illness" HeaderText="Illness" />
            <asp:BoundField DataField="UnfitFrom" HeaderText="From"
                DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
            <asp:BoundField DataField="UnfitTo" HeaderText="To"
                DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
            <asp:BoundField DataField="ResumeDate" HeaderText="Resume Date"
                DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
            <asp:BoundField DataField="CreatedAt" HeaderText="Created At"
                DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
        </Columns>
    </asp:GridView>
</div>


        </asp:Panel>

        <!-- ===== Empty State ===== -->
        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="card">
            <div class="empty-box">
                <i class="fas fa-info-circle" style="font-size: 1.5rem; color:#0ea5e9; margin-bottom:8px;"></i><br />
                No Illness certificates found.
            </div>
        </asp:Panel>
    </div>
</asp:Content>
