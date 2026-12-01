<%@ Page Title="Anonymous Feed" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AnonymousFeed.aspx.cs" Inherits="CampusPulse.UI.AnonymousFeed" %>
<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="cp-page-header">
    <h1 class="cp-page-title">🌐 Anonymous Student Reflections</h1>
    <p class="cp-page-sub">Peer reflections shared anonymously — you are not alone in your experiences</p>
  </div>
  <div class="cp-card" style="margin-bottom:1.25rem;background:linear-gradient(135deg,rgba(79,70,229,0.04),rgba(6,182,212,0.04));">
    <p style="font-size:0.875rem;color:var(--text2);">🔒 <strong>All entries here are 100% anonymous.</strong> <a href="Journal.aspx" style="color:var(--primary);font-weight:600;">Share your own →</a></p>
  </div>
  <asp:Repeater runat="server" ID="rptFeed">
    <ItemTemplate>
      <div class="cp-card" style="margin-bottom:1rem;">
        <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:0.75rem;">
          <div style="display:flex;align-items:center;gap:10px;">
            <div style="width:36px;height:36px;background:linear-gradient(135deg,var(--primary),var(--accent2));border-radius:50%;display:flex;align-items:center;justify-content:center;color:white;font-weight:700;font-size:14px;">A</div>
            <div><div style="font-weight:600;font-size:0.875rem;">Anonymous Student</div><div style="font-size:0.75rem;color:var(--text3);"><%# Eval("EntryDate","{0:dd MMM yyyy}") %></div></div>
          </div>
          <span class="cp-badge cp-badge-indigo"><%# Eval("Mood") %></span>
        </div>
        <p style="font-size:0.9rem;color:var(--text2);line-height:1.7;"><%# Server.HtmlEncode(Eval("EntryText").ToString()) %></p>
      </div>
    </ItemTemplate>
  </asp:Repeater>
  <asp:Label runat="server" ID="lblEmpty" Visible="false" Text="&lt;div class='cp-card' style='text-align:center;padding:3rem;color:var(--text3);'&gt;No reflections yet. Be the first! 🌐&lt;/div&gt;"/>
</asp:Content>