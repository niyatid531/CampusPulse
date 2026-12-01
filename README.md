# CampusPulse — Student Life Intelligence Platform

**CampusPulse** is a student-focused web application designed to bring academic tracking, personal wellness, habit management, and student support services together in one platform.

**Developed by:** Niyati Dhandhukia  
**Program:** B.Sc. Information Technology  
**Academic Year:** Second Year

## 🚀 Getting Started

### Prerequisites

- Visual Studio 2019 or 2022
- .NET Framework (version configured in the project)
- SQL Server LocalDB
- SQL Server Management Studio (SSMS) — recommended for database setup

### Step 1 — Set Up the Database

1. Open SQL Server Management Studio.
2. Connect to `(localdb)\MSSQLLocalDB`.
3. Open `CampusPulse/App_Data/CampusPulse_Setup.sql`.
4. Execute the script using **F5**.
5. Verify that the database and required tables have been created successfully.

### Step 2 — Open the Project

1. Open Visual Studio.
2. Select **File → Open → Project/Solution**.
3. Open `CampusPulse.sln`.
4. Wait for the solution to load and restore any required dependencies.

### Step 3 — Run the Application

1. Set the CampusPulse project as the startup project.
2. Press **F5** or click the green Run button.
3. The application should launch in your browser.

---

## ✨ Key Features

- **Student Dashboard:** Overview of student activities and progress.
- **Study Tracker:** Record and monitor study hours.
- **Digital Journal:** Maintain private journal entries and share reflections anonymously.
- **Mood Tracker:** Log moods and stress levels.
- **Habit Tracker:** Track daily habits and consistency.
- **Complaint Management:** Submit and manage student complaints, including anonymous submissions.
- **Anonymous Feed:** Share reflections with the student community.
- **Personal Analytics:** View individual progress and insights.
- **Admin Dashboard:** Administrative overview and system-level analytics.
- **Role-Based Access:** Separate Admin and Student access.

---

## 🏗️ Technology Stack

| Component | Technology |
|---|---|
| Frontend | ASP.NET Web Forms, HTML, CSS, JavaScript |
| Backend | C# |
| Framework | .NET Framework |
| Database | SQL Server LocalDB |
| Data Access | ADO.NET |
| Visualizations | Chart.js |
| Development Environment | Visual Studio 2019/2022 |

---

## 🏛️ Architecture

CampusPulse follows a layered architecture:

1. **Presentation Layer:** ASP.NET Web Forms pages responsible for the user interface.
2. **Business Logic Layer:** Application logic implemented through the code-behind and supporting classes.
3. **Data Access Layer:** DAL classes using ADO.NET to communicate with the database.
4. **Database Layer:** SQL Server LocalDB for persistent data storage.

### Technical Implementations

- Session-based authentication
- SHA-256 password hashing
- Parameterized SQL queries
- ASP.NET validation controls
- Role-based authorization
- Chart.js data visualizations
- GridView with paging and sorting
- ViewState management
- ASP.NET controls such as GridView, Repeater, and Calendar

---

## 📁 Project Structure

```text
CampusPulse/
├── Admin/
│   ├── AdminDashboard.aspx
│   ├── ManageComplaints.aspx
│   └── SystemAnalytics.aspx
├── DAL/
│   ├── DBConnection.cs
│   ├── UserDAL.cs
│   ├── StudyDAL.cs
│   ├── HabitDAL.cs
│   ├── JournalDAL.cs
│   ├── ComplaintDAL.cs
│   ├── AnalyticsDAL.cs
│   └── BasePage.cs
├── UI/
│   ├── Login.aspx
│   ├── Register.aspx
│   ├── Dashboard.aspx
│   ├── StudyTracker.aspx
│   ├── Journal.aspx
│   ├── Habits.aspx
│   ├── MoodTracker.aspx
│   ├── Complaints.aspx
│   ├── AnonymousFeed.aspx
│   ├── Analytics.aspx
│   ├── Profile.aspx
│   └── Logout.aspx
├── Content/
│   └── campuspulse.css
├── App_Data/
│   └── CampusPulse_Setup.sql
├── Web.config
├── CampusPulse.csproj
└── CampusPulse.sln
```

---

## 🗄️ Database Overview

The database is designed to support the following modules:

