<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="illnessReport.aspx.cs" Inherits="Small_Hospital_Patient_Record_System.illnessReport" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms" Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Illness Certificate Report</title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server" />

        <asp:Label ID="lblMsg" runat="server" Text="" ForeColor="Red" />

        <rsweb:ReportViewer 
            ID="ReportViewer1" 
            runat="server" 
            Width="100%" 
            Height="700px" 
            ProcessingMode="Local" 
            Font-Names="Segoe UI" 
            Font-Size="8pt">
        </rsweb:ReportViewer>
    </form>
</body>
</html>
