<%@ Page Title="Add Payment Receipt" Language="C#" MasterPageFile="~/MainMaster.Master" AutoEventWireup="true" CodeBehind="AddPaymentReceipt.aspx.cs" Inherits="Small_Hospital_Patient_Record_System.PaymentReceipt" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-card { background:#fff; border:1px solid #e5e7eb; border-radius:12px; padding:20px; max-width:600px; margin:auto; }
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
    <h2>Add Cash Receipt</h2>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="hint" HeaderText="Please fix the following:" />
    <asp:Label ID="lblMsg" runat="server" />

    <div class="form-card">
        <asp:Panel ID="pnlReceiptId" runat="server" Visible="false" Style="margin-bottom:12px;">
            <span class="lbl">Receipt ID</span>
            <asp:TextBox ID="txtReceiptId" runat="server" CssClass="control" ReadOnly="true" />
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
                <label for="txtAge" class="lbl">Age/Sex</label>
                <asp:TextBox ID="txtAge" runat="server" CssClass="control" Placeholder="e.g., 34/M" />
            </div>
        </div>

        <div class="row" style="margin-top:10px;">
            <div class="col">
                <label for="txtAmount" class="lbl">Amount (₹)<span class="req">*</span></label>
                <asp:TextBox ID="txtAmount" runat="server" CssClass="control" TextMode="Number" />
                <asp:RequiredFieldValidator ID="rfvAmount" runat="server"
                    ControlToValidate="txtAmount" ErrorMessage="Amount is required."
                    Display="Dynamic" ForeColor="Red" />
            </div>

            <div class="col">
                <label for="txtAmountWords" class="lbl">Amount in Words</label>
                <asp:TextBox ID="txtAmountWords" runat="server" CssClass="control" TextMode="MultiLine" Rows="2" />
            </div>
        </div>

        <div class="row" style="margin-top:10px;">
    <!-- Consultation Date -->
    <div class="col">
        <label for="txtConsultDate" class="lbl">Consultation Date<span class="req">*</span></label>
        <asp:TextBox ID="txtConsultDate" runat="server" CssClass="control" TextMode="Date" />
        <asp:RequiredFieldValidator ID="rfvConsultDate" runat="server"
            ControlToValidate="txtConsultDate" ErrorMessage="Consultation Date is required."
            Display="Dynamic" ForeColor="Red" />
    </div>

    <!-- Customised Date -->
    <div class="col">
        <label for="txtCustomDate" class="lbl">Customised Date</label>
        <asp:TextBox ID="txtCustomDate" runat="server" CssClass="control" TextMode="Date" />
        <span class="hint">Use this if receipt date is different.</span>
    </div>
</div>


        <div class="actions">
            <asp:Button ID="btnSaveReceipt" runat="server" Text="Save &amp; Print" CssClass="btn btn-primary" OnClick="btnSaveReceipt_Click" />
            <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn btn-secondary" OnClientClick="return resetForm();" UseSubmitBehavior="false" />
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="FooterScripts" runat="server">
    <script>
        // Set default dates to today
        (function setDefaultDate() {
            var today = new Date();
            var pad = n => (n < 10 ? '0' + n : n);
            var iso = today.getFullYear() + '-' + pad(today.getMonth() + 1) + '-' + pad(today.getDate());

            var consult = document.getElementById('<%= txtConsultDate.ClientID %>');
        if (consult && !consult.value) consult.value = iso;

        var custom = document.getElementById('<%= txtCustomDate.ClientID %>');
            if (custom && !custom.value) custom.value = iso;   // if you DON'T want default, remove this line
        })();

        function resetForm() {
            document.getElementById('<%= txtPatientName.ClientID %>').value = '';
        document.getElementById('<%= txtAge.ClientID %>').value = '';
        document.getElementById('<%= txtAmount.ClientID %>').value = '';
        document.getElementById('<%= txtAmountWords.ClientID %>').value = '';
        document.getElementById('<%= txtConsultDate.ClientID %>').value = '';
        var custom = document.getElementById('<%= txtCustomDate.ClientID %>');
            if (custom) custom.value = '';
            return false;
        }
    </script>

</asp:Content>
