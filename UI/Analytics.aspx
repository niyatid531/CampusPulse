<%@ Page Title="Analytics" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Analytics.aspx.cs" Inherits="CampusPulse.UI.Analytics" %>
<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="cp-page-header">
    <h1 class="cp-page-title">📊 My Analytics</h1>
    <p class="cp-page-sub">Data-driven insights into your student life across all dimensions</p>
  </div>
  <div class="cp-stats">
    <div class="cp-stat indigo"><div class="cp-stat-label">Productivity Score</div><div class="cp-stat-value"><asp:Literal runat="server" ID="litProd"/></div><div class="cp-stat-trend">out of 100</div><div class="cp-stat-icon">🎯</div></div>
    <div class="cp-stat cyan"><div class="cp-stat-label">Study Hours</div><div class="cp-stat-value"><asp:Literal runat="server" ID="litStudy"/></div><div class="cp-stat-trend">total logged</div><div class="cp-stat-icon">📚</div></div>
    <div class="cp-stat violet"><div class="cp-stat-label">Habit Days</div><div class="cp-stat-value"><asp:Literal runat="server" ID="litHabits"/></div><div class="cp-stat-trend">days tracked</div><div class="cp-stat-icon">✅</div></div>
    <div class="cp-stat emerald"><div class="cp-stat-label">Journal Entries</div><div class="cp-stat-value"><asp:Literal runat="server" ID="litJournals"/></div><div class="cp-stat-trend">reflections</div><div class="cp-stat-icon">📓</div></div>
  </div>
  <div class="cp-grid-2 mb-6">
    <div class="cp-card"><div class="cp-card-title">📚 Subject Hours Breakdown</div><div class="cp-chart-wrap"><canvas id="studyChart"></canvas></div></div>
    <div class="cp-card"><div class="cp-card-title">😊 Mood Distribution</div><div class="cp-chart-wrap"><canvas id="moodChart"></canvas></div></div>
  </div>
  <div class="cp-card mb-6">
    <div class="cp-card-title">🎯 Productivity Score Breakdown</div>
    <div style="margin-bottom:1rem;"><div style="display:flex;justify-content:space-between;font-size:0.875rem;margin-bottom:6px;"><span>📚 Academic Score <small style="color:var(--text3);">(max 40)</small></span><strong><asp:Literal runat="server" ID="litStudyScore"/>/40</strong></div><div class="cp-progress"><div class="cp-progress-bar" id="studyBar"></div></div></div>
    <div style="margin-bottom:1rem;"><div style="display:flex;justify-content:space-between;font-size:0.875rem;margin-bottom:6px;"><span>✅ Habit Score <small style="color:var(--text3);">(max 30)</small></span><strong><asp:Literal runat="server" ID="litHabitScore"/>/30</strong></div><div class="cp-progress"><div class="cp-progress-bar" id="habitBar" style="background:linear-gradient(90deg,var(--accent),var(--success));"></div></div></div>
    <div><div style="display:flex;justify-content:space-between;font-size:0.875rem;margin-bottom:6px;"><span>📓 Journal Score <small style="color:var(--text3);">(max 30)</small></span><strong><asp:Literal runat="server" ID="litJournalScore"/>/30</strong></div><div class="cp-progress"><div class="cp-progress-bar" id="journalBar" style="background:linear-gradient(90deg,var(--accent2),#EC4899);"></div></div></div>
  </div>
  <script>
  function loadCharts(study,mood,scores){
    if(study.labels.length) new Chart(document.getElementById('studyChart'),{type:'bar',data:{labels:study.labels,datasets:[{label:'Hours',data:study.data,backgroundColor:'rgba(79,70,229,0.75)',borderRadius:6}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false}},scales:{y:{beginAtZero:true},x:{grid:{display:false}}}}});
    if(mood.labels.length) new Chart(document.getElementById('moodChart'),{type:'doughnut',data:{labels:mood.labels,datasets:[{data:mood.data,backgroundColor:['rgba(16,185,129,0.8)','rgba(79,70,229,0.8)','rgba(6,182,212,0.8)','rgba(239,68,68,0.8)'],borderWidth:0}]},options:{responsive:true,maintainAspectRatio:false,cutout:'60%',plugins:{legend:{position:'bottom'}}}});
    document.getElementById('studyBar').style.width=(scores.study/40*100)+'%';
    document.getElementById('habitBar').style.width=(scores.habit/30*100)+'%';
    document.getElementById('journalBar').style.width=(scores.journal/30*100)+'%';
  }
  </script>
</asp:Content>