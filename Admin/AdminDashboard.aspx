<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="CampusPulse.Admin.AdminDashboard" %>
<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="cp-page-header">
    <h1 class="cp-page-title">🛠 Admin Dashboard</h1>
    <p class="cp-page-sub">System overview — aggregated data only. Student privacy protected.</p>
  </div>
  <div class="cp-stats">
    <div class="cp-stat indigo"><div class="cp-stat-label">Total Students</div><div class="cp-stat-value"><asp:Literal runat="server" ID="litStudents"/></div><div class="cp-stat-trend">registered users</div><div class="cp-stat-icon">👥</div></div>
    <div class="cp-stat cyan"><div class="cp-stat-label">Total Complaints</div><div class="cp-stat-value"><asp:Literal runat="server" ID="litComplaints"/></div><div class="cp-stat-trend">all time</div><div class="cp-stat-icon">📢</div></div>
    <div class="cp-stat violet"><div class="cp-stat-label">Open Complaints</div><div class="cp-stat-value"><asp:Literal runat="server" ID="litOpen"/></div><div class="cp-stat-trend">need attention</div><div class="cp-stat-icon">🔔</div></div>
    <div class="cp-stat emerald"><div class="cp-stat-label">Resolved</div><div class="cp-stat-value"><asp:Literal runat="server" ID="litResolved"/></div><div class="cp-stat-trend">complaints closed</div><div class="cp-stat-icon">✅</div></div>
  </div>
  <div class="cp-grid-2 mb-6">
    <div class="cp-card"><div class="cp-card-title">📢 Complaints by Category</div><div class="cp-chart-wrap"><canvas id="complaintChart"></canvas></div></div>
    <div class="cp-card"><div class="cp-card-title">😊 Overall Mood Distribution</div><div class="cp-chart-wrap"><canvas id="moodChart"></canvas></div></div>
  </div>
  <div class="cp-card">
    <div class="cp-card-title">📚 Top Study Subjects (Aggregated)</div>
    <div class="cp-table-wrap">
      <asp:GridView runat="server" ID="gvSubjects" CssClass="cp-table" AutoGenerateColumns="false" GridLines="None">
        <Columns>
          <asp:BoundField DataField="Subject" HeaderText="Subject"/>
          <asp:BoundField DataField="TotalHours" HeaderText="Total Hours" DataFormatString="{0:0.0}"/>
        </Columns>
        <EmptyDataTemplate><div style="padding:1.5rem;text-align:center;color:var(--text3);">No data yet</div></EmptyDataTemplate>
      </asp:GridView>
    </div>
  </div>
  <script>
  function loadAdminCharts(c,m){
    if(c.labels.length) new Chart(document.getElementById('complaintChart'),{type:'bar',data:{labels:c.labels,datasets:[{label:'Count',data:c.data,backgroundColor:'rgba(79,70,229,0.75)',borderRadius:6}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false}},scales:{y:{beginAtZero:true},x:{grid:{display:false}}}}});
    if(m.labels.length) new Chart(document.getElementById('moodChart'),{type:'doughnut',data:{labels:m.labels,datasets:[{data:m.data,backgroundColor:['rgba(16,185,129,0.8)','rgba(79,70,229,0.8)','rgba(6,182,212,0.8)','rgba(239,68,68,0.8)'],borderWidth:0}]},options:{responsive:true,maintainAspectRatio:false,cutout:'60%',plugins:{legend:{position:'bottom'}}}});
  }
  </script>
</asp:Content>