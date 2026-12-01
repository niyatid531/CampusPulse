<%@ Page Title="Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="CampusPulse.UI.Profile" %>
<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="cp-page-header">
    <h1 class="cp-page-title">👤 My Profile</h1>
    <p class="cp-page-sub">Manage your account information</p>
  </div>
  <asp:Label runat="server" ID="lblMsg" Visible="false"/>
  <div class="cp-grid-2">
    <div class="cp-card">
      <div style="text-align:center;margin-bottom:1.5rem;">
        <div style="width:80px;height:80px;background:linear-gradient(135deg,var(--primary),var(--accent2));border-radius:50%;display:flex;align-items:center;justify-content:center;color:white;font-weight:800;font-size:2rem;margin:0 auto 1rem;"><asp:Literal runat="server" ID="litAvatarInitial"/></div>
        <div style="font-weight:700;font-size:1.1rem;"><asp:Literal runat="server" ID="litFullName"/></div>
        <div style="color:var(--text3);font-size:0.875rem;"><asp:Literal runat="server" ID="litUsername"/></div>
        <span class="cp-badge cp-badge-indigo" style="margin-top:8px;display:inline-flex;"><asp:Literal runat="server" ID="litRole"/></span>
      </div>
      <div style="border-top:1px solid var(--border);padding-top:1rem;">
        <div style="display:flex;justify-content:space-between;padding:10px 0;border-bottom:1px solid var(--border);font-size:0.875rem;"><span style="color:var(--text3);">Email</span><strong><asp:Literal runat="server" ID="litEmail"/></strong></div>
        <div style="display:flex;justify-content:space-between;padding:10px 0;border-bottom:1px solid var(--border);font-size:0.875rem;"><span style="color:var(--text3);">Member Since</span><strong><asp:Literal runat="server" ID="litJoined"/></strong></div>
        <div style="display:flex;justify-content:space-between;padding:10px 0;font-size:0.875rem;"><span style="color:var(--text3);">Productivity Score</span><strong style="color:var(--primary);"><asp:Literal runat="server" ID="litScore"/>%</strong></div>
      </div>
    </div>
    <div class="cp-card">
      <div class="cp-card-title">🔒 Change Password</div>
      <asp:ValidationSummary runat="server" CssClass="validation-summary-errors"/>
      <div class="cp-form-group"><label class="cp-label">Current Password</label><asp:TextBox runat="server" ID="txtCurrent" CssClass="cp-input" TextMode="Password" placeholder="Current password"/><asp:RequiredFieldValidator runat="server" ControlToValidate="txtCurrent" ErrorMessage="Current password required" Display="Dynamic" CssClass="field-validation-error"/></div>
      <div class="cp-form-group"><label class="cp-label">New Password</label><asp:TextBox runat="server" ID="txtNew" CssClass="cp-input" TextMode="Password" placeholder="New password (min 6 chars)"/><asp:RequiredFieldValidator runat="server" ControlToValidate="txtNew" ErrorMessage="New password required" Display="Dynamic" CssClass="field-validation-error"/><asp:RegularExpressionValidator runat="server" ControlToValidate="txtNew" ValidationExpression=".{6,}" ErrorMessage="Min 6 characters" Display="Dynamic" CssClass="field-validation-error"/></div>
      <div class="cp-form-group"><label class="cp-label">Confirm New Password</label><asp:TextBox runat="server" ID="txtConfirm" CssClass="cp-input" TextMode="Password" placeholder="Confirm new password"/><asp:CompareValidator runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtNew" ErrorMessage="Passwords do not match" Display="Dynamic" CssClass="field-validation-error"/></div>
      <asp:Button runat="server" ID="btnChange" Text="🔒 Update Password" CssClass="cp-btn cp-btn-primary" OnClick="btnChange_Click"/>
    </div>
  </div>
</asp:Content>