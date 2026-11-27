IF DB_ID(N'HelpDesk_Volobuev') IS NULL CREATE DATABASE HelpDesk_Volobuev;
GO
USE HelpDesk_Volobuev;
GO
IF OBJECT_ID('dbo.Roles','U') IS NULL CREATE TABLE dbo.Roles(Id int IDENTITY PRIMARY KEY,Name nvarchar(50) NOT NULL UNIQUE);
IF OBJECT_ID('dbo.Categories','U') IS NULL CREATE TABLE dbo.Categories(Id int IDENTITY PRIMARY KEY,Name nvarchar(100) NOT NULL UNIQUE);
IF OBJECT_ID('dbo.Priorities','U') IS NULL CREATE TABLE dbo.Priorities(Id int IDENTITY PRIMARY KEY,Name nvarchar(50) NOT NULL UNIQUE,SortOrder int NOT NULL UNIQUE);
IF OBJECT_ID('dbo.Statuses','U') IS NULL CREATE TABLE dbo.Statuses(Id int IDENTITY PRIMARY KEY,Name nvarchar(50) NOT NULL UNIQUE,SortOrder int NOT NULL UNIQUE);
IF OBJECT_ID('dbo.Users','U') IS NULL CREATE TABLE dbo.Users(Id int IDENTITY PRIMARY KEY,Login nvarchar(80) NOT NULL UNIQUE,PasswordHash nvarchar(300) NOT NULL,FullName nvarchar(160) NOT NULL,RoleId int NOT NULL,IsActive bit NOT NULL CONSTRAINT DF_Users_IsActive DEFAULT(1),CONSTRAINT FK_Users_Roles FOREIGN KEY(RoleId) REFERENCES dbo.Roles(Id));
IF OBJECT_ID('dbo.Tickets','U') IS NULL CREATE TABLE dbo.Tickets(Id int IDENTITY PRIMARY KEY,UserId int NOT NULL,CategoryId int NOT NULL,Description nvarchar(2000) NOT NULL,PriorityId int NOT NULL,StatusId int NOT NULL,CreatedAt datetime2(0) NOT NULL CONSTRAINT DF_Tickets_CreatedAt DEFAULT(SYSDATETIME()),CONSTRAINT FK_Tickets_Users FOREIGN KEY(UserId) REFERENCES dbo.Users(Id),CONSTRAINT FK_Tickets_Categories FOREIGN KEY(CategoryId) REFERENCES dbo.Categories(Id),CONSTRAINT FK_Tickets_Priorities FOREIGN KEY(PriorityId) REFERENCES dbo.Priorities(Id),CONSTRAINT FK_Tickets_Statuses FOREIGN KEY(StatusId) REFERENCES dbo.Statuses(Id));
GO
IF NOT EXISTS(SELECT 1 FROM dbo.Roles) INSERT dbo.Roles(Name) VALUES(N'Администратор'),(N'Специалист'),(N'Пользователь');
IF NOT EXISTS(SELECT 1 FROM dbo.Categories) INSERT dbo.Categories(Name) VALUES(N'Сеть'),(N'Рабочее место'),(N'Программное обеспечение'),(N'Учетная запись');
IF NOT EXISTS(SELECT 1 FROM dbo.Priorities) INSERT dbo.Priorities(Name,SortOrder) VALUES(N'Низкий',1),(N'Средний',2),(N'Высокий',3);
IF NOT EXISTS(SELECT 1 FROM dbo.Statuses) INSERT dbo.Statuses(Name,SortOrder) VALUES(N'Новая',1),(N'В работе',2),(N'Выполнена',3),(N'Отклонена',4);
IF NOT EXISTS(SELECT 1 FROM dbo.Users) INSERT dbo.Users(Login,PasswordHash,FullName,RoleId,IsActive) VALUES
(N'admin',N'100000$EREREREREREREREREREREQ==$GfB6ZznW0f5kPJp0DLKRLwW4p93kFmY0I6FPTlAmvWs=',N'Администратор HelpDesk',(SELECT Id FROM dbo.Roles WHERE Name=N'Администратор'),1),
(N'support1',N'100000$IiIiIiIiIiIiIiIiIiIiIg==$cwZ1Uf6IxwuZxC3Iel4ST2EvrTog1ytmqBMkcwyexHU=',N'Специалист поддержки',(SELECT Id FROM dbo.Roles WHERE Name=N'Специалист'),1),
(N'user1',N'100000$MzMzMzMzMzMzMzMzMzMzMw==$eNJzWbHXgrp6f2G+Kg/X+WLVUagY+wWooxAM5U1L7YI=',N'Тестовый пользователь',(SELECT Id FROM dbo.Roles WHERE Name=N'Пользователь'),1);
IF NOT EXISTS(SELECT 1 FROM dbo.Tickets) INSERT dbo.Tickets(UserId,CategoryId,Description,PriorityId,StatusId) VALUES
((SELECT Id FROM dbo.Users WHERE Login=N'user1'),(SELECT Id FROM dbo.Categories WHERE Name=N'Сеть'),N'Нет доступа в Интернет',(SELECT Id FROM dbo.Priorities WHERE Name=N'Высокий'),(SELECT Id FROM dbo.Statuses WHERE Name=N'Новая')),
((SELECT Id FROM dbo.Users WHERE Login=N'user1'),(SELECT Id FROM dbo.Categories WHERE Name=N'Программное обеспечение'),N'Не запускается Microsoft Word',(SELECT Id FROM dbo.Priorities WHERE Name=N'Средний'),(SELECT Id FROM dbo.Statuses WHERE Name=N'В работе')),
((SELECT Id FROM dbo.Users WHERE Login=N'support1'),(SELECT Id FROM dbo.Categories WHERE Name=N'Рабочее место'),N'Не печатает принтер',(SELECT Id FROM dbo.Priorities WHERE Name=N'Низкий'),(SELECT Id FROM dbo.Statuses WHERE Name=N'Выполнена'));
GO
