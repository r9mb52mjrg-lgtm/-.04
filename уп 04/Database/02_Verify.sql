USE HelpDesk_Volobuev;
SELECT t.Id,u.Login,c.Name AS Category,t.Description,p.Name AS Priority,s.Name AS Status,t.CreatedAt FROM dbo.Tickets t JOIN dbo.Users u ON u.Id=t.UserId JOIN dbo.Categories c ON c.Id=t.CategoryId JOIN dbo.Priorities p ON p.Id=t.PriorityId JOIN dbo.Statuses s ON s.Id=t.StatusId ORDER BY t.Id;
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE='BASE TABLE' ORDER BY TABLE_NAME;
