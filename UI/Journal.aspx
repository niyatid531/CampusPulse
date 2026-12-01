<%@ Page Title="Journal" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Journal.aspx.cs" Inherits="CampusPulse.UI.Journal" %>
<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="cp-page-header">
    <h1 class="cp-page-title">📓 My Journal</h1>
    <p class="cp-page-sub">Reflect on your day, emotions and experiences — your private space</p>
  </div>
  <asp:Label runat="server" ID="lblMsg" Visible="false"/>
  <asp:HiddenField runat="server" ID="hfEditID" Value="0"/>
  <div class="cp-card mb-6">
    <div class="cp-card-title">✍️ <asp:Literal runat="server" ID="litFormTitle" Text="Add / Edit Journal Entry"/></div>
    <asp:ValidationSummary runat="server" CssClass="validation-summary-errors"/>
    <div class="cp-form-group">
      <label class="cp-label">Your Thoughts</label>
      <asp:TextBox runat="server" ID="txtEntry" CssClass="cp-textarea" TextMode="MultiLine" Rows="5" placeholder="Write freely... What happened today? How are you feeling?"/>
      <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEntry" ErrorMessage="Please write something" Display="Dynamic" CssClass="field-validation-error"/>
    </div>
    <div class="cp-form-group">
      <label class="cp-label">How are you feeling?</label>
      <asp:DropDownList runat="server" ID="ddlMood" CssClass="cp-select">
        <asp:ListItem Value="Happy">😊 Happy</asp:ListItem>
        <asp:ListItem Value="Neutral">😐 Neutral</asp:ListItem>
        <asp:ListItem Value="Sad">😢 Sad</asp:ListItem>
        <asp:ListItem Value="Stressed">😰 Stressed</asp:ListItem>
      </asp:DropDownList>
    </div>
    <div style="display:flex;gap:2rem;align-items:center;margin-bottom:1.25rem;">
      <label style="display:flex;align-items:center;gap:8px;font-size:0.875rem;font-weight:500;cursor:pointer;"><asp:CheckBox runat="server" ID="chkPrivate"/> Keep this entry private</label>
      <label style="display:flex;align-items:center;gap:8px;font-size:0.875rem;font-weight:500;cursor:pointer;"><asp:CheckBox runat="server" ID="chkAnon"/> Share anonymously with peers</label>
    </div>
    <div style="display:flex;gap:10px;">
      <asp:Button runat="server" ID="btnSave" Text="💾 Save Entry" CssClass="cp-btn cp-btn-primary" OnClick="btnSave_Click"/>
      <asp:Button runat="server" ID="btnCancel" Text="Cancel" CssClass="cp-btn cp-btn-secondary" OnClick="btnCancel_Click" CausesValidation="false" Visible="false"/>
    </div>
  </div>
  <div class="cp-card">
    <div class="cp-card-title">📋 Your Journal Entries</div>
    <div class="cp-table-wrap">
      <asp:GridView runat="server" ID="gvJournal" CssClass="cp-table" AutoGenerateColumns="false" DataKeyNames="JournalID" OnRowCommand="gvJournal_RowCommand" GridLines="None">
        <Columns>
          <asp:BoundField DataField="EntryDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}"/>
          <asp:BoundField DataField="Mood" HeaderText="Mood"/>
          <asp:BoundField DataField="EntryContent" HeaderText="Entry"/>
          <asp:TemplateField HeaderText="Private"><ItemTemplate><%# Convert.ToBoolean(Eval("IsPrivate")) ? "🔒 Yes" : "🌐 No" %></ItemTemplate></asp:TemplateField>
          <asp:ButtonField CommandName="EditRow" Text="✏️ Edit" ButtonType="Link" ControlStyle-CssClass="cp-btn cp-btn-link cp-btn-sm" HeaderText=""/>
          <asp:ButtonField CommandName="DeleteRow" Text="🗑 Delete" ButtonType="Link" ControlStyle-CssClass="cp-btn cp-btn-link cp-btn-sm" HeaderText=""/>
        </Columns>
        <EmptyDataTemplate><div style="padding:2rem;text-align:center;color:var(--text3);">No journal entries yet. Start writing! 📓</div></EmptyDataTemplate>
      </asp:GridView>
    </div>
  </div>
</asp:Content>