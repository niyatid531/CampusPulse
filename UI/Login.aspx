<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="CampusPulse.UI.Login" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8"/><meta name="viewport" content="width=device-width,initial-scale=1.0"/>
<title>Login — CampusPulse</title>
<link rel="stylesheet" href="../Content/campuspulse.css"/>
</head>
<body>
<form id="form1" runat="server">
<div class="cp-auth-page">
  <div class="cp-auth-card">
    <div class="cp-auth-logo">
      <div class="cp-auth-logo-icon">CP</div>
      <div class="cp-auth-logo-text">
        <h1>CampusPulse</h1>
        <p>Student Life Intelligence Platform</p>
      </div>
    </div>
    <h2 class="cp-auth-title">Welcome back 👋</h2>
    <p class="cp-auth-sub">Sign in with your email address</p>

    <asp:ValidationSummary runat="server" CssClass="validation-summary-errors"/>
    <asp:Label runat="server" ID="lblError" CssClass="cp-alert cp-alert-danger" Visible="false"/>

    <div class="cp-form-group">
      <label class="cp-label">Email Address</label>
      <asp:TextBox runat="server" ID="txtUsername" CssClass="cp-input" placeholder="Enter your email"/>
      <asp:RequiredFieldValidator runat="server" ControlToValidate="txtUsername"
        ErrorMessage="Email is required" Display="Dynamic" CssClass="field-validation-error"/>
    </div>

    <div class="cp-form-group">
      <label class="cp-label">Password</label>
      <asp:TextBox runat="server" ID="txtPassword" CssClass="cp-input" TextMode="Password" placeholder="Enter password"/>
      <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPassword"
        ErrorMessage="Password is required" Display="Dynamic" CssClass="field-validation-error"/>
    </div>

    <asp:Button runat="server" ID="btnLogin" Text="Sign In →" CssClass="cp-btn cp-btn-primary"
      OnClick="btnLogin_Click" style="width:100%;justify-content:center;"/>

    <p style="text-align:center;margin-top:1.25rem;font-size:0.875rem;color:var(--text2);">
      New student? <a href="Register.aspx" style="color:var(--primary);font-weight:600;">Create account</a>
    </p>
  </div>
</div>
<!-- Niyati Dhandhukia | SY IT A | Roll: 31010924015 -->
</form>
</body>
</html>
