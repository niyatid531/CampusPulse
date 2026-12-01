-- ============================================================
-- CampusPulse Database Setup Script
-- Niyati Dhandhukia | SY IT A | Roll: 31010924015
-- Run this in SQL Server Management Studio
-- against (localdb)\MSSQLLocalDB
-- ============================================================

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'CampusPulseDB')
    DROP DATABASE CampusPulseDB;
GO

CREATE DATABASE CampusPulseDB;
GO

USE CampusPulseDB;
GO

-- ============================================================
-- USERS TABLE
-- ============================================================
CREATE TABLE Users (
    UserID       INT IDENTITY(1,1) PRIMARY KEY,
    Username     NVARCHAR(50)  NOT NULL UNIQUE,
    Email        NVARCHAR(100) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(256) NOT NULL,
    FullName     NVARCHAR(100) NOT NULL,
    Role         NVARCHAR(20)  NOT NULL DEFAULT 'Student',
    CreatedAt    DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

-- ============================================================
-- STUDY TRACKER
-- ============================================================
CREATE TABLE StudyTracker (
    ID      INT IDENTITY(1,1) PRIMARY KEY,
    UserID  INT           NOT NULL REFERENCES Users(UserID),
    Subject NVARCHAR(100) NOT NULL,
    Hours   DECIMAL(5,2)  NOT NULL,
    Date    DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

-- ============================================================
-- JOURNAL ENTRIES
-- ============================================================
CREATE TABLE JournalEntries (
    EntryID          INT IDENTITY(1,1) PRIMARY KEY,
    UserID           INT           NOT NULL REFERENCES Users(UserID),
    EntryDate        DATETIME      NOT NULL DEFAULT GETDATE(),
    Mood             NVARCHAR(20)  NOT NULL DEFAULT 'Neutral',
    EntryText        NVARCHAR(MAX) NOT NULL,
    IsPrivate        BIT           NOT NULL DEFAULT 1,
    ShareAnonymously BIT           NOT NULL DEFAULT 0
);
GO

-- ============================================================
-- HABITS
-- ============================================================
CREATE TABLE Habits (
    HabitID         INT IDENTITY(1,1) PRIMARY KEY,
    UserID          INT          NOT NULL REFERENCES Users(UserID),
    HabitDate       DATETIME     NOT NULL DEFAULT GETDATE(),
    StudyHours      DECIMAL(4,2) NOT NULL DEFAULT 0,
    SleepHours      DECIMAL(4,2) NOT NULL DEFAULT 0,
    ExerciseMinutes INT          NOT NULL DEFAULT 0,
    ScreenTimeHours DECIMAL(4,2) NOT NULL DEFAULT 0,
    MoodEffect      NVARCHAR(20) NOT NULL DEFAULT 'Neutral',
    Notes           NVARCHAR(500) NULL,
    CreatedAt       DATETIME     NOT NULL DEFAULT GETDATE()
);
GO

-- ============================================================
-- MOOD TRACKER
-- ============================================================
CREATE TABLE MoodTracker (
    MoodID      INT IDENTITY(1,1) PRIMARY KEY,
    UserID      INT          NOT NULL REFERENCES Users(UserID),
    LogDate     DATETIME     NOT NULL DEFAULT GETDATE(),
    Mood        NVARCHAR(20) NOT NULL DEFAULT 'Neutral',
    StressLevel INT          NOT NULL DEFAULT 5,
    TriggerReason NVARCHAR(200) NULL
);
GO

-- ============================================================
-- COMPLAINTS
-- ============================================================
CREATE TABLE Complaints (
    ComplaintID  INT IDENTITY(1,1) PRIMARY KEY,
    UserID       INT           NOT NULL REFERENCES Users(UserID),
    Category     NVARCHAR(50)  NOT NULL,
    Description  NVARCHAR(MAX) NOT NULL,
    Severity     NVARCHAR(20)  NOT NULL DEFAULT 'Medium',
    IsAnonymous  BIT           NOT NULL DEFAULT 0,
    Status       NVARCHAR(30)  NOT NULL DEFAULT 'Open',
    SubmittedAt  DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

-- ============================================================
-- ANONYMOUS FEED (optional separate table)
-- ============================================================
CREATE TABLE AnonymousFeed (
    FeedID    INT IDENTITY(1,1) PRIMARY KEY,
    EntryText NVARCHAR(MAX) NOT NULL,
    Mood      NVARCHAR(20)  NOT NULL DEFAULT 'Neutral',
    PostedAt  DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

-- ============================================================
-- STUDENT PROFILE (extended info)
-- ============================================================
CREATE TABLE StudentProfile (
    ProfileID INT IDENTITY(1,1) PRIMARY KEY,
    UserID    INT           NOT NULL REFERENCES Users(UserID) UNIQUE,
    Branch    NVARCHAR(50)  NULL,
    Year      NVARCHAR(10)  NULL,
    RollNo    NVARCHAR(20)  NULL,
    Bio       NVARCHAR(300) NULL
);
GO

-- ============================================================
-- SHARED REFLECTIONS
-- ============================================================
CREATE TABLE SharedReflections (
    ReflectionID INT IDENTITY(1,1) PRIMARY KEY,
    UserID       INT           NOT NULL REFERENCES Users(UserID),
    Content      NVARCHAR(MAX) NOT NULL,
    PostedAt     DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

-- ============================================================
-- SKILLS
-- ============================================================
CREATE TABLE Skills (
    SkillID     INT IDENTITY(1,1) PRIMARY KEY,
    UserID      INT           NOT NULL REFERENCES Users(UserID),
    SkillName   NVARCHAR(100) NOT NULL,
    Proficiency NVARCHAR(30)  NOT NULL DEFAULT 'Beginner',
    AddedAt     DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

-- ============================================================
-- SKILL EXCHANGE
-- ============================================================
CREATE TABLE SkillExchange (
    ExchangeID  INT IDENTITY(1,1) PRIMARY KEY,
    RequesterID INT           NOT NULL REFERENCES Users(UserID),
    SkillWanted NVARCHAR(100) NOT NULL,
    SkillOffered NVARCHAR(100) NOT NULL,
    Status      NVARCHAR(20)  NOT NULL DEFAULT 'Open',
    PostedAt    DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

-- ============================================================
-- HABIT TRACKER (separate table from Habits for named habits)
-- ============================================================
CREATE TABLE HabitTracker (
    TrackerID   INT IDENTITY(1,1) PRIMARY KEY,
    UserID      INT           NOT NULL REFERENCES Users(UserID),
    HabitName   NVARCHAR(100) NOT NULL,
    TrackedDate DATETIME      NOT NULL DEFAULT GETDATE(),
    IsCompleted BIT           NOT NULL DEFAULT 0
);
GO

-- ============================================================
-- ROLES TABLE
-- ============================================================
CREATE TABLE Roles (
    Role   INT IDENTITY(1,1) PRIMARY KEY,
    RoleName NVARCHAR(50) NOT NULL UNIQUE
);
INSERT INTO Roles(RoleName) VALUES ('Student'), ('Admin');
GO

-- ============================================================
-- SEED DATA — Admin User
-- Password: Admin@123 (SHA256 hashed)
-- ============================================================
INSERT INTO Users(Username, Email, PasswordHash, FullName, Role, CreatedAt)
VALUES(
    'admin',
    'admin@campuspulse.edu',
    'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3', -- 123 hashed (change in prod!)
    'System Administrator',
    'Admin',
    GETDATE()
);
GO

-- ============================================================
-- SEED DATA — Sample Student
-- Password: student123 (SHA256 hashed)
-- ============================================================
INSERT INTO Users(Username, Email, PasswordHash, FullName, Role, CreatedAt)
VALUES(
    'niyati',
    'niyati@campuspulse.edu',
    '3c59dc048e8850243be8079a5c74d079d6b2066e96c2a9a6c4f9f4e4c3e3bab0', -- student123 hashed
    'Niyati Dhandhukia',
    'Student',
    GETDATE()
);
GO

-- Sample study data
INSERT INTO StudyTracker(UserID, Subject, Hours, Date) VALUES
(2, 'Data Structures', 3.5, DATEADD(day,-6,GETDATE())),
(2, 'DBMS', 2.0,          DATEADD(day,-5,GETDATE())),
(2, 'Web Technology', 4.0, DATEADD(day,-4,GETDATE())),
(2, 'Data Structures', 2.5, DATEADD(day,-3,GETDATE())),
(2, 'Operating Systems', 1.5, DATEADD(day,-2,GETDATE())),
(2, 'DBMS', 3.0,          DATEADD(day,-1,GETDATE()));
GO

-- Sample journal data
INSERT INTO JournalEntries(UserID, Mood, EntryText, IsPrivate, ShareAnonymously) VALUES
(2,'Happy','Had a productive day studying data science. Completed 3 chapters!',0,1),
(2,'Sad','Felt overwhelmed with assignments. Too much pressure.',0,1),
(2,'Stressed','Too much workload today. Exam pressure is getting to me.',0,0),
(2,'Neutral','Average day, nothing special. Attended all lectures.',1,0),
(2,'Happy','Completed tasks on time. Feeling great!',0,1);
GO

-- Sample habits data
INSERT INTO Habits(UserID, HabitDate, StudyHours, SleepHours, ExerciseMinutes, ScreenTimeHours, MoodEffect, Notes) VALUES
(2, DATEADD(day,-6,GETDATE()), 3.5, 7.0, 30, 2.0, 'Positive', 'Good productive day'),
(2, DATEADD(day,-5,GETDATE()), 2.0, 6.5, 0,  3.5, 'Neutral',  'Tired, skipped exercise'),
(2, DATEADD(day,-4,GETDATE()), 4.0, 8.0, 45, 1.5, 'Positive', 'Best day this week!'),
(2, DATEADD(day,-3,GETDATE()), 1.5, 5.5, 0,  5.0, 'Negative', 'Late night scrolling'),
(2, DATEADD(day,-2,GETDATE()), 2.5, 7.5, 20, 2.5, 'Positive', 'Back on track'),
(2, DATEADD(day,-1,GETDATE()), 3.0, 7.0, 30, 2.0, 'Neutral',  'Steady day');
GO

-- Sample mood tracker
INSERT INTO MoodTracker(UserID, LogDate, Mood, StressLevel, TriggerReason) VALUES
(2, DATEADD(day,-5,GETDATE()), 'Happy',   3,  'Good exam result'),
(2, DATEADD(day,-4,GETDATE()), 'Stressed',8,  'Assignment deadline'),
(2, DATEADD(day,-3,GETDATE()), 'Sad',     6,  'Peer pressure'),
(2, DATEADD(day,-2,GETDATE()), 'Neutral', 4,  NULL),
(2, DATEADD(day,-1,GETDATE()), 'Happy',   2,  'Completed project');
GO

-- Sample complaints
INSERT INTO Complaints(UserID, Category, Description, Severity, IsAnonymous, Status) VALUES
(2,'Academic','Exam schedule was changed without proper notice affecting preparation.',   'Medium','1','Open'),
(2,'Hostel',  'Water supply issues in hostel block C for the past week.',                 'High',  '0','In Progress'),
(2,'Peer Pressure','Feeling pressured by peers to skip lectures and attend outings.',      'Low',   '1','Open');
GO

PRINT 'CampusPulse database created successfully!';
PRINT 'Admin login: username=admin, password=123';
PRINT 'Student login: username=niyati, password=student123';
PRINT '';
PRINT 'NOTE: Update passwords after first login!';
GO