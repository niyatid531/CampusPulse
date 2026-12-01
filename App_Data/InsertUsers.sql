-- Run this in SSMS to add login users
-- CampusPulse | Niyati Dhandhukia | SY IT A | Roll: 31010924015
USE CampusPulseDB;

-- First check what RoleIDs exist
SELECT * FROM Roles;

-- Insert Admin user (RoleID=1, password = Admin@123)
-- SHA256 of "Admin@123" = 0a41ef43aba...
-- For simplicity use password "123" SHA256 below:
-- SHA256("123") = a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3

IF NOT EXISTS (SELECT 1 FROM Users WHERE Email='admin@campuspulse.com')
INSERT INTO Users(FullName, Email, PasswordHash, RoleID, IsActive, CreatedAt)
VALUES('System Administrator', 'admin@campuspulse.com',
       'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3',
       1, 1, GETDATE());

-- Insert Student user (password = "student123")
-- SHA256("student123") = 8bb0cf6eb9b17d0f7d22b456f121257dc1254e1f01665370476383ea776df414
IF NOT EXISTS (SELECT 1 FROM Users WHERE Email='niyati@campuspulse.com')
INSERT INTO Users(FullName, Email, PasswordHash, RoleID, IsActive, CreatedAt)
VALUES('Niyati Dhandhukia', 'niyati@campuspulse.com',
       '8bb0cf6eb9b17d0f7d22b456f121257dc1254e1f01665370476383ea776df414',
       2, 1, GETDATE());

-- Verify
SELECT UserID, FullName, Email, RoleID, IsActive FROM Users;
GO
