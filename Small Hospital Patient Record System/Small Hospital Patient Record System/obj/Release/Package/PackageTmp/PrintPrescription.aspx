<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.Master" AutoEventWireup="true" CodeBehind="PrintPrescription.aspx.cs" Inherits="Small_Hospital_Patient_Record_System.PrintPrescription" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* A5 portrait print */
        @page { size: A5 portrait; margin: 10mm; }
        @media print { body { -webkit-print-color-adjust: exact; print-color-adjust: exact; } }
        body { font-family: Arial, sans-serif; color:#111; }
        .hdr { display:flex; justify-content:space-between; border-bottom:2px solid #000; padding-bottom:6px; margin-bottom:8px; }
        .clinic { font-size:20px; font-weight:700; }
        .addr { font-size:12px; margin-top:2px; }
        .doc  { text-align:right; }
        .doc .name { font-weight:700; }
        .kv { margin:6px 0 10px; font-size:13px; }
        .kv span { display:inline-block; min-width:110px; }
        .rx { font-family: 'Times New Roman', Times, serif; font-size:22px; font-weight:700; margin:10px 0 6px; }
        table.grid { width:100%; border-collapse:collapse; font-size:12px; }
        table.grid th, table.grid td { border:1px solid #000; padding:4px; text-align:center; }
        table.grid th.txt, table.grid td.txt { text-align:left; }
        .lines { margin-top:8px; height:330px; border-top:1px solid #000; position:relative; }
        .lines .row { position:relative; height:22px; border-bottom:1px solid #000; }
        .muted { color:#444; font-size:12px; }
        .footer { margin-top:8px; font-size:11px; }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="PageHeading" runat="server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <body onload="window.print()">
    <form id="form1" runat="server">
        <div class="hdr">
            <div>
                <div class="clinic"><asp:Literal ID="litClinicName" runat="server" /></div>
                <div class="addr"><asp:Literal ID="litAddress" runat="server" /> — <span class="muted">मो.</span> <asp:Literal ID="litPhone" runat="server" /></div>
            </div>
            <div class="doc">
                <div class="name"><asp:Literal ID="litDoctorName" runat="server" /></div>
                <div><asp:Literal ID="litDegree" runat="server" /></div>
                <div><asp:Literal ID="litRegNo" runat="server" /></div>
                <div><asp:Literal ID="litExtra" runat="server" /></div>
            </div>
        </div>

        <div class="kv">
            <span>Date: <asp:Literal ID="litDate" runat="server" /></span>
            <span>BP: <asp:Literal ID="litBP" runat="server" /> mm of Hg</span>
            <span>Pulse: <asp:Literal ID="litPulse" runat="server" /> /min</span>
            <span>Weight: <asp:Literal ID="litWeight" runat="server" /> Kg</span>
        </div>

        <div class="rx">Rx</div>

        <!-- dosing grid like the pad -->
        <asp:Repeater ID="repItems" runat="server">
            <HeaderTemplate>
                <table class="grid">
                    <thead>
                        <tr>
                            <th class="txt">औषध</th>
                            <th colspan="2">सकाळ</th>
                            <th colspan="2">दुपार</th>
                            <th colspan="2">रात्र</th>
                            <th>दिवस</th>
                        </tr>
                        <tr>
                            <th class="txt"></th>
                            <th>जेवण आधी</th><th>जेवण नंतर</th>
                            <th>जेवण आधी</th><th>जेवण नंतर</th>
                            <th>जेवण आधी</th><th>जेवण नंतर</th>
                            <th>ना.</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                        <tr>
                            <td class="txt"><%# Eval("DrugName") %></td>
                            <td><%# (bool)Eval("MorningBefore") ? "✓" : "" %></td>
                            <td><%# (bool)Eval("MorningAfter")  ? "✓" : "" %></td>
                            <td><%# (bool)Eval("AfternoonBefore") ? "✓" : "" %></td>
                            <td><%# (bool)Eval("AfternoonAfter")  ? "✓" : "" %></td>
                            <td><%# (bool)Eval("NightBefore") ? "✓" : "" %></td>
                            <td><%# (bool)Eval("NightAfter")  ? "✓" : "" %></td>
                            <td><%# Eval("Days") %></td>
                        </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
            </FooterTemplate>
        </asp:Repeater>

        <div class="footer">
            <asp:Literal ID="litNotes" runat="server" />
        </div>
    </form>
</body>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="FooterScripts" runat="server">
</asp:Content>
