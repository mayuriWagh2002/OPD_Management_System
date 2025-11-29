<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.Master" AutoEventWireup="true" CodeBehind="PatientDetails.aspx.cs" Inherits="Small_Hospital_Patient_Record_System.PatientDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .page-wrap {
            max-width: 900px;
            margin: 0 auto;
            padding: 16px 8px 56px;
        }

        .subhead {
            color: #475569;
            margin-top: 24px;
            margin-bottom: 12px;
            font-size: 1.25rem;
            font-weight: 600;
            border-bottom: 1px solid #e2e8f0;
            padding-bottom: 8px;
        }

        /* Main Patient Info Card */
        .patient-card {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 20px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 16px;
        }

        .info-item .label {
            font-size: 0.8rem;
            color: #64748b;
            margin-bottom: 4px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .info-item .value {
            font-size: 1rem;
            font-weight: 600;
            color: #1e293b;
        }

        /* Visit History Cards */
        .visit-card {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            margin-bottom: 20px;
            overflow: hidden;
        }

        .visit-hd {
            padding: 14px 16px;
            background: #f8fafc;
            border-bottom: 1px solid #e2e8f0;
            font-weight: 700;
            font-size: 1.1rem;
            color: #0f172a;
        }

        .visit-bd {
            padding: 20px;
        }

        .section-title {
            font-weight: 600;
            font-size: 1rem;
            margin-top: 20px;
            margin-bottom: 12px;
            color: #334155;
        }

            .section-title:first-child {
                margin-top: 0;
            }

        .details-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 20px;
        }

        .text-block {
            font-size: 0.95rem;
            line-height: 1.6;
            color: #334155;
            white-space: pre-wrap;
        }

        /* Medicine Table */
        .med-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 12px;
        }

            .med-table th, .med-table td {
                text-align: left;
                padding: 10px;
                border-bottom: 1px solid #f1f5f9;
            }

            .med-table th {
                font-size: 0.8rem;
                color: #64748b;
            }

            .med-table td {
                font-size: 0.9rem;
                color: #1e293b;
            }

        .med-name {
            font-weight: 600;
        }

        .med-notes {
            font-size: 0.85rem;
            color: #475569;
            display: block;
        }

        .visit-hd {
            display: flex;
            justify-content: space-between; /* Aligns the text and button to opposite sides */
            align-items: center;
            padding: 14px 16px;
            background: #f8fafc;
            border-bottom: 1px solid #e2e8f0;
            font-weight: 700;
            font-size: 1.1rem;
            color: #0f172a;
        }

        .add-visit-btn {
            padding: 6px 12px;
            background-color: #0ea5e9;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 0.9rem;
            cursor: pointer;
            font-weight: 600;
        }

            .add-visit-btn:hover {
                background-color: #0c7cd5;
            }

        .print-btn {
            padding: 6px 12px;
            background-color: #10b981;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 0.9rem;
            cursor: pointer;
            font-weight: 600;
            margin-left: 8px;
        }

            .print-btn:hover {
                background-color: #0ca06e;
            }

        .del-btn {
            padding: 6px 12px;
            background: #ef4444;
            color: #fff;
            border: none;
            border-radius: 6px;
            font-size: .9rem;
            font-weight: 600;
            cursor: pointer;
            margin-left: 8px;
        }

            .del-btn:hover {
                background: #dc2626;
            }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageHeading" runat="server">
    Last History of Patient 
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-wrap">
        <asp:Panel ID="pnlNotFound" runat="server" Visible="false">
            <div class="patient-card">Patient not found or ID is invalid.</div>
        </asp:Panel>

        <asp:Panel ID="pnlPatientDetails" runat="server" Visible="false">
            <div class="patient-card">
                <div class="info-item">
                    <div class="label">Patient Name</div>
                    <div class="value">
                        <asp:Literal ID="litPatientName" runat="server"></asp:Literal>
                    </div>
                </div>
                <div class="info-item">
                    <div class="label">Age</div>
                    <div class="value">
                        <asp:Literal ID="litAge" runat="server"></asp:Literal>
                    </div>
                </div>
                <div class="info-item">
                    <div class="label">Gender</div>
                    <div class="value">
                        <asp:Literal ID="litGender" runat="server"></asp:Literal>
                    </div>
                </div>
                <div class="info-item">
                    <div class="label">Phone</div>
                    <div class="value">
                        <asp:Literal ID="litPhone" runat="server"></asp:Literal>
                    </div>
                </div>
            </div>

           <h2 class="subhead">Last Visit History</h2>

            <asp:Repeater ID="rptHistory" runat="server">
                <ItemTemplate>
                    <div class="visit-card">

                        <div class="visit-hd">
                            <span>Visit Date: <%# Convert.ToDateTime(Eval("VisitDate")).ToString("dd MMMM yyyy") %></span>

                              <div class="visit-hd">
        <asp:LinkButton ID="btnAddVisit" runat="server"
            CssClass="add-visit-btn"
            CommandName="AddVisit"
            CommandArgument='<%# Eval("PatientId") %>'
            OnCommand="AddVisit_Click">
                         + Add Visit
        </asp:LinkButton>

        <asp:LinkButton ID="btnPrintVisit" runat="server"
            CssClass="print-btn"
            CommandName="PrintVisit"
            CommandArgument='<%# Eval("PrescriptionId") %>'
            OnCommand="PrintVisit_Click">
                            🖨 Print
        </asp:LinkButton>
        <asp:LinkButton ID="btnDeletePatient" runat="server"
            CssClass="del-btn"
            OnClientClick="return confirm('Delete this patient and ALL visits permanently? This cannot be undone.');"
            OnClick="DeletePatient_Click">
                         🗑 Delete Patient (All Data)
        </asp:LinkButton>
</div>
                        </div>

                        <div class="visit-bd">
                            <!-- Past History Section -->
                            <div class="section-title">Past History</div>
                            <p class="text-block"><%# Eval("PastHistory") %></p>
                            <hr>
                            <!-- Divider Line -->

                            <!-- Allergies Section -->
                            <div class="section-title">Allergies</div>
                            <p class="text-block"><%# Eval("Allergies") %></p>
                            <hr>
                            <!-- Divider Line -->

                            <!-- Vitals Section -->
                            <div class="section-title">Vitals</div>
                            <div class="details-grid">
                                <div class="info-item">
                                    <div class="label">BP (mmHg)</div>
                                    <div class="value"><%# Eval("BP") %></div>
                                </div>
                                <div class="info-item">
                                    <div class="label">Pulse (/min)</div>
                                    <div class="value"><%# Eval("Pulse") %></div>
                                </div>
                                <div class="info-item">
                                    <div class="label">Weight (kg)</div>
                                    <div class="value"><%# Eval("Weight") %></div>
                                </div>
                                <div class="info-item">
                                    <div class="label">SPO2 (%)</div>
                                    <div class="value"><%# Eval("SPO2") %></div>
                                </div>
                                <div class="info-item">
                                    <div class="label">Temp (°F)</div>
                                    <div class="value"><%# Eval("Temperature") %></div>
                                </div>
                                <div class="info-item">
                                    <div class="label">Height (cm)</div>
                                    <div class="value"><%# Eval("Height") %></div>
                                </div>
                            </div>
                            <hr>
                            <!-- Divider Line -->

                            <!-- Patient Complaints Section -->
                            <div class="section-title">Patient Complaints</div>
                            <p class="text-block"><%# Eval("Complaints") %></p>
                            <hr>
                            <!-- Divider Line -->

                            <!-- New Sections: O/E, Quick Note, Diagnosis -->
                            <div class="section-title">O/E (Systemic Examination)</div>
                            <p class="text-block"><%# Eval("SystemicExamination") %></p>
                            <hr>
                            <!-- Divider Line -->

                            <div class="section-title">Quick Note</div>
                            <p class="text-block"><%# Eval("QuickNote") %></p>
                            <hr>
                            <!-- Divider Line -->

                            <div class="section-title">Diagnosis</div>
                            <p class="text-block"><%# Eval("Diagnosis") %></p>
                            <hr>
                            <!-- Divider Line -->

                            <!-- Medicines Section -->
                            <div class="section-title">℞ Medicines</div>
                            <table class="med-table">
                                <thead>
                                    <tr>
                                        <th>Medicine</th>
                                        <th>Dosage</th>
                                        <th>Timing</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptMeds" runat="server" DataSource='<%# Eval("Medicines") %>'>
                                        <ItemTemplate>
                                            <tr>
                                                <td>
                                                    <span class="med-name"><%# Eval("DrugName") %></span>
                                                    <span class="med-notes"><%# Eval("PresetNote") %></span>
                                                </td>
                                                <td><%# Eval("Dosage") %></td>
                                                <td><%# Eval("Timing") %></td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </tbody>
                            </table>
                            <hr>
                            <!-- Divider Line -->

                            <!-- Additional Details Section -->
                            <div class="section-title">Additional Details</div>
                            <div class="details-grid">
                                <div>
                                    <div class="label">Suggestions</div>
                                    <p class="text-block"><%# Eval("Suggestions") %></p>
                                </div>
                            </div>
                            <div class="details-grid">
                                <div>
                                    <div class="label">Investigations</div>
                                    <p class="text-block"><%# Eval("Investigations") %></p>
                                </div>
                            </div>
                            <hr>
                            <div class="details-grid">
                                <div>
                                    <div class="label">OPD Medicine</div>
                                    <p class="text-block"><%# Eval("OPDMedicine") %></p>
                                </div>
                            </div>
                            <hr>
                            <!-- Divider Line -->

                            <!-- Follow-up Section -->
                            <div class="section-title">Follow-up/फेरतपासणी </div>
                            <p class="text-block"><%# Eval("FollowUp") %></p>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlNoVisits" runat="server" Visible="false">
                <div class="visit-card">
                    <div class="visit-bd">No visit history found for this patient.</div>
                </div>
            </asp:Panel>
        </asp:Panel>
    </div>
    <!-- Edit Visit Modal -->
    <asp:Panel ID="pnlEditVisit" runat="server" CssClass="modal" Style="display: none;">
        <div class="modal-content">
            <div class="modal-header">
                <h5>Edit Visit History</h5>
                <button type="button" onclick="closeModal()">Close</button>
            </div>
            <div class="modal-body">
                <label for="txtVisitDate">Visit Date:</label>
                <input type="date" id="txtVisitDate" class="form-control" />

                <label for="txtDiagnosis">Diagnosis:</label>
                <input type="text" id="txtDiagnosis" class="form-control" />

                <label for="txtBP">BP (mmHg):</label>
                <input type="text" id="txtBP" class="form-control" />

                <label for="txtPulse">Pulse (/min):</label>
                <input type="text" id="txtPulse" class="form-control" />

                <label for="txtWeight">Weight (kg):</label>
                <input type="text" id="txtWeight" class="form-control" />

                <label for="txtFollowUp">Follow-Up Days:</label>
                <input type="text" id="txtFollowUp" class="form-control" />

                <label for="txtNotes">Notes:</label>
                <textarea id="txtNotes" class="form-control"></textarea>

                <label for="txtOPD">OPD Medicines:</label>
                <textarea id="txtOPD" class="form-control"></textarea>

                <label for="txtPastHistory">Past History:</label>
                <textarea id="txtPastHistory" class="form-control"></textarea>

                <label for="txtAllergies">Allergies:</label>
                <textarea id="txtAllergies" class="form-control"></textarea>
            </div>
            <div class="modal-footer">
                <button type="button" onclick="saveChanges()">Save Changes</button>
            </div>
        </div>
    </asp:Panel>

</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="FooterScripts" runat="server">
    <script>
        function closeModal() {
            document.getElementById('<%= pnlEditVisit.ClientID %>').style.display = 'none';
        }

    </script>
</asp:Content>
