<%@ Page Title="Complaints" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Complaints.aspx.cs" Inherits="CampusPulse.UI.Complaints" %>
<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="cp-page-header">
    <h1 class="cp-page-title">📢 Complaints</h1>
    <p class="cp-page-sub">Report any issue — academic, hostel, peer pressure, anything that's bothering you.</p>
  </div>
  <asp:Label runat="server" ID="lblMsg" Visible="false"/>
  <div class="cp-grid-2 mb-6">
    <div class="cp-card">
      <div class="cp-card-title">➕ File a Complaint</div>
      <asp:ValidationSummary runat="server" CssClass="validation-summary-errors"/>
      <div class="cp-form-group">
        <label class="cp-label">Subject</label>
        <asp:TextBox runat="server" ID="txtSubject" CssClass="cp-input" placeholder="e.g. Hostel water issue, exam pressure..."/>
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtSubject"
          ErrorMessage="Subject is required" Display="Dynamic" CssClass="field-validation-error"/>
      </div>
      <div class="cp-form-group">
        <label class="cp-label">Description</label>
        <asp:TextBox runat="server" ID="txtDesc" CssClass="cp-textarea" TextMode="MultiLine" Rows="5"
          placeholder="Describe your complaint in detail..."/>
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtDesc"
          ErrorMessage="Description is required" Display="Dynamic" CssClass="field-validation-error"/>
        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtDesc"
          ValidationExpression="[\s\S]{10,}" ErrorMessage="Min 10 characters"
          Display="Dynamic" CssClass="field-validation-error"/>
      </div>
      <asp:Button runat="server" ID="btnSubmit" Text="📢 Submit Complaint"
        CssClass="cp-btn cp-btn-primary" OnClick="BtnSubmit_Click"/>
    </div>
    <div class="cp-card">
      <div class="cp-card-title">📊 Your Stats</div>
      <div style="display:flex;gap:1rem;flex-wrap:wrap;">
        <div style="text-align:center;flex:1;padding:1rem;background:var(--bg2);border-radius:var(--radius-sm);">
          <div style="font-size:1.8rem;font-weight:800;color:var(--primary);"><asp:Literal runat="server" ID="litTotal"/></div>
          <div style="font-size:0.75rem;color:var(--text3);">Total Filed</div>
        </div>
        <div style="text-align:center;flex:1;padding:1rem;background:var(--bg2);border-radius:var(--radius-sm);">
          <div style="font-size:1.8rem;font-weight:800;color:var(--success);"><asp:Literal runat="server" ID="litResolved"/></div>
          <div style="font-size:0.75rem;color:var(--text3);">Resolved</div>
        </div>
        <div style="text-align:center;flex:1;padding:1rem;background:var(--bg2);border-radius:var(--radius-sm);">
          <div style="font-size:1.8rem;font-weight:800;color:var(--warning);"><asp:Literal runat="server" ID="litOpen"/></div>
          <div style="font-size:0.75rem;color:var(--text3);">Open</div>
        </div>
      </div>
    </div>
  </div>
  <div class="cp-card">
    <div class="cp-card-title">📋 Your Complaints</div>
    <div class="cp-table-wrap">
      <asp:GridView runat="server" ID="gvComplaints" CssClass="cp-table" AutoGenerateColumns="false" GridLines="None">
        <Columns>
          <asp:BoundField DataField="CreatedOn" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}"/>
          <asp:BoundField DataField="Subject" HeaderText="Subject"/>
          <asp:BoundField DataField="Description" HeaderText="Description"/>
          <asp:TemplateField HeaderText="Status">
            <ItemTemplate>
              <span class='cp-badge <%# GetStatusBadge(Eval("Status").ToString()) %>'><%# Eval("Status") %></span>
            </ItemTemplate>
          </asp:TemplateField>
        </Columns>
        <EmptyDataTemplate><div style="padding:2rem;text-align:center;color:var(--text3);">No complaints filed yet.</div></EmptyDataTemplate>
      </asp:GridView>
    </div>
  </div>
</asp:Content>
