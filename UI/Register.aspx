<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="CampusPulse.UI.Register" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8" /><meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Register — CampusPulse</title>
<link rel="stylesheet" href="~/Content/campuspulse.css" />
</head>
<body>
<form id="form1" runat="server">
<div class="cp-auth-page">
  <div class="cp-auth-card" style="max-width:480px;">
    <div class="cp-auth-logo">
      <div class="cp-auth-logo-icon">CP</div>
      <div class="cp-auth-logo-text">
        <h1>CampusPulse</h1>
        <p>Student Life Intelligence Platform</p>
      </div>
    </div>
    <h2 class="cp-auth-title">Create your account</h2>
    <p class="cp-auth-sub">Join thousands of students tracking their life</p>

    <asp:ValidationSummary runat="server" CssClass="validation-summary-errors" HeaderText="Please fix the following:" />
    <asp:Label runat="server" ID="lblMsg" Visible="false" />

    <div class="cp-form-group">
      <label class="cp-label">Full Name</label>
      <asp:TextBox runat="server" ID="txtFullName" CssClass="cp-input" placeholder="Your full name" />
      <asp:RequiredFieldValidator runat="server" ControlToValidate="txtFullName"
        ErrorMessage="Full name is required" Display="Dynamic" CssClass="field-validation-error" />
    </div>

    <div class="cp-form-group">
      <label class="cp-label">Email Address</label>
      <asp:TextBox runat="server" ID="txtEmail" CssClass="cp-input" placeholder="you@college.edu" TextMode="Email" />
      <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail"
        ErrorMessage="Email is required" Display="Dynamic" CssClass="field-validation-error" />
      <asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail"
        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
        ErrorMessage="Invalid email format" Display="Dynamic" CssClass="field-validation-error" />
    </div>

    <div class="cp-form-group">
      <label class="cp-label">Username</label>
      <asp:TextBox runat="server" ID="txtUsername" CssClass="cp-input" placeholder="Choose a username" />
      <asp:RequiredFieldValidator runat="server" ControlToValidate="txtUsername"
        ErrorMessage="Username is required" Display="Dynamic" CssClass="field-validation-error" />
      <asp:RegularExpressionValidator runat="server" ControlToValidate="txtUsername"
        ValidationExpression="[a-zA-Z0-9_]{4,20}"
        ErrorMessage="4-20 chars, letters/numbers/underscore only" Display="Dynamic" CssClass="field-validation-error" />
    </div>

    <div class="cp-form-group">
      <label class="cp-label">Password</label>
      <asp:TextBox runat="server" ID="txtPassword" CssClass="cp-input" TextMode="Password" placeholder="Min 6 characters" />
      <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPassword"
        ErrorMessage="Password is required" Display="Dynamic" CssClass="field-validation-error" />
      <asp:RegularExpressionValidator runat="server" ControlToValidate="txtPassword"
        ValidationExpression=".{6,}" ErrorMessage="Password must be at least 6 characters"
        Display="Dynamic" CssClass="field-validation-error" />
    </div>

    <div class="cp-form-group">
      <label class="cp-label">Confirm Password</label>
      <asp:TextBox runat="server" ID="txtConfirm" CssClass="cp-input" TextMode="Password" placeholder="Repeat password" />
      <asp:CompareValidator runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtPassword"
        ErrorMessage="Passwords do not match" Display="Dynamic" CssClass="field-validation-error" />
    </div>

    <asp:Button runat="server" ID="btnRegister" Text="Create Account →" CssClass="cp-btn cp-btn-primary"
      OnClick="btnRegister_Click" style="width:100%;justify-content:center;" />

    <p style="text-align:center;margin-top:1.25rem;font-size:0.875rem;color:var(--text2);">
      Already have an account? <asp:HyperLink runat="server" NavigateUrl="~/UI/Login.aspx"
        style="color:var(--primary);font-weight:600;">Sign in</asp:HyperLink>
    </p>
  </div>
</div>
<!-- Niyati Dhandhukia | SY IT A | Roll: 31010924015 -->
</form>
</body>
</html>
