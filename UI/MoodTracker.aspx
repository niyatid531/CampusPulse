<%@ Page Title="Mood Tracker" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MoodTracker.aspx.cs" Inherits="CampusPulse.UI.MoodTracker" %>
<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="cp-page-header">
    <h1 class="cp-page-title">😊 Mood Tracker</h1>
    <p class="cp-page-sub">Track your emotional wellbeing and spot patterns</p>
  </div>
  <asp:Label runat="server" ID="lblMsg" Visible="false"/>
  <div class="cp-grid-2 mb-6">
    <div class="cp-card">
      <div class="cp-card-title">➕ Log Your Mood</div>
      <asp:ValidationSummary runat="server" CssClass="validation-summary-errors"/>
      <div class="cp-form-group">
        <label class="cp-label">How are you feeling right now?</label>
        <div class="mood-selector" style="margin-bottom:1rem;">
          <button type="button" class="mood-btn" onclick="selectMood(this,'Happy')">😊 Happy</button>
          <button type="button" class="mood-btn" onclick="selectMood(this,'Neutral')">😐 Neutral</button>
          <button type="button" class="mood-btn" onclick="selectMood(this,'Sad')">😢 Sad</button>
          <button type="button" class="mood-btn" onclick="selectMood(this,'Stressed')">😰 Stressed</button>
        </div>
        <asp:DropDownList runat="server" ID="ddlMood" CssClass="cp-select" style="display:none;">
          <asp:ListItem Value="Happy">Happy</asp:ListItem>
          <asp:ListItem Value="Neutral" Selected="True">Neutral</asp:ListItem>
          <asp:ListItem Value="Sad">Sad</asp:ListItem>
          <asp:ListItem Value="Stressed">Stressed</asp:ListItem>
        </asp:DropDownList>
      </div>
      <div class="cp-form-group"><label class="cp-label">Stress Level (1-10)</label><asp:TextBox runat="server" ID="txtStress" CssClass="cp-input" placeholder="1=calm, 10=very stressed"/><asp:RequiredFieldValidator runat="server" ControlToValidate="txtStress" ErrorMessage="Stress level required" Display="Dynamic" CssClass="field-validation-error"/><asp:RangeValidator runat="server" ControlToValidate="txtStress" Type="Integer" MinimumValue="1" MaximumValue="10" ErrorMessage="Must be 1-10" Display="Dynamic" CssClass="field-validation-error"/></div>
      <div class="cp-form-group"><label class="cp-label">Trigger / Reason (Optional)</label><asp:TextBox runat="server" ID="txtTrigger" CssClass="cp-input" placeholder="e.g. Exam pressure, friendship issue..."/></div>
      <asp:Button runat="server" ID="btnSave" Text="😊 Save Mood" CssClass="cp-btn cp-btn-primary" OnClick="btnSave_Click"/>
    </div>
    <div class="cp-card"><div class="cp-card-title">📈 Mood Trend</div><div class="cp-chart-wrap"><canvas id="moodTrendChart"></canvas></div></div>
  </div>
  <div class="cp-card">
    <div class="cp-card-title">📋 Mood History</div>
    <div class="cp-table-wrap">
      <asp:GridView runat="server" ID="gvMood" CssClass="cp-table" AutoGenerateColumns="false" GridLines="None">
        <Columns>
          <asp:BoundField DataField="Date" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}"/>
          <asp:BoundField DataField="Mood" HeaderText="Mood"/>
          <asp:BoundField DataField="StressLevel" HeaderText="Stress Level"/>
          <asp:BoundField DataField="Mood" HeaderText="Trigger"/>
        </Columns>
        <EmptyDataTemplate><div style="padding:2rem;text-align:center;color:var(--text3);">No mood entries yet. Log your first! 😊</div></EmptyDataTemplate>
      </asp:GridView>
    </div>
  </div>
  <script>
  function selectMood(btn,mood){document.querySelectorAll('.mood-btn').forEach(b=>b.classList.remove('selected'));btn.classList.add('selected');document.getElementById('<%= ddlMood.ClientID %>').value=mood;}
  function loadMoodChart(d){const c=document.getElementById('moodTrendChart');if(!d.labels.length){c.parentElement.innerHTML='<p style="text-align:center;color:var(--text3);padding:2rem;">No mood data yet</p>';return;}new Chart(c,{type:'line',data:{labels:d.labels,datasets:[{label:'Mood',data:d.data,borderColor:'#06B6D4',backgroundColor:'rgba(6,182,212,0.1)',fill:true,tension:0.4,pointRadius:5}]},options:{responsive:true,maintainAspectRatio:false,plugins:{legend:{display:false}},scales:{y:{min:1,max:4,ticks:{callback:v=>['','Stressed','Sad','Neutral','Happy'][v]}},x:{grid:{display:false}}}}});}
  </script>
</asp:Content>