<%@ Page Title="" Language="C#" MasterPageFile="~/MainMaster.Master" AutoEventWireup="true" CodeBehind="AddReference.aspx.cs" Inherits="Small_Hospital_Patient_Record_System.AddReference" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-wrap { max-width: 560px; margin: 24px auto; background: #fff; padding: 20px 24px; border: 1px solid #e5e7eb; border-radius:10px; }
        .form-wrap .control { width: 100%; padding: 10px 12px; border: 1px solid #d1d5db; border-radius: 6px; }
        .btn { background: #0ea5e9; border: none; color: #fff; padding: 10px 16px; border-radius: 6px; cursor: pointer; }
        .btn:hover { background:#0284c7; }
        .msg { display:block; margin-top:10px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageHeading" runat="server">
    <!-- Use only one heading to avoid nesting warnings -->
    <h1>Add Reference</h1>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="form-wrap">
        <label for="txtReferenceText">Reference Text</label>
        <asp:TextBox ID="txtReferenceText" runat="server" CssClass="control" TextMode="MultiLine" Rows="5"
            placeholder="Enter your reference text..."></asp:TextBox>

        <div style="margin-top:12px;">
            <asp:Button ID="btnSubmitReference" runat="server" CssClass="btn" Text="Save"
                OnClick="btnSubmitReference_Click" />
        </div>

        <!-- This is the label your code-behind uses -->
        <asp:Label ID="lblMsg" runat="server" CssClass="msg" />
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="FooterScripts" runat="server"></asp:Content>