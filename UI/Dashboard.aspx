<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="CampusPulse.UI.Dashboard" %>
<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="cp-page-header">
    <h1 class="cp-page-title">Good <asp:Literal runat="server" ID="litGreeting"/>, <asp:Literal runat="server" ID="litGreetName"/> 👋</h1>
    <p class="cp-page-sub">Here's your life overview — <asp:Literal runat="server" ID="litDate"/></p>
  </div>
  <div class="cp-stats">
    <div class="cp-stat indigo"><div class="cp-stat-label">Study Hours</div><div class="cp-stat-value"><asp:Literal runat="server" ID="litStudyHrs"/></div><div class="cp-stat-trend">Total logged</div><div class="cp-stat-icon">📚</div></div>
    <div class="cp-stat cyan"><div class="cp-stat-label">Habits Tracked</div><div class="cp-stat-value"><asp:Literal runat="server" ID="litHabits"/></div><div class="cp-stat-trend">Days logged</div><div class="cp-stat-icon">✅</div></div>
    <div class="cp-stat violet"><div class="cp-stat-label">Journal Entries</div><div class="cp-stat-value"><asp:Literal runat="server" ID="litJournals"/></div><div class="cp-stat-trend">Total reflections</div><div class="cp-stat-icon">📓</div></div>
    <div class="cp-stat emerald"><div class="cp-stat-label">Productivity Score</div><div class="cp-stat-value"><asp:Literal runat="server" ID="litScore"/></div><div class="cp-stat-trend">Out of 100</div><div class="cp-stat-icon">🎯</div></div>
  </div>
  <div class="cp-grid-2 mb-6">
    <div class="cp-card"><div class="cp-card-title">📚 Study Hours by Subject</div><div class="cp-chart-wrap"><canvas id="studyChart"></canvas></div></div>
    <div class="cp-card"><div class="cp-card-title">😊 Mood Trend</div><div class="cp-chart-wrap"><canvas id="moodChart"></canvas></div></div>
  </div>
  <div class="cp-grid-2 mb-6">
    <div class="cp-card"><div class="cp-card-title">✅ Habit Study Hours (Last 7 Days)</div><div class="cp-chart-wrap"><canvas id="habitChart"></canvas></div></div>
    <div class="cp-card"><div class="cp-card-title">🎯 Productivity Breakdown</div><div class="cp-chart-wrap"><canvas id="productivityChart"></canvas></div></div>
  </div>
  <div class="cp-card">
    <div class="cp-card-title">⚡ Quick Actions</div>
    <div style="display:flex;gap:10px;flex-wrap:wrap;">
      <a href="StudyTracker.aspx" class="cp-btn cp-btn-primary cp-btn-sm">📚 Log Study</a>
      <a href="Journal.aspx" class="cp-btn cp-btn-secondary cp-btn-sm">📓 Write Journal</a>
      <a href="Habits.aspx" class="cp-btn cp-btn-secondary cp-btn-sm">✅ Track Habit</a>
      <a href="MoodTracker.aspx" class="cp-btn cp-btn-secondary cp-btn-sm">😊 Log Mood</a>
      <a href="Complaints.aspx" class="cp-btn cp-btn-secondary cp-btn-sm">📢 Complaint</a>
      <a href="Analytics.aspx" class="cp-btn cp-btn-secondary cp-btn-sm">📊 Analytics</a>
    </div>
  </div>
  <script>
  function loadStudyChart(d){const c=document.getElementById('studyChart');if(!d.labels.length){c.parentElement.innerHTML='<p style="text-align:center;color:var(--text3);padding:2rem;">No study data yet.</p>';return;}new Chart(c,{type:'bar',data:{labels:d.labels,datasets:[{label:'Hours',data:d.data,backgroundColor:'rgba(79,70,229,0.75)',borderRadius:6}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false}},scales:{y:{beginAtZero:true},x:{grid:{display:false}}}}});}
  function loadMoodChart(d){const c=document.getElementById('moodChart');if(!d.labels.length){c.parentElement.innerHTML='<p style="text-align:center;color:var(--text3);padding:2rem;">No mood data yet.</p>';return;}new Chart(c,{type:'line',data:{labels:d.labels,datasets:[{label:'Mood',data:d.data,borderColor:'#06B6D4',backgroundColor:'rgba(6,182,212,0.1)',fill:true,tension:0.4}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false}},scales:{y:{min:1,max:4,ticks:{callback:v=>['','Stressed','Sad','Neutral','Happy'][v]}},x:{grid:{display:false}}}}});}
  function loadHabitChart(d){const c=document.getElementById('habitChart');if(!d.labels.length){c.parentElement.innerHTML='<p style="text-align:center;color:var(--text3);padding:2rem;">No habit data yet.</p>';return;}new Chart(c,{type:'line',data:{labels:d.labels,datasets:[{label:'Study Hrs',data:d.data,borderColor:'#8B5CF6',backgroundColor:'rgba(139,92,246,0.1)',fill:true,tension:0.4}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false}},scales:{y:{beginAtZero:true},x:{grid:{display:false}}}}});}
  function loadProductivityChart(score){new Chart(document.getElementById('productivityChart'),{type:'doughnut',data:{labels:['Productive','Remaining'],datasets:[{data:[score,100-score],backgroundColor:['rgba(79,70,229,0.85)','rgba(226,232,240,0.6)'],borderWidth:0}]},options:{responsive:true,maintainAspectRatio:false,cutout:'70%',plugins:{legend:{position:'bottom'}}}});}
  </script>
</asp:Content>