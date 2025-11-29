<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PaymentReceiptReport.aspx.cs" Inherits="Small_Hospital_Patient_Record_System.PaymentReceiptReport" %>
<%@ Register assembly="Microsoft.ReportViewer.WebForms" namespace="Microsoft.Reporting.WebForms" tagprefix="rsweb" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <rsweb:ReportViewer ID="ReportViewer1" runat="server" Height="672px" Width="870px" CssClass="auto-style1">
        </rsweb:ReportViewer>
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>
        <asp:Label ID="lblMsg" runat="server" Text="Label"></asp:Label>
    </form>
</body>
</html>
