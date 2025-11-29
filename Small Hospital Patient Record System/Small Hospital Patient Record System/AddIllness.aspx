<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.Master" AutoEventWireup="true" CodeBehind="AddIllness.aspx.cs" Inherits="Small_Hospital_Patient_Record_System.AddIllness" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-card { background:#fff; border:1px solid #e5e7eb; border-radius:12px; padding:20px; }
        .row { display:flex; gap:16px; flex-wrap:wrap; }
        .col { flex:1 1 280px; min-width:260px; }
        .lbl { display:block; font-weight:600; margin-bottom:6px; }
        .control { width:100%; padding:10px; border:1px solid #d1d5db; border-radius:8px; }
        .actions { display:flex; gap:10px; margin-top:16px; }
        .btn { padding:10px 16px; border:none; border-radius:8px; cursor:pointer; }
        .btn-primary { background:#2563eb; color:#fff; }
        .btn-secondary { background:#6b7280; color:#fff; }
        .hint { font-size:12px; color:#6b7280; margin-top:4px; display:block; }
        .req { color:#ef4444; margin-left:4px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageHeading" runat="server">
    <h2>Add Illness Certificate</h2>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="hint" HeaderText="Please fix the following:" />
    <asp:Label ID="lblMsg" runat="server" />

    <div class="form-card">
        <asp:Panel ID="pnlCertId" runat="server" Visible="false" Style="margin-bottom:12px;">
            <span class="lbl">Certificate ID</span>
            <asp:TextBox ID="txtCertificateId" runat="server" CssClass="control" ReadOnly="true" />
        </asp:Panel>

        <div class="row">
            <div class="col">
                <label for="txtPatientName" class="lbl">Patient Name<span class="req">*</span></label>
                <asp:TextBox ID="txtPatientName" runat="server" CssClass="control" MaxLength="100" />
                <asp:RequiredFieldValidator ID="rfvPatientName" runat="server"
                    ControlToValidate="txtPatientName" ErrorMessage="Patient Name is required."
                    Display="Dynamic" ForeColor="Red" />
            </div>

            <div class="col">
                <label for="txtAge" class="lbl">Age</label>
                <asp:TextBox ID="txtAge" runat="server" CssClass="control" TextMode="Number" />
                <asp:RangeValidator ID="rvAge" runat="server" ControlToValidate="txtAge"
                    MinimumValue="0" MaximumValue="150" Type="Integer"
                    ErrorMessage="Enter valid age (0–150)." Display="Dynamic" ForeColor="Red" />
            </div>

            <div class="col">
                <label for="ddlGender" class="lbl">Gender</label>
                <asp:DropDownList ID="ddlGender" runat="server" CssClass="control">
                    <asp:ListItem Value="">-- Select --</asp:ListItem>
                    <asp:ListItem>Male</asp:ListItem>
                    <asp:ListItem>Female</asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>

        <div class="row" style="margin-top:10px;">
            <div class="col">
                <label for="txtExaminationDate" class="lbl">Examination Date(customized)<span class="req">*</span></label>
                <asp:TextBox ID="txtExaminationDate" runat="server" CssClass="control" TextMode="Date" />
                <asp:RequiredFieldValidator ID="rfvExamDate" runat="server"
                    ControlToValidate="txtExaminationDate" ErrorMessage="Examination Date is required."
                    Display="Dynamic" ForeColor="Red" />
            </div>

            <div class="col">
                <label for="txtIllness" class="lbl">Diagnosis<span class="req">*</span></label>
                <asp:TextBox ID="txtIllness" runat="server" CssClass="control" TextMode="MultiLine" Rows="3" />
                <asp:RequiredFieldValidator ID="rfvIllness" runat="server"
                    ControlToValidate="txtIllness" ErrorMessage="Diagnosis is required."
                    Display="Dynamic" ForeColor="Red" />
            </div>
        </div>

        <div class="row" style="margin-top:10px;">
            <div class="col">
                <label for="txtStartDate" class="lbl">From<span class="req">*</span></label>
                <asp:TextBox ID="txtStartDate" runat="server" CssClass="control" TextMode="Date" />
                <asp:RequiredFieldValidator ID="rfvStartDate" runat="server"
                    ControlToValidate="txtStartDate" ErrorMessage="Start Date is required."
                    Display="Dynamic" ForeColor="Red" />
            </div>

            <div class="col">
                <label for="txtEndDate" class="lbl">To<span class="req">*</span></label>
                <asp:TextBox ID="txtEndDate" runat="server" CssClass="control" TextMode="Date" />
                <asp:RequiredFieldValidator ID="rfvEndDate" runat="server"
                    ControlToValidate="txtEndDate" ErrorMessage="End Date is required."
                    Display="Dynamic" ForeColor="Red" />
            </div>

            <div class="col">
                <label for="txtResumeDate" class="lbl">Resume Duties On</label>
                <asp:TextBox ID="txtResumeDate" runat="server" CssClass="control" TextMode="Date" />
                <span class="hint">Date patient can resume duties.</span>
            </div>
        </div>

        <div class="actions">
            <asp:Button ID="btnSaveIllness" runat="server" Text="Save &amp; Print" CssClass="btn btn-primary" OnClick="btnSaveIllness_Click"/>
            <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn btn-secondary" OnClientClick="return resetForm();" UseSubmitBehavior="false" />
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="FooterScripts" runat="server">
    <script>
        (function setDefaultDates() {
            var today = new Date();
            var pad = n => (n < 10 ? '0' + n : n);
            var iso = today.getFullYear() + '-' + pad(today.getMonth() + 1) + '-' + pad(today.getDate());

            var exam = document.getElementById('<%= txtExaminationDate.ClientID %>');
            var start = document.getElementById('<%= txtStartDate.ClientID %>');
            var end = document.getElementById('<%= txtEndDate.ClientID %>');
            var resume = document.getElementById('<%= txtResumeDate.ClientID %>');

            if (exam && !exam.value) exam.value = iso;
            if (start && !start.value) start.value = iso;
            if (end && !end.value) end.value = iso;
            if (resume && !resume.value) resume.value = iso;
        })();

        function resetForm() {
            document.getElementById('<%= txtPatientName.ClientID %>').value = '';
            document.getElementById('<%= txtAge.ClientID %>').value = '';
            document.getElementById('<%= ddlGender.ClientID %>').selectedIndex = 0;
            document.getElementById('<%= txtExaminationDate.ClientID %>').value = '';
            document.getElementById('<%= txtIllness.ClientID %>').value = '';
            document.getElementById('<%= txtStartDate.ClientID %>').value = '';
            document.getElementById('<%= txtEndDate.ClientID %>').value = '';
            document.getElementById('<%= txtResumeDate.ClientID %>').value = '';
            document.getElementById('<%= ddlGender.ClientID %>').selectedIndex = 0;
            return false;
        }
    </script>
</asp:Content>