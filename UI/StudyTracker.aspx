<%@ Page Title="Study Tracker" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="StudyTracker.aspx.cs" Inherits="CampusPulse.UI.StudyTracker" %>
<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="cp-page-header">
    <h1 class="cp-page-title">📚 Study Tracker</h1>
    <p class="cp-page-sub">Log your study sessions and track academic progress</p>
  </div>
  <asp:Label runat="server" ID="lblMsg" Visible="false"/>
  <div class="cp-grid-2 mb-6">
    <div class="cp-card">
      <div class="cp-card-title">➕ Log Study Session</div>
      <asp:ValidationSummary runat="server" CssClass="validation-summary-errors"/>
      <div class="cp-form-group">
        <label class="cp-label">Subject / Topic</label>
        <asp:TextBox runat="server" ID="txtSubject" CssClass="cp-input" placeholder="e.g. Data Structures"/>
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtSubject" ErrorMessage="Subject is required" Display="Dynamic" CssClass="field-validation-error"/>
      </div>
      <div class="cp-form-group">
        <label class="cp-label">Hours Studied</label>
        <asp:TextBox runat="server" ID="txtHours" CssClass="cp-input" placeholder="e.g. 2.5"/>
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtHours" ErrorMessage="Hours required" Display="Dynamic" CssClass="field-validation-error"/>
        <asp:RangeValidator runat="server" ControlToValidate="txtHours" Type="Double" MinimumValue="0.1" MaximumValue="24" ErrorMessage="Hours must be 0.1–24" Display="Dynamic" CssClass="field-validation-error"/>
      </div>
      <div class="cp-form-group">
        <label class="cp-label">Date</label>
        <asp:TextBox runat="server" ID="txtDate" CssClass="cp-input" TextMode="Date"/>
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtDate" ErrorMessage="Date required" Display="Dynamic" CssClass="field-validation-error"/>
      </div>
      <asp:Button runat="server" ID="btnAdd" Text="📚 Log Session" CssClass="cp-btn cp-btn-primary" OnClick="btnAdd_Click"/>
    </div>
    <div class="cp-card">
      <div class="cp-card-title">📊 Hours by Subject</div>
      <div class="cp-chart-wrap"><canvas id="subjectChart"></canvas></div>
    </div>
  </div>
  <div class="cp-card">
    <div class="cp-card-title">📋 Study Log</div>
    <div class="cp-table-wrap">
      <asp:GridView runat="server" ID="gvStudy" CssClass="cp-table" AutoGenerateColumns="false" DataKeyNames="ID" OnRowCommand="gvStudy_RowCommand" GridLines="None">
        <Columns>
          <asp:BoundField DataField="Subject" HeaderText="Subject"/>
          <asp:BoundField DataField="Hours" HeaderText="Hours" DataFormatString="{0:0.0}"/>
          <asp:BoundField DataField="Date" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}"/>
          <asp:ButtonField CommandName="DeleteRow" Text="🗑 Delete" ButtonType="Link" ControlStyle-CssClass="cp-btn cp-btn-link cp-btn-sm" HeaderText="Action"/>
        </Columns>
        <EmptyDataTemplate><div style="padding:2rem;text-align:center;color:var(--text3);">No sessions yet. Add your first one! 📚</div></EmptyDataTemplate>
      </asp:GridView>
    </div>
  </div>
  <script>
  function loadSubjectChart(d){const c=document.getElementById('subjectChart');if(!d.labels.length){c.parentElement.innerHTML='<p style="text-align:center;color:var(--text3);padding:2rem;">Log sessions to see chart</p>';return;}new Chart(c,{type:'doughnut',data:{labels:d.labels,datasets:[{data:d.data,backgroundColor:['rgba(79,70,229,0.8)','rgba(6,182,212,0.8)','rgba(139,92,246,0.8)','rgba(16,185,129,0.8)','rgba(245,158,11,0.8)'],borderWidth:0}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{position:'bottom'}}}});}
  </script>
</asp:Content>