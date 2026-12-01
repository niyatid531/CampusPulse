<%@ Page Title="Habits" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Habits.aspx.cs" Inherits="CampusPulse.UI.Habits" %>
<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
  <div class="cp-page-header">
    <h1 class="cp-page-title">✅ Habit Tracker</h1>
    <p class="cp-page-sub">Track your daily habits and build discipline over time</p>
  </div>
  <asp:Label runat="server" ID="lblMsg" Visible="false"/>
  <div class="cp-grid-2 mb-6">
    <div class="cp-card">
      <div class="cp-card-title">➕ Log Today's Habits</div>
      <asp:ValidationSummary runat="server" CssClass="validation-summary-errors"/>
      <div class="cp-form-group"><label class="cp-label">Date</label><asp:TextBox runat="server" ID="txtDate" CssClass="cp-input" TextMode="Date"/><asp:RequiredFieldValidator runat="server" ControlToValidate="txtDate" ErrorMessage="Date required" Display="Dynamic" CssClass="field-validation-error"/></div>
      <div class="cp-form-group"><label class="cp-label">📚 Study Hours</label><asp:TextBox runat="server" ID="txtStudyH" CssClass="cp-input" placeholder="0.0"/><asp:RequiredFieldValidator runat="server" ControlToValidate="txtStudyH" ErrorMessage="Required" Display="Dynamic" CssClass="field-validation-error"/><asp:RangeValidator runat="server" ControlToValidate="txtStudyH" Type="Double" MinimumValue="0" MaximumValue="24" ErrorMessage="Must be 0-24" Display="Dynamic" CssClass="field-validation-error"/></div>
      <div class="cp-form-group"><label class="cp-label">😴 Sleep Hours</label><asp:TextBox runat="server" ID="txtSleepH" CssClass="cp-input" placeholder="0.0"/><asp:RequiredFieldValidator runat="server" ControlToValidate="txtSleepH" ErrorMessage="Required" Display="Dynamic" CssClass="field-validation-error"/><asp:RangeValidator runat="server" ControlToValidate="txtSleepH" Type="Double" MinimumValue="0" MaximumValue="24" ErrorMessage="Must be 0-24" Display="Dynamic" CssClass="field-validation-error"/></div>
      <div class="cp-form-group"><label class="cp-label">🏃 Exercise Minutes</label><asp:TextBox runat="server" ID="txtExercise" CssClass="cp-input" placeholder="0"/><asp:RequiredFieldValidator runat="server" ControlToValidate="txtExercise" ErrorMessage="Required" Display="Dynamic" CssClass="field-validation-error"/><asp:RangeValidator runat="server" ControlToValidate="txtExercise" Type="Integer" MinimumValue="0" MaximumValue="480" ErrorMessage="0-480 mins" Display="Dynamic" CssClass="field-validation-error"/></div>
      <div class="cp-form-group"><label class="cp-label">📱 Screen Time Hours</label><asp:TextBox runat="server" ID="txtScreen" CssClass="cp-input" placeholder="0.0"/><asp:RequiredFieldValidator runat="server" ControlToValidate="txtScreen" ErrorMessage="Required" Display="Dynamic" CssClass="field-validation-error"/></div>
      <div class="cp-form-group"><label class="cp-label">Mood Effect</label><asp:DropDownList runat="server" ID="ddlMood" CssClass="cp-select"><asp:ListItem Value="Positive">😊 Positive</asp:ListItem><asp:ListItem Value="Neutral">😐 Neutral</asp:ListItem><asp:ListItem Value="Negative">😔 Negative</asp:ListItem></asp:DropDownList></div>
      <div class="cp-form-group"><label class="cp-label">Notes (Optional)</label><asp:TextBox runat="server" ID="txtNotes" CssClass="cp-textarea" TextMode="MultiLine" Rows="2" placeholder="Any notes for today..."/></div>
      <asp:Button runat="server" ID="btnSave" Text="✅ Log Habits" CssClass="cp-btn cp-btn-primary" OnClick="btnSave_Click"/>
    </div>
    <div>
      <div class="cp-stats" style="grid-template-columns:1fr 1fr;margin-bottom:0;">
        <div class="cp-stat indigo"><div class="cp-stat-label">Avg Study</div><div class="cp-stat-value"><asp:Literal runat="server" ID="litAvgStudy"/></div><div class="cp-stat-trend">hrs/day</div><div class="cp-stat-icon">📚</div></div>
        <div class="cp-stat cyan"><div class="cp-stat-label">Avg Sleep</div><div class="cp-stat-value"><asp:Literal runat="server" ID="litAvgSleep"/></div><div class="cp-stat-trend">hrs/day</div><div class="cp-stat-icon">😴</div></div>
        <div class="cp-stat violet"><div class="cp-stat-label">Days Tracked</div><div class="cp-stat-value"><asp:Literal runat="server" ID="litDays"/></div><div class="cp-stat-trend">total logs</div><div class="cp-stat-icon">📅</div></div>
        <div class="cp-stat emerald"><div class="cp-stat-label">Avg Exercise</div><div class="cp-stat-value"><asp:Literal runat="server" ID="litAvgEx"/></div><div class="cp-stat-trend">min/day</div><div class="cp-stat-icon">🏃</div></div>
      </div>
    </div>
  </div>
  <div class="cp-card">
    <div class="cp-card-title">📋 Habit Log</div>
    <div class="cp-table-wrap">
      <asp:GridView runat="server" ID="gvHabits" CssClass="cp-table" AutoGenerateColumns="false" GridLines="None">
        <Columns>
          <asp:BoundField DataField="HabitDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}"/>
          <asp:BoundField DataField="StudyHours" HeaderText="Study Hrs" DataFormatString="{0:0.0}"/>
          <asp:BoundField DataField="SleepHours" HeaderText="Sleep Hrs" DataFormatString="{0:0.0}"/>
          <asp:BoundField DataField="ExerciseMinutes" HeaderText="Exercise (min)"/>
          <asp:BoundField DataField="ScreenTimeHours" HeaderText="Screen Hrs" DataFormatString="{0:0.0}"/>
          <asp:BoundField DataField="MoodEffect" HeaderText="Mood"/>
          <asp:BoundField DataField="Notes" HeaderText="Notes"/>
        </Columns>
        <EmptyDataTemplate><div style="padding:2rem;text-align:center;color:var(--text3);">No habit entries yet. Start tracking! ✅</div></EmptyDataTemplate>
      </asp:GridView>
    </div>
  </div>
</asp:Content>