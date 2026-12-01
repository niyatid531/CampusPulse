<%@ Page Title="Manage Complaints" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageComplaints.aspx.cs" Inherits="CampusPulse.Admin.ManageComplaints" %>
<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="cp-page-header">
    <h1 class="cp-page-title">📢 Manage Complaints</h1>
    <p class="cp-page-sub">Review and resolve student complaints.</p>
  </div>
  <asp:Label runat="server" ID="lblMsg" Visible="false"/>
  <div class="cp-card mb-6">
    <div style="display:flex;align-items:center;gap:1rem;">
      <div>
        <label class="cp-label" style="margin-bottom:4px;">Filter by Status</label>
        <asp:DropDownList runat="server" ID="ddlFilter" CssClass="cp-select" style="width:180px;"
          AutoPostBack="true" OnSelectedIndexChanged="ddlFilter_Changed">
          <asp:ListItem Value="">All</asp:ListItem>
          <asp:ListItem Value="Open">Open</asp:ListItem>
          <asp:ListItem Value="In Progress">In Progress</asp:ListItem>
          <asp:ListItem Value="Resolved">Resolved</asp:ListItem>
        </asp:DropDownList>
      </div>
    </div>
  </div>
  <div class="cp-card">
    <div class="cp-card-title">📋 All Complaints</div>
    <div class="cp-table-wrap">
      <asp:GridView runat="server" ID="gvComplaints" CssClass="cp-table" AutoGenerateColumns="false"
        DataKeyNames="ComplaintID" OnRowCommand="gvComplaints_RowCommand" GridLines="None"
        AllowPaging="true" PageSize="15" OnPageIndexChanging="gvComplaints_PageIndexChanging">
        <Columns>
          <asp:BoundField DataField="CreatedOn" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}"/>
          <asp:BoundField DataField="StudentName" HeaderText="Student"/>
          <asp:BoundField DataField="Subject" HeaderText="Subject"/>
          <asp:BoundField DataField="Description" HeaderText="Description"/>
          <asp:TemplateField HeaderText="Status">
            <ItemTemplate>
              <span class='cp-badge <%# GetStatusBadge(Eval("Status").ToString()) %>'><%# Eval("Status") %></span>
            </ItemTemplate>
          </asp:TemplateField>
          <asp:TemplateField HeaderText="Action">
            <ItemTemplate>
              <asp:LinkButton runat="server" CommandName="SetResolved" CommandArgument='<%# Eval("ComplaintID") %>'
                CssClass="cp-btn cp-btn-success cp-btn-sm" Text="✅ Resolve"/>
              <asp:LinkButton runat="server" CommandName="SetProgress" CommandArgument='<%# Eval("ComplaintID") %>'
                CssClass="cp-btn cp-btn-secondary cp-btn-sm" Text="🔄 In Progress" style="margin-left:4px;"/>
            </ItemTemplate>
          </asp:TemplateField>
        </Columns>
        <EmptyDataTemplate><div style="padding:2rem;text-align:center;color:var(--text3);">No complaints found.</div></EmptyDataTemplate>
      </asp:GridView>
    </div>
  </div>
</asp:Content>
