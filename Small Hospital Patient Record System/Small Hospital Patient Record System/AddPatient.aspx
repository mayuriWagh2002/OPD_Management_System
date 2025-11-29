<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.Master" AutoEventWireup="true"
    CodeBehind="AddPatient.aspx.cs"
    Inherits="Small_Hospital_Patient_Record_System.AddPatient" %>

<asp:Content ID="Head" ContentPlaceHolderID="head" runat="server">
    <style>
        :root {
            --muted: #64748b;
            --border: #e5e7eb;
            --ring: #bae6fd;
            --card: #fff;
            --primary: #0ea5e9;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
        }

        .control-sm {
            font-size: 13px;
            padding: 6px 10px;
            max-width: 180px;
            height: 38px;
        }

        label {
            font-size: 12px;
            color: var(--muted);
            display: block;
            margin-bottom: 6px;
            font-weight: 500;
        }

        .control {
            width: 100%;
            padding: 8px 12px;
            font-size: 14px;
            /* background-color: #f8fafc;*/
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            transition: all 0.2s ease;
            background-color: #eef2f7; /* darker than #f8fafc */
            border-color: #000 !important;
            color: #0f172a;
        }

            .control:focus {
                outline: none;
                /*   border-color: var(--primary);*/
                background-color: #dde3ea; /* keep dark even on focus */
                border-color: #94a3b8; /* stronger border */
                color: #0b1220;
            }

        textarea.control {
            min-height: 80px;
            resize: vertical;
        }

        .page-wrap {
            max-width: 1120px;
            margin: 0 auto;
            padding: 10px 8px 48px;
        }

        .subhead {
            color: var(--muted);
            margin: -8px 0 12px;
            font-size: 0.9em;
        }
        /*  .search-card {
            background: #f8fbff;
            border: 1px solid var(--border);
            border-radius: 12px;
            padding: 16px;
        }
        .search-title {
            font-weight: 700;
            margin-bottom: 10px;
        }
        .search-wrap {
            position: relative;
        }
        .search-icon {
            position: absolute;
            right: 14px;
            top: 50%;
            transform: translateY(-50%);
            opacity: .6;
        }*/
        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            padding: 10px 18px;
            font-size: 0.9rem;
            font-weight: 600;
            border-radius: 8px;
            cursor: pointer;
            border: 1px solid transparent;
            transition: all 0.2s ease;
        }

            .btn:hover {
                transform: translateY(-2px);
                box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            }

        .btn-save {
            background: linear-gradient(180deg, #0ea5e9, #0284c7);
            color: #fff;
            border-color: #0284c7;
        }

        .btn-ghost {
            background: #fff;
            color: #334155;
            border-color: #e2e8f0;
        }

            .btn-ghost:hover {
                background-color: #f8fafc;
                border-color: #cbd5e1;
                box-shadow: none;
            }

        .section {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 12px;
            margin-top: 14px;
            overflow: hidden;
        }

        .section-hd {
            padding: 14px 16px;
            border-bottom: 1px solid #eef2f7;
            font-weight: 700;
        }

        .section-bd {
            padding: 14px 16px;
        }

        .divider {
            height: 1px;
            background: #eef2f7;
            margin: 24px -16px;
        }

        .grid {
            display: grid;
            gap: 16px;
        }
            /* Only vitals row inputs darker */
            .grid.cols-6 .control {
                background-color: #eef2f7;
                border-color: #cbd5e1;
                color: #0f172a;
            }

                .grid.cols-6 .control:focus {
                    background-color: #cfd6de;
                }


        .cols-4 {
            grid-template-columns: repeat(4, 1fr);
        }

        .cols-6 {
            grid-template-columns: repeat(6, 1fr);
        }

        .cols-2 {
            grid-template-columns: repeat(2, 1fr);
        }

        .dictation-controls {
            display: flex;
            gap: 8px;
            align-items: center;
        }

        .row-title-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 6px;
        }

        .row-title {
            font-weight: 700;
        }

        .btn-mic {
            display: inline-flex;
            justify-content: center;
            align-items: center;
            border: 1px solid var(--border);
            background-color: #fff;
            color: #334155;
            border-radius: 8px;
            width: 38px;
            height: 38px;
            flex-shrink: 0;
            cursor: pointer;
            transition: all 0.2s ease;
        }

            .btn-mic.is-listening {
                background-color: #fee2e2;
                border-color: #fca5a5;
                color: #b91c1c;
                animation: pulse 1.5s infinite;
            }

        .actions {
            display: flex;
            gap: 14px;
            margin-top: 24px;
        }

            .actions .btn {
                flex-grow: 1;
            }

        .chips {
            display: flex;
            gap: 12px;
            align-items: center;
        }

        .chip, .rad {
            display: inline-flex;
            gap: 6px;
            align-items: center;
            font-size: 14px;
        }

        .tiny {
            font-size: 12px;
        }
        /* === MEDICINE SECTION STYLES === */
        .med-head {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
        }

        .med-box {
            border: 1px solid var(--border);
            border-radius: 12px;
            padding: 16px;
            background: #fdfefe;
        }
        /* Grid container for the medicine section */
        .med-grid-inputs {
            display: grid;
            grid-template-columns: repeat(2, 1fr); /* Default to 2 columns for small screens */
            gap: 16px;
        }
        /* Define column spans for individual elements */
        .med-item {
            display: flex;
            flex-direction: column;
        }

            .med-item label {
                font-weight: 600;
                margin-bottom: 8px;
            }

            .med-item input, .med-item select {
                width: 100%;
            }
        /* Responsive adjustments */
        @media (max-width: 1024px) {
            .med-grid-inputs {
                grid-template-columns: repeat(2, 1fr); /* 2 columns for medium screens */
            }
        }

        @media (max-width: 640px) {
            .med-grid-inputs {
                grid-template-columns: 1fr; /* Stack all items in 1 column for small screens */
            }
        }

        .med-item-span-4 {
            grid-column: span 4;
        }

        .med-item-span-3 {
            grid-column: span 3;
        }

        .med-item-span-2 {
            grid-column: span 2;
        }

        .dosage-group {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: #f8fafc;
            border: 1px solid var(--border);
            border-radius: 8px;
            padding: 0 12px;
            height: 38px;
        }

        #presetNote {
            margin-top: 6px;
            min-height: 16px;
        }

        .med-list {
            margin-top: 16px;
        }

        .pill {
            background: #fff;
            border: 1px solid var(--border);
            border-radius: 10px;
            padding: 12px;
            margin-bottom: 8px;
            display: grid;
            grid-template-columns: 1fr auto;
            gap: 12px;
            align-items: center;
        }

        .pill-details {
            display: flex;
            flex-wrap: wrap;
            gap: 4px 12px;
            align-items: center;
        }

        .pill-name {
            font-weight: 700;
            font-size: 1.05em;
            color: #1e293b;
        }

        .pill-tag {
            background-color: #eef2f7;
            color: #334155;
            padding: 2px 8px;
            border-radius: 99px;
            font-size: 12px;
            font-weight: 500;
        }

        .pill-note {
            grid-column: 1 / -1;
            font-size: 13px;
            color: var(--muted);
            background-color: #f8fafc;
            padding: 8px 12px;
            border-radius: 8px;
            margin-top: 4px;
        }

            .pill-note:empty {
                display: none;
            }

        .pill .del {
            cursor: pointer;
            color: #ef4444;
            font-weight: bold;
            font-size: 1.2em;
        }

        @media (max-width: 1024px) {
            .cols-4, .cols-6 {
                grid-template-columns: repeat(2, 1fr);
            }

            .med-grid-inputs {
                grid-template-columns: repeat(2, 1fr);
            }

            .med-item-span-4, .med-item-span-3, .med-item-span-2 {
                grid-column: span 2;
            }
        }

        @media (max-width: 640px) {
            .cols-4, .cols-6, .cols-2, .actions {
                grid-template-columns: 1fr;
                flex-direction: column;
            }

            .med-grid-inputs {
                grid-template-columns: 1fr;
            }

            .med-item-span-4, .med-item-span-3, .med-item-span-2 {
                grid-column: span 1;
            }
        }

        @keyframes pulse {
            0% {
                box-shadow: 0 0 0 0 rgba(239, 68, 68, 0.4);
            }

            70% {
                box-shadow: 0 0 0 8px rgba(239, 68, 68, 0);
            }

            100% {
                box-shadow: 0 0 0 0 rgba(239, 68, 68, 0);
            }
        }


        /* Mic dialog for adding a preset */
        .preset-modal-backdrop {
            position: fixed;
            inset: 0;
            background: rgba(15,23,42,0.35);
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 9999;
        }

        .preset-modal {
            width: min(640px, 92vw);
            background: #fff;
            border: 1px solid #e5e7eb;
            border-radius: 12px;
            padding: 16px;
            box-shadow: 0 12px 30px rgba(0,0,0,.18);
        }

            .preset-modal h3 {
                margin: 0 0 10px;
                font-size: 16px;
            }

        .preset-row {
            display: flex;
            gap: 10px;
            align-items: center;
            margin: 8px 0;
        }

            .preset-row .control {
                flex: 1;
            }

        .preset-actions {
            display: flex;
            gap: 10px;
            justify-content: flex-end;
            margin-top: 12px;
        }

        .btn-mic-sm {
            width: 38px;
            height: 38px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border: 1px solid var(--border);
            background: #fff;
            border-radius: 8px;
            cursor: pointer;
        }

            .btn-mic-sm.is-listening {
                background: #fee2e2;
                border-color: #fca5a5;
                color: #b91c1c;
                animation: pulse 1.5s infinite;
            }


            .input-container {
    display: flex;
    gap: 6px;
    align-items: center;
}

.input-field {
    flex: 1;
}

.btn-mic {
    border: none;
    background: #e2f3ff;
    border-radius: 6px;
    width: 36px;
    height: 36px;
    display: grid;
    place-items: center;
    cursor: pointer;
}

    </style>
</asp:Content>
<asp:Content ID="Heading" ContentPlaceHolderID="PageHeading" runat="server">
    <p>Add Patient / Prescription</p>
    <div class="subhead">Create new patient record and prescription</div>
</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <asp:HiddenField ID="hfPatientId" runat="server" Value="0" />
    <div class="page-wrap">
        <%--<div class="search-card">
            <div class="search-title">Search by Mobile Number / Patient Name</div>
            <div class="search-wrap">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="control"
                    placeholder="Enter mobile number or patient name..."
                    AutoPostBack="true" OnTextChanged="txtSearch_TextChanged" />
                <svg class="search-icon" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <circle cx="11" cy="11" r="7"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                </svg>
            </div>
        </div>--%>
        <div class="section">
            <div class="section-hd">Patient Information</div>
            <div class="section-bd">
                <div class="grid cols-4">
                    <div>
                        <label>Patient Name</label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="control" placeholder="Full name" />
                    </div>
                    <div>
                        <label>Gender</label>
                        <asp:DropDownList ID="ddlGender" runat="server" CssClass="control">
                            <asp:ListItem Value="">Select</asp:ListItem>
                            <asp:ListItem>M</asp:ListItem>
                            <asp:ListItem>F</asp:ListItem>
                            <%--<asp:ListItem>Other</asp:ListItem>--%>
                        </asp:DropDownList>
                    </div>
                    <div>
                        <label>Age</label>
                        <asp:TextBox ID="txtAge" runat="server" CssClass="control" placeholder="Age" />
                    </div>
                    <div>
                        <label>Phone</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="control" placeholder="9XXXXXXXXX" MaxLength="10" />
                    </div>
                </div>
                <div class="divider"></div>
                <div class="row-title">Vitals</div>
                <div class="grid cols-6">
                    <div>
                        <label>BP (mmHg)</label><asp:TextBox ID="txtBP" runat="server" CssClass="control" />
                    </div>
                    <div>
                        <label>Pulse (/min)</label><asp:TextBox ID="txtPulse" runat="server" CssClass="control" />
                    </div>
                    <div>
                        <label>SPO2 (%)</label><asp:TextBox ID="txtSPO2" runat="server" CssClass="control" />
                    </div>
                     <div>
                        <label>Weight (kg)</label><asp:TextBox ID="txtWeight" runat="server" CssClass="control" />
                    </div>
                    <div>
                        <label>Height (cm)</label><asp:TextBox ID="txtHeight" runat="server" CssClass="control" />
                    </div>
                   
                    <div>
                        <label>Temperature (°F)</label><asp:TextBox ID="txtTemp" runat="server" CssClass="control" />
                    </div>
                </div>
                <div class="divider"></div>
                <div class="row-title-container">
                    <div class="row-title">
                        Past History 
                            <button type="button" class="btn-mic" data-target="<%= txtHistory.ClientID %>" title="Start Dictation">
                                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <path d="M12 1a3 3 0 0 0-3 3v8a3 3 0 0 0 6 0V4a3 3 0 0 0-3-3z"></path>
                                    <path d="M19 10v2a7 7 0 0 1-14 0v-2"></path>
                                    <line x1="12" y1="19" x2="12" y2="23"></line>
                                    <line x1="8" y1="23" x2="16" y2="23"></line>
                                </svg>
                            </button>
                    </div>
                </div>
                <asp:TextBox ID="txtHistory" runat="server" CssClass="control" TextMode="MultiLine" />

                <div class="row-title-container" style="margin-top: 16px;">
                    <div class="row-title">
                        Allergies
                            <button type="button" class="btn-mic" data-target="<%= txtAllergies.ClientID %>" title="Start Dictation">
                                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <path d="M12 1a3 3 0 0 0-3 3v8a3 3 0 0 0 6 0V4a3 3 0 0 0-3-3z"></path>
                                    <path d="M19 10v2a7 7 0 0 1-14 0v-2"></path>
                                    <line x1="12" y1="19" x2="12" y2="23"></line>
                                    <line x1="8" y1="23" x2="16" y2="23"></line>
                                </svg>
                            </button>
                    </div>
                </div>
                <asp:TextBox ID="txtAllergies" runat="server" CssClass="control" TextMode="MultiLine" />

                <div class="row-title-container">
                    <div class="row-title">
                        Complaints
                        <button type="button" class="btn-mic" data-target="<%= txtComplaints.ClientID %>" title="Start Dictation">
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M12 1a3 3 0 0 0-3 3v8a3 3 0 0 0 6 0V4a3 3 0 0 0-3-3z"></path>
                                <path d="M19 10v2a7 7 0 0 1-14 0v-2"></path>
                                <line x1="12" y1="19" x2="12" y2="23"></line>
                                <line x1="8" y1="23" x2="16" y2="23"></line>
                            </svg>
                        </button>
                    </div>
                </div>
                <asp:TextBox ID="txtComplaints" runat="server" CssClass="control" TextMode="MultiLine" />

                <div class="row-title-container" style="margin-top: 16px;">
                    <div class="row-title">
                        O/E (systemic examination)
                        <button type="button" class="btn-mic" data-target="<%= txtOE.ClientID %>" title="Start Dictation">
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M12 1a3 3 0 0 0-3 3v8a3 3 0 0 0 6 0V4a3 3 0 0 0-3-3z"></path>
                                <path d="M19 10v2a7 7 0 0 1-14 0v-2"></path>
                                <line x1="12" y1="19" x2="12" y2="23"></line>
                                <line x1="8" y1="23" x2="16" y2="23"></line>
                            </svg>
                        </button>
                    </div>
                </div>
                <asp:TextBox ID="txtOE" runat="server" CssClass="control" TextMode="MultiLine" />

                <div class="row-title-container" style="margin-top: 16px;">
                    <div class="row-title">
                        Quick Note
                        <button type="button" class="btn-mic" data-target="<%= TextBox2.ClientID %>" title="Start Dictation">
                            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M12 1a3 3 0 0 0-3 3v8a3 3 0 0 0 6 0V4a3 3 0 0 0-3-3z"></path>
                                <path d="M19 10v2a7 7 0 0 1-14 0v-2"></path>
                                <line x1="12" y1="19" x2="12" y2="23"></line>
                                <line x1="8" y1="23" x2="16" y2="23"></line>
                            </svg>
                        </button>
                    </div>
                </div>
                <asp:TextBox ID="TextBox2" runat="server" CssClass="control" TextMode="MultiLine" />

                <div class="divider"></div>
                <div class="grid cols-1">

                    <div class="row-title-container" style="margin-top: 16px;">
                        <div class="row-title">
                            Diagnosis 
                            <button type="button" class="btn-mic" data-target="<%= txtDiagnosis.ClientID %>" title="Start Dictation">
                                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <path d="M12 1a3 3 0 0 0-3 3v8a3 3 0 0 0 6 0V4a3 3 0 0 0-3-3z"></path>
                                    <path d="M19 10v2a7 7 0 0 1-14 0v-2"></path>
                                    <line x1="12" y1="19" x2="12" y2="23"></line>
                                    <line x1="8" y1="23" x2="16" y2="23"></line>
                                </svg>
                            </button>
                        </div>
                    </div>
                    <asp:TextBox ID="txtDiagnosis" runat="server" CssClass="control" TextMode="MultiLine" />


                </div>
                <div class="divider"></div>
                <div class="med-head">
                    <div class="row-title" style="margin: 0">℞ Medicines</div>
                </div>

                <div class="med-box">
                    <div class="med-grid-inputs">
                        <!-- First Row: Type and Medicine Name -->
                        <div class="med-item">
                            <label for="<%= ddlMedType.ClientID %>">Type</label>
                            <asp:DropDownList ID="ddlMedType" runat="server" CssClass="control">
                                <asp:ListItem>-</asp:ListItem>
                                <asp:ListItem>Tablet</asp:ListItem>
                                <asp:ListItem>Capsule</asp:ListItem>
                                <asp:ListItem>Syrup</asp:ListItem>
                                <asp:ListItem>Ointment</asp:ListItem>
                                <asp:ListItem>Cream</asp:ListItem>
                            </asp:DropDownList>
                        </div>



<!-- Medicine free-text + mic (unchanged except ClientIDMode) -->
<!-- SINGLE: Medicine (type or pick) -->
<div class="med-item">
    <label for="<%= txtMedName.ClientID %>">Medicine</label>
    <div class="input-container">
        <!-- one textbox, but it is also connected to datalist -->
        <asp:TextBox ID="txtMedName"
            runat="server"
            ClientIDMode="Static"
            CssClass="control input-field"
            placeholder="e.g., Paracetamol 500mg"
            list="medicineList">
        </asp:TextBox>

        <!-- mic button stays as it is -->
        <button type="button" class="btn-mic" data-target="txtMedName" title="Start Dictation">
            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path d="M12 1a3 3 0 0 0-3 3v8a3 3 0 0 0 6 0V4a3 3 0 0 0-3-3z"></path>
                <path d="M19 10v2a7 7 0 0 1-14 0v-2"></path>
                <line x1="12" y1="19" x2="12" y2="23"></line>
                <line x1="8" y1="23" x2="16" y2="23"></line>
            </svg>
        </button>
    </div>

    <!-- this is where we will inject options from medicine.data.js -->
    <datalist id="medicineList"></datalist>
</div>





                        <!-- Second Row: Preset Language, Preset Instructions, Dosage & Timing, and Quantity -->
                        <div class="med-item">
                            <label for="langSelect">Preset Language</label>
                            <select id="langSelect" class="control">
                                <option value="mr-IN">Marathi (मराठी)</option>
                                <option value="hi-IN">Hindi (हिन्दी)</option>
                                <option value="en-IN">English</option>

                            </select>
                        </div>
                        <div class="med-item">
                            <label for="ddlPreset">Preset Instructions</label>
                            <select id="ddlPreset" class="control">
                                <!-- options are still filled by JS (fillPresetOptions) -->
                            </select>
                        </div>
                        <div class="med-item">
                            <label>Dosage & Timing</label>
                            <div class="dosage-group">
                                <div class="chips">
                                    <label class="chip">
                                        <input id="chkM" type="checkbox" />
                                        M
                                    </label>
                                    <label class="chip">
                                        <input id="chkA" type="checkbox" />
                                        A
                                    </label>
                                    <label class="chip">
                                        <input id="chkN" type="checkbox" />
                                        N
                                    </label>
                                </div>
                                <div class="chips">
                                    <label class="rad">
                                        <input id="rbBefore" type="radio" name="food" checked />
                                        Before
                                    </label>
                                    <label class="rad">
                                        <input id="rbAfter" type="radio" name="food" />
                                        After
                                    </label>
                                </div>
                            </div>
                        </div>
                        <div class="med-item">
                            <label for="<%= txtQty.ClientID %>">Quantity</label>
                            <asp:TextBox ID="txtQty" runat="server" CssClass="control" Text="1" TextMode="Number" />
                        </div>
                        <!-- Third Row: Add Medicine Button -->
                        <div class="med-item">
                            <label>&nbsp;</label>
                            <button type="button" id="btnAddMed" class="btn btn-save" style="width: 100%;">+ Add</button>
                        </div>
                    </div>
                    <div class="muted tiny" id="presetNote" style="margin-top: 8px; min-height: 16px;"></div>
                    <div id="medList" class="med-list"></div>
                </div>


                <div class="divider"></div>
                <div class="grid cols-1">
                    <div class="row-title-container" style="margin-top: 16px;">
                        <div class="row-title">
                            Suggestions
        <div class="dictation-controls">
            <select class="control control-sm" data-lang-for="<%= txtSuggestions.ClientID %>">
                <option value="mr-IN">Marathi (मराठी)</option>
                <option value="hi-IN">Hindi (हिन्दी)</option>
                <option value="en-IN">English (India)</option>
            </select>
            <button type="button" class="btn-mic" data-target="<%= txtSuggestions.ClientID %>" title="Start Dictation">
                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M12 1a3 3 0 0 0-3 3v8a3 3 0 0 0 6 0V4a3 3 0 0 0-3-3z"></path>
                    <path d="M19 10v2a7 7 0 0 1-14 0v-2"></path>
                    <line x1="12" y1="19" x2="12" y2="23"></line>
                    <line x1="8" y1="23" x2="16" y2="23"></line>
                </svg>
            </button>
        </div>
                        </div>
                    </div>

                    <!-- Predefined Suggestions Dropdown -->
                    <asp:DropDownList ID="ddlPreSuggestions" runat="server" CssClass="control control-sm" onchange="addSuggestion(this)">
                        <asp:ListItem Text="-- Select Suggestion --" Value="" />
                        <asp:ListItem Text="गरम पाण्याची वाफ दिवसातून तीन वेळा -- ३ दिवस घेणे. (वाफ घेताना डोळे बंद ठेवावे)"
                            Value="गरम पाण्याची वाफ दिवसातून तीन वेळा -- ३ दिवस घेणे. (वाफ घेताना डोळे बंद ठेवावे)" />
                        <asp:ListItem Text="मुक्या मारावर दिवसातून तीन वेळा ५-५ मिनिट बर्फाने शेकावे--3 दिवस"
                            Value="मुक्या मारावर दिवसातून तीन वेळा ५-५ मिनिट बर्फाने शेकावे--3 दिवस" />
                    </asp:DropDownList>

                    <!-- Your existing multi-line textbox -->
                    <asp:TextBox ID="txtSuggestions" runat="server" CssClass="control" TextMode="MultiLine" Rows="4" />



                    <div class="row-title-container">
                        <div class="row-title">
                            Investigations
                            <button type="button" class="btn-mic" data-target="<%= txtInvestigations.ClientID %>" title="Start Dictation">
                                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <path d="M12 1a3 3 0 0 0-3 3v8a3 3 0 0 0 6 0V4a3 3 0 0 0-3-3z"></path>
                                    <path d="M19 10v2a7 7 0 0 1-14 0v-2"></path>
                                    <line x1="12" y1="19" x2="12" y2="23"></line>
                                    <line x1="8" y1="23" x2="16" y2="23"></line>
                                </svg>
                            </button>
                        </div>
                    </div>
                    <asp:TextBox ID="txtInvestigations" runat="server" CssClass="control" TextMode="MultiLine" />

                </div>
                <div class="row-title-container">
                    <div class="row-title">
                        OPD Medicine
                            <button type="button" class="btn-mic" data-target="<%= txtOPD.ClientID %>" title="Start Dictation">
                                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <path d="M12 1a3 3 0 0 0-3 3v8a3 3 0 0 0 6 0V4a3 3 0 0 0-3-3z"></path>
                                    <path d="M19 10v2a7 7 0 0 1-14 0v-2"></path>
                                    <line x1="12" y1="19" x2="12" y2="23"></line>
                                    <line x1="8" y1="23" x2="16" y2="23"></line>
                                </svg>
                            </button>
                    </div>
                </div>
                <asp:TextBox ID="txtOPD" runat="server" CssClass="control" TextMode="MultiLine" />
                <div class="divider"></div>
                <div class="row-title">Follow-up/फेरतपासणी </div>
                <div class="grid" style="grid-template-columns: 1fr 1fr 2fr;">
                    <div>
                        <label>Follow-up Period</label>
                        <asp:TextBox ID="txtFollowUpValue" runat="server" CssClass="control" TextMode="Number"
                            placeholder="e.g. 7" min="0" />
                    </div>
                    <div>
                        <label>Unit</label>
                        <asp:DropDownList ID="ddlFollowUpUnit" runat="server" CssClass="control">
                            <asp:ListItem Value="Days">Days</asp:ListItem>
                            <asp:ListItem Value="Months">Months</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="actions">
                    <asp:Button ID="btnSave" runat="server"
                        Text="Preview & Save Prescription"
                        CssClass="btn btn-save"
                        OnClick="btnSave_Click"
                        OnClientClick="try{ if(window.syncMedsToHidden) window.syncMedsToHidden(); }catch(e){}" />


                    <asp:Button ID="btnClear" runat="server" Text="Clear Form"
                        CssClass="btn btn-ghost" OnClientClick="return clearFormClient();" />
                </div>
            </div>
        </div>
    </div>
    <asp:HiddenField ID="hfMedsJson" runat="server" />
</asp:Content>
<asp:Content ID="Foot" ContentPlaceHolderID="FooterScripts" runat="server">
<%--<script src="Assets/js/medicines.data.js"></script>--%>
    <script>
        // Array of medicines categorized by their types
        window.MEDICINE_LIST = [

            // ============================
            // TABLETS
            // ============================
            { name: "Aciloc RD", type: "Tablet" },
            { name: "Angicam M", type: "Tablet" },
            { name: "Atarax 10mg", type: "Tablet" },
            { name: "Atarax 25mg", type: "Tablet" },
            { name: "Augmentin Duo 625mg", type: "Tablet" },
            { name: "Azisat 250mg", type: "Tablet" },
            { name: "Azisat 500mg", type: "Tablet" },
            { name: "Bandy", type: "Tablet" },
            { name: "Bandy Plus", type: "Tablet" },
            { name: "Bandy Plus 12", type: "Tablet" },
            { name: "Becozyme C Forte", type: "Tablet" },
            { name: "Beplex forte", type: "Tablet" },
            { name: "Bendex", type: "Tablet" },
            { name: "Brufen 400mg", type: "Tablet" },

            { name: "Betavert OD 24mg", type: "Tablet" },
            { name: "Bisoheart 2.5mg", type: "Tablet" },
            { name: "Bisoheart 5mg", type: "Tablet" },
            { name: "Bisoheart AM 2.5", type: "Tablet" },
            { name: "Bisoheart AM 5", type: "Tablet" },
            { name: "Bisoheart T 2.5mg", type: "Tablet" },
            { name: "Bisoheart T 5mg", type: "Tablet" },
            { name: "Blumox Plus", type: "Tablet" },
            { name: "Calpol", type: "Tablet" },
            { name: "Calpol 650mg", type: "Tablet" },
            { name: "Cepodem 100mg", type: "Tablet" },
            { name: "Cepodem 200mg", type: "Tablet" },
            { name: "Cherical", type: "Tablet" },
            { name: "Cilniblu 10mg", type: "Tablet" },
            { name: "Cilniblu 5mg", type: "Tablet" },
            { name: "Cilniblu T", type: "Tablet" },
            { name: "Deriphyllin R 150mg", type: "Tablet" },
            { name: "Diabiz 10mg", type: "Tablet" },
            { name: "Diabiz 5mg", type: "Tablet" },
            { name: "Diabiz M", type: "Tablet" },
            { name: "Diabiz M Forte", type: "Tablet" },
            { name: "Diapar", type: "Tablet" },
            { name: "Dynaglipt L 5 mg", type: "Tablet" },
            { name: "Dynaglipt LM (2.5+500)", type: "Tablet" },
            { name: "Dynaglipt LM(2.5+1gm)", type: "Tablet" },
            { name: "Dynaglipt LM (5+500)", type: "Tablet" },
            { name: "Dynaglipt LM (5+1gm)", type: "Tablet" },
            { name: "DynaDuo 10", type: "Tablet" },
            { name: "Ecosprin AV 75mg", type: "Tablet" },
            { name: "Emsita MSR 500mg", type: "Tablet" },
            { name: "Emsita MSR 1gm", type: "Tablet" },
            { name: "Emsita Trio (10+100+500)", type: "Tablet" },
            { name: "Emsita Trio Forte (10+100+1gm)", type: "Tablet" },
            { name: "Febrex Plus", type: "Tablet" },
            { name: "Flex 150mg", type: "Tablet" },
            { name: "Flucoril", type: "Tablet" },
            { name: "Glycomet SR 500mg", type: "Tablet" },
            { name: "Glycomet SR 1gm", type: "Tablet" },
            { name: "Histafree M", type: "Tablet" },
            { name: "Histafree 120mg", type: "Tablet" },
            { name: "ITflex 130mg", type: "Tablet" },
            { name: "Jalra OD 100mg", type: "Tablet" },
            { name: "Kifer", type: "Tablet" },
            { name: "Levoflox 250mg", type: "Tablet" },
            { name: "Levoflox 500mg", type: "Tablet" },
            { name: "Levolin 1mg", type: "Tablet" },
            { name: "Livogen", type: "Tablet" },
            { name: "Macfast", type: "Tablet" },
            { name: "Meni 8mg", type: "Tablet" },
            { name: "Meni 16mg", type: "Tablet" },
            { name: "Meryl Plus", type: "Tablet" },
            { name: "Metrogyl 400mg", type: "Tablet" },
            { name: "Monet LC", type: "Tablet" },
            { name: "Moxifirce CV 625mg", type: "Tablet" },
            { name: "Moxikind CV 625mg", type: "Tablet" },
            { name: "Mycal D", type: "Tablet" },
            { name: "Neomercazol 5mg", type: "Tablet" },
            { name: "Neomercazol 10mg", type: "Tablet" },
            { name: "Nebi 2.5mg", type: "Tablet" },
            { name: "Nebi 5mg", type: "Tablet" },
            { name: "Neurokind Plus", type: "Tablet" },
            { name: "Okabion Plus", type: "Tablet" },
            { name: "Paintrol 650mg", type: "Tablet" },
            { name: "Polyclav DS 457mg", type: "Tablet" },
            { name: "Prugo 10mg", type: "Tablet" },
            { name: "Prugo 25mg", type: "Tablet" },
            { name: "Rabenova 20mg", type: "Tablet" },
            { name: "Rabekind 20mg", type: "Tablet" },
            { name: "Ranidom O", type: "Tablet" },
            { name: "Rifakem 200mg", type: "Tablet" },
            { name: "Rinifol", type: "Tablet" },
            { name: "Rovastat 5mg", type: "Tablet" },
            { name: "Rovastat 10mg", type: "Tablet" },
            { name: "Sporlac DS", type: "Tablet" },
            { name: "Telmikind 20mg", type: "Tablet" },
            { name: "Telmikind 40mg", type: "Tablet" },
            { name: "Telmikind AM", type: "Tablet" },
            { name: "Telmikind AMH", type: "Tablet" },
            { name: "Teneblu DM", type: "Tablet" },
            { name: "Teneblu M", type: "Tablet" },
            { name: "Teneblu M Forte", type: "Tablet" },
            { name: "Troycobal NT", type: "Tablet" },
            { name: "Ultracet", type: "Tablet" },
            { name: "Ultracet Semi", type: "Tablet" },
            { name: "Vertin 8mg", type: "Tablet" },
            { name: "Vertin 16mg", type: "Tablet" },
            { name: "Wikovax", type: "Tablet" },
            { name: "Wikoryl", type: "Tablet" },
            { name: "Xtan 40mg", type: "Tablet" },
            { name: "Xtan AM", type: "Tablet" },
            { name: "Xtan AMH", type: "Tablet" },
            { name: "Zyloric 100mg", type: "Tablet" },
            { name: "Zerodol P ", type: "Tablet" },
            { name: "Zerodol SP", type: "Tablet" },

            // ============================
            // SYRUPS
            // ============================
            { name: "Augmentin DDS", type: "Syrup" },
            { name: "Augmentin Duo", type: "Syrup" },
            { name: "Bandy", type: "Syrup" },
            { name: "Bendex", type: "Syrup" },
            { name: "Biocold", type: "Syrup" },
            { name: "Brozedex", type: "Syrup" },
            { name: "Cocof DC", type: "Syrup" },
            { name: "Cyclopam", type: "Syrup" },
            { name: "Duphalac", type: "Syrup" },
            { name: "Febrex Plus", type: "Syrup" },
            { name: "Febrex Plus DS", type: "Syrup" },
            { name: "Fincof", type: "Syrup" },
            { name: "Inderal 10mg", type: "Syrup" },
            { name: "Inderal LA 20mg ", type: "Syrup" },
            { name: "Inderal LA 40mg", type: "Syrup" },
            { name: "Kofstem D", type: "Syrup" },
            { name: "Meftal P", type: "Syrup" },
            { name: "Metrogyl", type: "Syrup" },
            { name: "Moxiforce CV", type: "Syrup" },
            { name: "Moxiforce CV Forte", type: "Syrup" },
            { name: "Moxikind CV", type: "Syrup" },
            { name: "Moxikind CV Forte", type: "Syrup" },
            { name: "Mucomin DC", type: "Syrup" },
            { name: "Oflomac", type: "Syrup" },
            { name: "Oflomac Forte", type: "Syrup" },
            { name: "Oflomac M", type: "Syrup" },
            { name: "Oflomac M Forte", type: "Syrup" },
            { name: "Omitus AM", type: "Syrup" },
            { name: "Paincold", type: "Syrup" },
            { name: "Pan MPS O", type: "Syrup" },
            { name: "Pazocain gel", type: "Syrup" },
            { name: "Pantakind Raft", type: "Syrup" },
            { name: "Rinifol", type: "Syrup" },
            { name: "Softee", type: "Syrup" },
            { name: "Softee Plus", type: "Syrup" },
            { name: "Thyronorm 12.5 mcg ", type: "Syrup" },
            { name: "Thyronorm 25 mcg ", type: "Syrup" },
            { name: "Thyronorm 37.5 mcg", type: "Syrup" },
            { name: "Thyronorm 50 mcg ", type: "Syrup" },
            { name: "Thyronorm 62.5 mcg ", type: "Syrup" },
            { name: "Thyronorm 75 mcg ", type: "Syrup" },
            { name: "Thyronorm 88 mcg ", type: "Syrup" },
            { name: "Thyronorm 100 mcg ", type: "Syrup" },
            { name: "Thyronorm 112 mcg ", type: "Syrup" },
            { name: "Thyronorm 125 mcg ", type: "Syrup" },
            { name: "Thyronorm 137 mcg", type: "Syrup" },
            { name: "Thyronorm 150 mcg", type: "Syrup" },
            { name: "Tusq DX", type: "Syrup" },
            { name: "Wikoryl", type: "Syrup" },
            { name: "Wikoryl DS", type: "Syrup" },
            { name: "Zyrcold", type: "Syrup" },

            // ============================
            // CAPSULES
            // ============================
            { name: "Becosule", type: "Capsule" },
            { name: "Blumox Plus", type: "Capsule" },
            { name: "Ecosprin AV 75mg", type: "Capsule" },
            { name: "Mego XL", type: "Capsule" },
            { name: "Minicyclin 100mg", type: "Capsule" },
            { name: "Nudoxy 100mg", type: "Capsule" },
            { name: "Okabion Plus", type: "Capsule" },
            { name: "Pan D", type: "Capsule" },
            { name: "R RD", type: "Capsule" },
            { name: "Rabenova DSR", type: "Capsule" },
            { name: "Rinifol", type: "Capsule" },

            // ============================
            // NASAL SPRAY / SACHET
            // ============================
            { name: "Neuronlife MD3", type: "Nasal Spray" },
            { name: "Mecobis SL", type: "Nasal Spray" },
            { name: "Naso B12 nasal spray", type: "Nasal Spray" },
            { name: "Sporlac sachet", type: "Nasal Spray" },

            // ============================
            // CREAMS
            // ============================
            { name: "Bitadine Cream", type: "Cream" },
            { name: "Fucidine cream", type: "Cream" },
            { name: "Muriact Cream", type: "Cream" },
            { name: "Nobel DS gel", type: "Cream" }
        ];

    </script>
    <script>
        window.syncMedsToHidden = function () {
            var hf = document.getElementById('<%= hfMedsJson.ClientID %>');
            if (hf) hf.value = JSON.stringify(medsData.filter(Boolean));
        };
        (function () {
            // ===== Grab WebForms client IDs =====
            var medName = document.getElementById('<%= txtMedName.ClientID %>');
            var medType = document.getElementById('<%= ddlMedType.ClientID %>');
            var qtyBox = document.getElementById('<%= txtQty.ClientID %>');
            var medList = document.getElementById('medList');
            var langSelect = document.getElementById('langSelect');
            // Chips / radios
            var chkM = document.getElementById('chkM');
            var chkA = document.getElementById('chkA');
            var chkN = document.getElementById('chkN');
            var rbBefore = document.getElementById('rbBefore');
            var rbAfter = document.getElementById('rbAfter');
            // Preset controls
            var ddlPreset = document.getElementById('ddlPreset');
            var presetNote = document.getElementById('presetNote');
            // ===== Multi-Language Preset Data =====
            const DEFAULTS = {
                Tablet: {
                    'mr-IN': [
                        { id: 'tab-mr-1', label: '1 गोळी रोज सकाळी उपाशीपोटी', m: true, a: false, n: false, food: 'Before' },
                        { id: 'tab-mr-2', label: '1 गोळी रोज सकाळी नाष्ट्या आधी', m: true, a: false, n: false, food: 'Before' },
                        { id: 'tab-mr-3', label: '1 गोळी सकाळी नाष्ट्याआधी व संध्याकाळी जेवणाच्या आधी', m: true, a: false, n: true, food: 'Before' },
                        { id: 'tab-mr-4', label: '1 गोळी सकाळी नाष्ट्यानंतर', m: true, a: false, n: false, food: 'After' },
                        { id: 'tab-mr-5', label: '1 गोळी सकाळी नाष्ट्यानंतर व 1 गोळी रात्री जेवणानंतर', m: true, a: false, n: true, food: 'After' },
                        { id: 'tab-mr-6', label: '1 गोळी सकाळी, दुपारी, रात्री जेवणानंतर', m: true, a: true, n: true, food: 'After' },
                        { id: 'tab-mr-7', label: '1 गोळी दुपारी जेवणानंतर', m: false, a: true, n: false, food: 'After' },
                        { id: 'tab-mr-8', label: '1 गोळी दुपारी जेवणाच्या आधी', m: false, a: true, n: false, food: 'Before' },
                        { id: 'tab-mr-9', label: '1 गोळी रात्री जेवणानंतर', m: false, a: false, n: true, food: 'After' },
                        { id: 'tab-mr-10', label: '1 गोळी रात्री जेवणाच्या आधी', m: false, a: false, n: true, food: 'Before' },
                        { id: "tab-mr-11", label: "1 गोळी दुपारी जेवणाआधी व एक गोळी रात्री जेवणाआधी", m: false, a: false, n: false, food: "Before" },  // New entry
                        { id: "tab-mr-12", label: "1/2 गोळी दुपारी जेवणाआधी व एक गोळी रात्री जेवणाआधी", m: false, a: false, n: false, food: "Before" },  // New entry

                        { id: 'tab-mr-13', label: '½ गोळी रोज सकाळी उपाशीपोटी', m: true, a: false, n: false, food: 'Before' },
                        { id: 'tab-mr-14', label: '½ गोळी सकाळी नाष्ट्याआधी व संध्याकाळी जेवणाच्या आधी', m: true, a: false, n: true, food: 'Before' },
                        { id: 'tab-mr-15', label: '½ गोळी सकाळी नाष्ट्यानंतर', m: true, a: false, n: false, food: 'After' },
                        { id: 'tab-mr-16', label: '½ गोळी सकाळी नाष्ट्यानंतर व ½ गोळी रात्री जेवणानंतर', m: true, a: false, n: true, food: 'After' },
                        { id: 'tab-mr-17', label: '½ गोळी सकाळी, दुपारी, रात्री जेवणानंतर', m: true, a: true, n: true, food: 'After' },
                        { id: 'tab-mr-18', label: '½ गोळी दुपारी जेवणानंतर', m: false, a: true, n: false, food: 'After' },
                        { id: 'tab-mr-19', label: '½ गोळी दुपारी जेवणाच्या आधी', m: false, a: true, n: false, food: 'Before' },
                        { id: 'tab-mr-20', label: '½ गोळी रात्री जेवणानंतर', m: false, a: false, n: true, food: 'After' },
                        { id: 'tab-mr-21', label: '½ गोळी रात्री जेवणाच्या आधी', m: false, a: false, n: true, food: 'Before' }
                    ],
                    'en-IN': [
                        // 1 tablet instructions
                        { id: 'tab-en-1', label: '1 tablet daily morning on empty stomach', m: true, a: false, n: false, food: 'Before' },
                        { id: 'tab-en-2', label: '1 tablet daily before breakfast', m: true, a: false, n: false, food: 'Before' },
                        { id: 'tab-en-3', label: '1 tablet morning before breakfast & evening before dinner', m: true, a: false, n: true, food: 'Before' },
                        { id: 'tab-en-4', label: '1 tablet in the morning after breakfast', m: true, a: false, n: false, food: 'After' },
                        { id: 'tab-en-5', label: '1 tablet after breakfast & 1 tablet after dinner', m: true, a: false, n: true, food: 'After' },
                        { id: 'tab-en-6', label: '1 tablet morning, afternoon, & night after meals', m: true, a: true, n: true, food: 'After' },
                        { id: 'tab-en-7', label: '1 tablet in the afternoon after lunch', m: false, a: true, n: false, food: 'After' },
                        { id: 'tab-en-8', label: '1 tablet in the afternoon before lunch', m: false, a: true, n: false, food: 'Before' },
                        { id: 'tab-en-9', label: '1 tablet at night after dinner', m: false, a: false, n: true, food: 'After' },
                        { id: 'tab-en-10', label: '1 tablet at night before dinner', m: false, a: false, n: true, food: 'Before' },
                        { id: "tab-en-11", label: "1 tablet before lunch and 1 tablet before dinner", m: false, a: false, n: false, food: "Before" },  // New entry
                        { id: "tab-en-12", label: "1/2 tablet before lunch and 1 tablet before dinner", m: false, a: false, n: false, food: "Before" },  // New entry

                        // ½ tablet instructions
                        { id: 'tab-en-13', label: '½ tablet daily morning on empty stomach', m: true, a: false, n: false, food: 'Before' },
                        { id: 'tab-en-14', label: '½ tablet morning before breakfast & evening before dinner', m: true, a: false, n: true, food: 'Before' },
                        { id: 'tab-en-15', label: '½ tablet in the morning after breakfast', m: true, a: false, n: false, food: 'After' },
                        { id: 'tab-en-16', label: '½ tablet after breakfast & ½ tablet after dinner', m: true, a: false, n: true, food: 'After' },
                        { id: 'tab-en-17', label: '½ tablet morning, afternoon, & night after meals', m: true, a: true, n: true, food: 'After' },
                        { id: 'tab-en-18', label: '½ tablet in the afternoon after lunch', m: false, a: true, n: false, food: 'After' },
                        { id: 'tab-en-19', label: '½ tablet in the afternoon before lunch', m: false, a: true, n: false, food: 'Before' },
                        { id: 'tab-en-20', label: '½ tablet at night after dinner', m: false, a: false, n: true, food: 'After' },
                        { id: 'tab-en-21', label: '½ tablet at night before dinner', m: false, a: false, n: true, food: 'Before' }
                    ],

                    'hi-IN': [
                        // 1 गोली instructions
                        { id: 'tab-hi-1', label: '1 गोली रोज़ सुबह खाली पेट', m: true, a: false, n: false, food: 'Before' },
                        { id: 'tab-hi-2', label: '1 गोली सुबह नाश्ते से पहले', m: true, a: false, n: false, food: 'Before' },
                        { id: 'tab-hi-3', label: '1 गोली सुबह नाश्ते से पहले और शाम को खाने से पहले', m: true, a: false, n: true, food: 'Before' },
                        { id: 'tab-hi-4', label: '1 गोली सुबह नाश्ते के बाद', m: true, a: false, n: false, food: 'After' },
                        { id: 'tab-hi-5', label: '1 गोली सुबह नाश्ते के बाद और 1 गोली रात को खाने के बाद', m: true, a: false, n: true, food: 'After' },
                        { id: 'tab-hi-6', label: '1 गोली सुबह, दोपहर, रात खाने के बाद', m: true, a: true, n: true, food: 'After' },
                        { id: 'tab-hi-7', label: '1 गोली दोपहर में भोजन के बाद', m: false, a: true, n: false, food: 'After' },
                        { id: 'tab-hi-8', label: '1 गोली दोपहर में भोजन से पहले', m: false, a: true, n: false, food: 'Before' },
                        { id: 'tab-hi-9', label: '1 गोली रात में खाने के बाद', m: false, a: false, n: true, food: 'After' },
                        { id: 'tab-hi-10', label: '1 गोली रात में खाने से पहले', m: false, a: false, n: true, food: 'Before' },
                        { id: "tab-hi-11", label: "1 गोली दोपहर में खाने से पहले और एक गोली रात में खाने से पहले", m: false, a: false, n: false, food: "Before" },  // New entry
                        { id: "tab-hi-12", label: "1/2 गोली दोपहर में खाने से पहले और एक गोली रात में खाने से पहले", m: false, a: false, n: false, food: "Before" },  // New entry

                        // ½ गोली instructions
                        { id: 'tab-hi-13', label: '½ गोली रोज़ सुबह खाली पेट', m: true, a: false, n: false, food: 'Before' },
                        { id: 'tab-hi-14', label: '½ गोली सुबह नाश्ते से पहले और शाम को खाने से पहले', m: true, a: false, n: true, food: 'Before' },
                        { id: 'tab-hi-15', label: '½ गोली सुबह नाश्ते के बाद', m: true, a: false, n: false, food: 'After' },
                        { id: 'tab-hi-16', label: '½ गोली सुबह नाश्ते के बाद और ½ गोली रात को खाने के बाद', m: true, a: false, n: true, food: 'After' },
                        { id: 'tab-hi-17', label: '½ गोली सुबह, दोपहर, रात खाने के बाद', m: true, a: true, n: true, food: 'After' },
                        { id: 'tab-hi-18', label: '½ गोली दोपहर में भोजन के बाद', m: false, a: true, n: false, food: 'After' },
                        { id: 'tab-hi-19', label: '½ गोली दोपहर में भोजन से पहले', m: false, a: true, n: false, food: 'Before' },
                        { id: 'tab-hi-20', label: '½ गोली रात में खाने के बाद', m: false, a: false, n: true, food: 'After' },
                        { id: 'tab-hi-21', label: '½ गोली रात में खाने से पहले', m: false, a: false, n: true, food: 'Before' }
                    ]

                },
                Capsule: {
                    'mr-IN': [
                        { id: 'cap-mr-1', label: '1 कॅप्सूल रोज सकाळी उपाशीपोटी', m: true, a: false, n: false, food: 'Before' },
                        { id: 'cap-mr-2', label: '1 कॅप्सूल सकाळी नाष्ट्याआधी व संध्याकाळी जेवणाच्या आधी', m: true, a: false, n: true, food: 'Before' },
                        { id: 'cap-mr-3', label: '1 कॅप्सूल सकाळी नाष्ट्यानंतर', m: true, a: false, n: false, food: 'After' },
                        { id: 'cap-mr-4', label: '1 कॅप्सूल सकाळी नाष्ट्यानंतर व 1 कॅप्सूल रात्री जेवणानंतर', m: true, a: false, n: true, food: 'After' },
                        { id: 'cap-mr-5', label: '1 कॅप्सूल सकाळी, दुपारी, रात्री जेवणानंतर', m: true, a: true, n: true, food: 'After' },
                        { id: 'cap-mr-6', label: '1 कॅप्सूल दुपारी जेवणानंतर', m: false, a: true, n: false, food: 'After' },
                        { id: 'cap-mr-7', label: '1 कॅप्सूल दुपारी जेवणाच्या आधी', m: false, a: true, n: false, food: 'Before' },
                        { id: 'cap-mr-8', label: '1 कॅप्सूल रात्री जेवणानंतर', m: false, a: false, n: true, food: 'After' },
                        { id: 'cap-mr-9', label: '1 कॅप्सूल रात्री जेवणाच्या आधी', m: false, a: false, n: true, food: 'Before' }
                    ],
                    'en-IN': [
                        { id: 'cap-en-1', label: '1 capsule daily morning on empty stomach', m: true, a: false, n: false, food: 'Before' },
                        { id: 'cap-en-2', label: '1 capsule morning before breakfast & evening before dinner', m: true, a: false, n: true, food: 'Before' },
                        { id: 'cap-en-3', label: '1 capsule in the morning after breakfast', m: true, a: false, n: false, food: 'After' },
                        { id: 'cap-en-4', label: '1 capsule after breakfast & 1 capsule after dinner', m: true, a: false, n: true, food: 'After' },
                        { id: 'cap-en-5', label: '1 capsule morning, afternoon, & night after meals', m: true, a: true, n: true, food: 'After' },
                        { id: 'cap-en-6', label: '1 capsule in the afternoon after lunch', m: false, a: true, n: false, food: 'After' },
                        { id: 'cap-en-7', label: '1 capsule in the afternoon before lunch', m: false, a: true, n: false, food: 'Before' },
                        { id: 'cap-en-8', label: '1 capsule at night after dinner', m: false, a: false, n: true, food: 'After' },
                        { id: 'cap-en-9', label: '1 capsule at night before dinner', m: false, a: false, n: true, food: 'Before' }
                    ],
                    'hi-IN': [
                        { id: 'cap-hi-1', label: '1 कैप्सूल रोज़ सुबह खाली पेट', m: true, a: false, n: false, food: 'Before' },
                        { id: 'cap-hi-2', label: '1 कैप्सूल सुबह नाश्ते से पहले और शाम को खाने से पहले', m: true, a: false, n: true, food: 'Before' },
                        { id: 'cap-hi-3', label: '1 कैप्सूल सुबह नाश्ते के बाद', m: true, a: false, n: false, food: 'After' },
                        { id: 'cap-hi-4', label: '1 कैप्सूल सुबह नाश्ते के बाद और 1 कैप्सूल रात को खाने के बाद', m: true, a: false, n: true, food: 'After' },
                        { id: 'cap-hi-5', label: '1 कैप्सूल सुबह, दोपहर, रात खाने के बाद', m: true, a: true, n: true, food: 'After' },
                        { id: 'cap-hi-6', label: '1 कैप्सूल दोपहर में भोजन के बाद', m: false, a: true, n: false, food: 'After' },
                        { id: 'cap-hi-7', label: '1 कैप्सूल दोपहर में भोजन से पहले', m: false, a: true, n: false, food: 'Before' },
                        { id: 'cap-hi-8', label: '1 कैप्सूल रात में खाने के बाद', m: false, a: false, n: true, food: 'After' },
                        { id: 'cap-hi-9', label: '1 कैप्सूल रात में खाने से पहले', m: false, a: false, n: true, food: 'Before' }
                    ]
                },
                Syrup: {
                    'mr-IN': [], 'en-IN': [], 'hi-IN': [] // Populated below
                },
                // NEW: presets for the "-" type
                "-": {
                    "mr-IN": [
                        { id: "misc-mr-1", label: "1-1 थेंब डोळ्यात दिवसातून चार वेळा", m: true, a: true, n: true, food: "After" },
                        { id: "misc-mr-2", label: "1-1 स्प्रे प्रत्येक नाकपुडीत एक दिवस आड", m: false, a: false, n: false, food: "After" },
                        { id: "misc-mr-3", label: "एक पुडी एक लिटर पाण्यातून विरघळून घेणे", m: false, a: false, n: false, food: "After" },
                        { id: "misc-mr-4", label: "1 कैप दर सोमवारी दुधाबरोबर", m: false, a: false, n: false, food: "After" },
                        { id: "misc-mr-5", label: "1 गोळी ताप असल्यास", m: false, a: false, n: false, food: "After" },
                        { id: "misc-mr-6", label: "1/2 गोळी ताप असल्यास", m: false, a: false, n: false, food: "After" },
                        { id: "misc-mr-7", label: "5 ml ताप असल्यास", m: false, a: false, n: false, food: "After" },
                        { id: "misc-mr-8", label: "2.5 ml ताप असल्यास", m: false, a: false, n: false, food: "After" },
                        { id: "misc-mr-9", label: "1 गोळी नाष्ट्यानंतर चघळणे", m: false, a: false, n: false, food: "After" },  // New entry
                        { id: "misc-mr-10", label: "1 गोळी नाश्त्याच्या आधी ,दुपारी जेवणाच्या आधी व रात्री जेवणाच्या आधी चघळणे", m: false, a: false, n: false, food: "Before" }  // New entry
                    ],
                    "hi-IN": [
                        { id: "misc-hi-1", label: "1-1 बूंद दोनो आखो में 4 बार", m: true, a: true, n: true, food: "After" },
                        { id: "misc-hi-2", label: "1-1 स्प्रे दोनों नाक में एक दिन छोड़कर", m: false, a: false, n: false, food: "After" },
                        { id: "misc-hi-3", label: "एक पुड़िया एक लीटर पानी में घोलकर लें", m: false, a: false, n: false, food: "After" },
                        { id: "misc-hi-4", label: "हर सोमवार 1 कैप दूध के साथ लें", m: false, a: false, n: false, food: "After" },
                        { id: "misc-hi-5", label: "1 गोली बुखार होने पर", m: false, a: false, n: false, food: "After" },
                        { id: "misc-hi-6", label: "1/2 गोली बुखार होने पर", m: false, a: false, n: false, food: "After" },
                        { id: "misc-hi-7", label: "5 ml बुखार होने पर", m: false, a: false, n: false, food: "After" },
                        { id: "misc-hi-8", label: "2.5 ml बुखार होने पर", m: false, a: false, n: false, food: "After" },
                        { id: "misc-hi-9", label: "1 गोली नाश्ते के बाद चबाएं", m: false, a: false, n: false, food: "After" },  // New entry
                        { id: "misc-hi-10", label: "1 गोली नाश्ते के पहले , दोपहर के खाने के पहले और रात के खाने के पहले चबाएं", m: false, a: false, n: false, food: "Before" }  // New entry
                    ],
                    "en-IN": [
                        { id: "misc-en-1", label: "1-1 drop in each eye 4 times a day", m: true, a: true, n: true, food: "After" },
                        { id: "misc-en-2", label: "1-1 spray in each nostril — alternate days", m: false, a: false, n: false, food: "After" },
                        { id: "misc-en-3", label: "Dissolve one sachet in 1 litre of water and take", m: false, a: false, n: false, food: "After" },
                        { id: "misc-en-4", label: "Take 1 cap every Monday with milk", m: false, a: false, n: false, food: "After" },
                        { id: "misc-en-5", label: "1 tablet in case of fever", m: false, a: false, n: false, food: "After" },
                        { id: "misc-en-6", label: "1/2 tablet in case of fever", m: false, a: false, n: false, food: "After" },
                        { id: "misc-en-7", label: "5 ml in case of fever", m: false, a: false, n: false, food: "After" },
                        { id: "misc-en-8", label: "2.5 ml in case of fever", m: false, a: false, n: false, food: "After" },
                        { id: "misc-en-9", label: "1 tablet after breakfast", m: false, a: false, n: false, food: "After" },  // New entry
                        { id: "misc-en-10", label: "1 tablet before breakfast, before lunch, and before dinner", m: false, a: false, n: false, food: "Before" }  // New entry
                    ]
                },
                Cream: {
                    "mr-IN": [
                        { id: "crm-mr-1", label: "दोन वेळा लावणे", m: true, a: false, n: true, food: "After" }
                    ],
                    "hi-IN": [
                        { id: "crm-hi-1", label: "दिन में दो बार लगाएं", m: true, a: false, n: true, food: "After" }
                    ],
                    "en-IN": [
                        { id: "crm-en-1", label: "Apply twice daily", m: true, a: false, n: true, food: "After" }
                    ]
                },
                Ointment: {
                    "mr-IN": [
                        { id: "orm-mr-1", label: "दोन वेळा लावणे", m: true, a: false, n: true, food: "After" }
                    ],
                    "hi-IN": [
                        { id: "orm-hi-1", label: "दिन में दो बार लगाएं", m: true, a: false, n: true, food: "After" }
                    ],
                    "en-IN": [
                        { id: "orm-en-1", label: "Apply twice daily", m: true, a: false, n: true, food: "After" }
                    ]
                },
            };
            // Dynamically generate Syrup presets for all languages
            (function buildSyrupPresets() {
                // include 15 as well
                var vols = [2, 2.5, 3.5, 4, 5, 6, 6.5, 7.5, 10, 15];

                var details = {
                    'mr-IN': {
                        tds: 'ml दिवसातून तीन वेळा',
                        bid: 'ml सकाळी-संध्याकाळी',
                        night: 'ml रोज रात्री'                  // night only
                    },
                    'en-IN': {
                        tds: 'ml three times a day',
                        bid: 'ml morning-evening',
                        night: 'ml at night only'               // night only
                    },
                    'hi-IN': {
                        tds: 'ml दिन में तीन बार',
                        bid: 'ml सुबह-शाम',
                        night: 'ml रात में'                     // night only
                    }
                };

                Object.keys(details).forEach(lang => {
                    // existing TDS & BID options
                    vols.forEach(v => {
                        DEFAULTS.Syrup[lang].push({
                            id: `syr-${lang}-${v}-tds`,
                            label: `${v} ${details[lang].tds}`,
                            m: true, a: true, n: true, food: 'After'
                        });
                        DEFAULTS.Syrup[lang].push({
                            id: `syr-${lang}-${v}-bid`,
                            label: `${v} ${details[lang].bid}`,
                            m: true, a: false, n: true, food: 'After'
                        });
                    });

                    // ✅ extra “night only” entries for 10 ml & 15 ml
                    [10, 15].forEach(v => {
                        DEFAULTS.Syrup[lang].push({
                            id: `syr-${lang}-${v}-night`,
                            label: `${v} ${details[lang].night}`,
                            m: false, a: false, n: true, food: 'After'
                        });
                    });
                });
            })();

            // In-memory model for medicines
            var medsData = [];
            window.syncMedsToHidden = function () {
                var hf = document.getElementById('<%= hfMedsJson.ClientID %>');
                if (hf) hf.value = JSON.stringify(medsData.filter(Boolean));
            };

            function getPresets(type, lang) {
                var t = type || 'Tablet';
                var l = lang || 'mr-IN';
                if (DEFAULTS[t] && DEFAULTS[t][l]) {
                    return DEFAULTS[t][l];
                }
                return [];
            }
            // 1) Ensure the special "Add New" option appears whenever we fill the list
            function fillPresetOptions() {
                var typeVal = medType ? medType.value : 'Tablet';
                var langVal = langSelect ? langSelect.value : 'mr-IN';
                var options = getPresets(typeVal, langVal);
                ddlPreset.innerHTML = '<option value="">Select preset instruction...</option>';

                options.forEach(function (p) {
                    var opt = document.createElement('option');
                    opt.value = p.id;
                    opt.textContent = p.label;
                    ddlPreset.appendChild(opt);
                });

                // add the special option at the end
                var addOpt = document.createElement('option');
                addOpt.value = '__addnew__';
                addOpt.textContent = '➕ Add New Preset…';
                ddlPreset.appendChild(addOpt);

                applyPresetById(''); // Clear selection
            }

            // 2) When selecting a preset, if it's the special one, open the modal
            if (ddlPreset) {
                ddlPreset.addEventListener('change', function () {
                    var val = this.value;
                    if (val === '__addnew__') {
                        this.value = ''; // reset
                        openAddPresetModal();
                        return;
                    }
                    applyPresetById(val);
                });
            }

            // 3) Modal to add a new preset (type or speak)
            function openAddPresetModal() {
                var currentLang = (langSelect && langSelect.value) || 'en-IN';
                var currentType = (medType && medType.value) || 'Tablet';

                // Build modal
                var backdrop = document.createElement('div');
                backdrop.className = 'preset-modal-backdrop';
                backdrop.innerHTML = `
    <div class="preset-modal">
      <h3>Add New Preset</h3>
      <div class="preset-row">
        <label style="min-width:80px;">Language</label>
        <select id="ap_lang" class="control control-sm" style="max-width:220px;">
          <option value="mr-IN"${currentLang === 'mr-IN' ? ' selected' : ''}>Marathi (mr-IN)</option>
          <option value="hi-IN"${currentLang === 'hi-IN' ? ' selected' : ''}>Hindi (hi-IN)</option>
          <option value="en-IN"${currentLang === 'en-IN' ? ' selected' : ''}>English (en-IN)</option>
        </select>
      </div>
      <div class="preset-row">
        <textarea id="ap_text" class="control" rows="3" placeholder="Speak or type preset, e.g. ‘1 tablet at night after dinner’"></textarea>
        <button type="button" id="ap_mic" class="btn-mic-sm" title="Start Dictation">
          <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <path d="M12 1a3 3 0 0 0-3 3v8a3 3 0 0 0 6 0V4a3 3 0 0 0-3-3z"></path>
            <path d="M19 10v2a7 7 0 0 1-14 0v-2"></path>
            <line x1="12" y1="19" x2="12" y2="23"></line>
            <line x1="8" y1="23" x2="16" y2="23"></line>
          </svg>
        </button>
      </div>

      <div class="preset-row" style="margin-top:6px;">
        <small class="tiny" style="color:#64748b">
          Tip: We’ll also store your current M/A/N and Before/After toggles with this preset.
        </small>
      </div>

      <div class="preset-actions">
        <button type="button" id="ap_cancel" class="btn btn-ghost">Cancel</button>
        <button type="button" id="ap_save" class="btn btn-save">Save Preset</button>
      </div>
    </div>
  `;
                document.body.appendChild(backdrop);

                var ta = backdrop.querySelector('#ap_text');
                var micBtn = backdrop.querySelector('#ap_mic');
                var langDdl = backdrop.querySelector('#ap_lang');
                var btnCancel = backdrop.querySelector('#ap_cancel');
                var btnSave = backdrop.querySelector('#ap_save');

                // Speech recognition (local to modal)
                var SR = window.SpeechRecognition || window.webkitSpeechRecognition;
                var rec = SR ? new SR() : null;
                var listening = false;

                if (rec) {
                    rec.continuous = true;
                    rec.interimResults = false;
                    rec.onresult = function (e) {
                        var t = e.results[e.results.length - 1][0].transcript.trim();
                        ta.value += (ta.value ? ' ' : '') + t;
                        ta.focus();
                    };
                    rec.onend = function () { listening = false; micBtn.classList.remove('is-listening'); };
                    rec.onerror = function () { listening = false; micBtn.classList.remove('is-listening'); };
                } else {
                    micBtn.disabled = true;
                    micBtn.title = "Speech Recognition not supported in this browser.";
                }

                micBtn.addEventListener('click', function () {
                    if (!rec) return;
                    if (!listening) {
                        rec.lang = langDdl.value || 'en-IN';
                        try { rec.start(); listening = true; micBtn.classList.add('is-listening'); } catch (e) { }
                    } else {
                        try { rec.stop(); } catch (e) { }
                    }
                });


                btnCancel.addEventListener('click', function () {
                    if (rec && listening) try { rec.stop(); } catch (e) { }
                    backdrop.remove();
                });

                btnSave.addEventListener('click', function () {
                    var text = (ta.value || '').trim();
                    var lang = langDdl.value || currentLang;
                    if (!text) {
                        ta.focus();
                        ta.style.borderColor = '#ef4444';
                        setTimeout(() => ta.style.borderColor = '', 600);
                        return;
                    }

                    // capture current dose toggles so preset can replay them later
                    var newPreset = {
                        id: 'custom-' + lang + '-' + Date.now(),
                        label: text,
                        m: !!(chkM && chkM.checked),
                        a: !!(chkA && chkA.checked),
                        n: !!(chkN && chkN.checked),
                        food: (rbAfter && rbAfter.checked) ? 'After' : 'Before'
                    };

                    // ensure the structure exists
                    DEFAULTS[currentType] = DEFAULTS[currentType] || {};
                    DEFAULTS[currentType][lang] = DEFAULTS[currentType][lang] || [];

                    // add to data store
                    DEFAULTS[currentType][lang].push(newPreset);

                    // if the modal language matches the current dropdown language, inject the option now
                    if (lang === ((langSelect && langSelect.value) || 'mr-IN')) {
                        // insert before the special "__addnew__"
                        var addNewOpt = ddlPreset.querySelector('option[value="__addnew__"]');
                        var opt = document.createElement('option');
                        opt.value = newPreset.id;
                        opt.textContent = newPreset.label;
                        ddlPreset.insertBefore(opt, addNewOpt);

                        // select it and apply
                        ddlPreset.value = newPreset.id;
                        applyPresetById(newPreset.id);
                    } else {
                        // different language → just leave in store; it will appear when user switches language
                    }

                    if (rec && listening) try { rec.stop(); } catch (e) { }
                    backdrop.remove();
                });
            }


            function applyPresetById(id) {
                if (!id) {
                    presetNote.textContent = '';
                    return;
                }
                var typeVal = medType.value;
                var langVal = langSelect.value;
                var p = getPresets(typeVal, langVal).find(x => x.id === id);
                if (!p) return;
                chkM.checked = !!p.m;
                chkA.checked = !!p.a;
                chkN.checked = !!p.n;
                rbBefore.checked = p.food === 'Before';
                rbAfter.checked = p.food === 'After';
                //presetNote.textContent = p.label;
            }
            function addMed() {
                var name = (medName && medName.value || '').trim();
                if (!name) {
                    if (medName) {
                        medName.focus();
                        medName.style.borderColor = '#ef4444';
                        setTimeout(function () { medName.style.borderColor = ''; }, 700);
                    }
                    return;
                }

                var type = medType ? medType.value : 'Tablet';
                var dose = [(chkM && chkM.checked ? 'M' : ''), (chkA && chkA.checked ? 'A' : ''), (chkN && chkN.checked ? 'N' : '')]
                    .filter(Boolean).join('/');
                var food = (rbAfter && rbAfter.checked) ? 'After' : 'Before';
                var qty = Math.max(1, parseInt((qtyBox && qtyBox.value) || '1', 10));  // Get the value from the quantity box
                var langVal = langSelect ? langSelect.value : 'mr-IN';
                var selPresetId = ddlPreset ? ddlPreset.value : '';
                var selPresetText = '';

                if (selPresetId) {
                    var p = getPresets(type, langVal).find(function (x) { return x.id === selPresetId; });
                    if (p) selPresetText = p.label;
                }

                var medObj = {
                    MedName: name, MedType: type, DoseTimes: dose, FoodTiming: food, Quantity: qty, PresetNote: selPresetText || ""
                };

                // Add to the list of medications
                var idx = medsData.push(medObj) - 1;

                // Render the new pill in the list
                var row = document.createElement('div');
                row.className = 'pill';
                row.dataset.index = String(idx);
                row.innerHTML = `
        <div class="pill-details">
            <span class="pill-tag">${type}</span>
            <span class="pill-name">${name}</span>
        </div>

        <div class="del" title="Remove">✕</div>
        <div class="pill-note">Qty :${qty} | ${selPresetText}</div>
    `;

                // Remove medicine from list
                row.querySelector('.del').onclick = function () {
                    var i = parseInt(row.dataset.index, 10);
                    medsData[i] = null;
                    row.remove();
                };

                (medList || document.body).appendChild(row);

                // Reset form fields
                if (medName) medName.value = '';
                if (chkM) chkM.checked = false;
                if (chkA) chkA.checked = false;
                if (chkN) chkN.checked = false;
                if (rbBefore) rbBefore.checked = true;
                if (qtyBox) qtyBox.value = '1';  // Reset quantity to 1
                if (ddlPreset) ddlPreset.value = '';
                if (presetNote) presetNote.textContent = '';
                medName && medName.focus();
            }
            // ===== EVENT LISTENERS =====
            if (langSelect) langSelect.addEventListener('change', fillPresetOptions);
            if (medType) medType.addEventListener('change', fillPresetOptions);
            if (ddlPreset) ddlPreset.addEventListener('change', function () { applyPresetById(this.value); });
            var btnAddMed = document.getElementById('btnAddMed');
            if (btnAddMed) btnAddMed.addEventListener('click', addMed);
            if (medName) medName.addEventListener('keydown', function (e) { if (e.key === 'Enter') { e.preventDefault(); addMed(); } });
            var btnSave = document.getElementById('<%= btnSave.ClientID %>');

            <%--var btnPrint = document.getElementById('<%= btnPrint.ClientID %>')--%>;
            if (btnSave) btnSave.addEventListener('click', syncMedsToHidden);
            var form = document.getElementById('aspnetForm') || document.forms[0]; // WebForms default
            if (form) form.addEventListener('submit', syncMedsToHidden);

            /*if (btnPrint) btnPrint.addEventListener('click', syncMedsToHidden);*/
            var form = document.querySelector('form[runat="server"]');
            if (form) form.addEventListener('submit', syncMedsToHidden);
            window.clearFormClient = function () {
                Array.prototype.forEach.call(document.querySelectorAll('.control'), function (el) {
                    if (el.tagName === 'SELECT') el.selectedIndex = 0; else el.value = '';
                });
                if (chkM) chkM.checked = false; if (chkA) chkA.checked = false; if (chkN) chkN.checked = false;
                if (rbBefore) rbBefore.checked = true;
                if (qtyBox) qtyBox.value = '1';
                if (medList) medList.innerHTML = '';
                medsData = [];
                fillPresetOptions();
                var hf = document.getElementById('<%= hfMedsJson.ClientID %>');
                if (hf) hf.value = '[]';
                return false;
            };
            // Initial load
            fillPresetOptions();
        })();
        // ===== SPEECH RECOGNITION =====
        document.addEventListener('DOMContentLoaded', function () {
            const SpeechRecognition = window.SpeechRecognition || window.webkitSpeechRecognition;
            if (!SpeechRecognition) {
                console.warn("Speech Recognition API not supported in this browser.");
                return;
            }
            const recognition = new SpeechRecognition();
            recognition.continuous = true;
            recognition.interimResults = false;
            let isListening = false;
            let activeTarget = null;
            let activeButton = null;
            let activeLang = "en-IN";
            function startFor(targetEl, buttonEl, lang) {
                if (isListening && activeButton && activeButton !== buttonEl) {
                    stopListening(false);
                }
                activeTarget = targetEl;
                activeButton = buttonEl;
                activeLang = lang || "en-IN";
                activeButton.classList.add('is-listening');
                activeButton.title = "Stop Dictation";
                recognition.lang = activeLang;
                try { recognition.start(); } catch (e) { console.error("Speech recognition start error:", e); }
            }
            function stopListening(clearUI = true) {
                try { recognition.stop(); } catch { }
                if (clearUI && activeButton) {
                    activeButton.classList.remove('is-listening');
                    activeButton.title = "Start Dictation";
                }
                isListening = false;
            }
            recognition.onstart = function () { isListening = true; };
            recognition.onend = function () { stopListening(true); };
            recognition.onerror = function (event) { console.error('Speech recognition error:', event.error); };
            recognition.onresult = function (event) {
                if (!activeTarget) return;
                const transcript = event.results[event.results.length - 1][0].transcript.trim();
                activeTarget.value += (activeTarget.value ? " " : "") + transcript;
                activeTarget.focus();
            };
            document.body.addEventListener('click', function (e) {
                const btn = e.target.closest('.btn-mic');
                if (!btn) return;
                const targetId = btn.getAttribute('data-target');
                const targetEl = document.getElementById(targetId);
                const ddl = document.querySelector(`select[data-lang-for="${targetId}"]`);
                const lang = ddl ? ddl.value : "en-IN";
                if (isListening && activeButton === btn) {
                    stopListening(true);
                    activeTarget = null;
                    activeButton = null;
                } else {
                    startFor(targetEl, btn, lang);
                }
            });
            document.body.addEventListener('change', function (e) {
                const ddl = e.target.closest('select[data-lang-for]');
                if (!ddl) return;
                if (isListening && activeTarget && ddl.getAttribute('data-lang-for') === activeTarget.id) {
                    stopListening(false);
                    setTimeout(() => startFor(activeTarget, activeButton, ddl.value), 150);
                }
            });
            window.addEventListener('beforeunload', function () {
                if (isListening) stopListening(true);
            });
        });

        //For suggesition ddl
        function addSuggestion(dropdown) {
            let suggestion = dropdown.value;
            if (suggestion) {
                let txt = document.getElementById("<%= txtSuggestions.ClientID %>");
                if (txt.value) {
                    txt.value += "\n" + suggestion; // Append if already text
                } else {
                    txt.value = suggestion; // Insert first one
                }
                dropdown.selectedIndex = 0; // reset back to default
            }
        }


        // medicines.ui.js
        // this runs after medicine.data.js (where window.MEDICINE_LIST is defined)
        (function () {
            // safety check
            if (!window.MEDICINE_LIST || !Array.isArray(window.MEDICINE_LIST)) {
                console.warn("MEDICINE_LIST not found");
                return;
            }

            const dl = document.getElementById("medicineList");
            if (!dl) return;

            // optional: sort by name
            const sorted = window.MEDICINE_LIST.slice().sort((a, b) =>
                a.name.localeCompare(b.name)
            );

            // build options
            sorted.forEach(item => {
                const opt = document.createElement("option");
                // show name; we can also show type in label
                opt.value = item.name;
                // some browsers show textContent as hint
                opt.textContent = item.name + (item.type ? " (" + item.type + ")" : "");
                dl.appendChild(opt);
            });
        })();

    </script>
</asp:Content>
