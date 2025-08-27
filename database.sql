create database registerapi
go


use registerapi
go

CREATE TABLE Admin (
    UserID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(255) NOT NULL,
    Email NVARCHAR(255) UNIQUE NOT NULL,
	pasword varchar Not Null,
    Phone NVARCHAR(20), 
);

INSERT INTO Admin ([Name] , Email, pasword,phone)
VALUES ('Saif','Saif123@gmail.com' ,'12345','03025698' );


	Alter table Admin
	Alter column pasword varchar(50)Not Null;

	select *from Admin;

	USE registerapi;
SELECT name, type_desc FROM sys.database_principals WHERE name = 'st';

SELECT s.name AS SchemaName
FROM sys.schemas s
WHERE s.principal_id = USER_ID('st');

ALTER AUTHORIZATION ON SCHEMA::st TO dbo;

DROP USER st;

SELECT * FROM sys.objects WHERE principal_id = USER_ID('st');

CREATE USER st FOR LOGIN st;
ALTER ROLE db_owner ADD MEMBER st;

ALTER AUTHORIZATION ON DATABASE::registerapi TO sa;

USE registerapi;
GO
SELECT name, type_desc FROM sys.database_principals WHERE name = 'st';

USE master;
GO
SELECT name, type_desc, is_disabled FROM sys.server_principals WHERE name = 'st';

ALTER LOGIN st WITH PASSWORD = 'Change@123';


ALTER LOGIN st WITH DEFAULT_DATABASE = master;


USE registerapi;
EXEC sp_change_users_login 'Auto_Fix', 'st';

EXEC xp_readerrorlog 0, 1, N'Login failed for user';

EXEC xp_readerrorlog 0, 1, N'Login failed for user', NULL, NULL, NULL, N'desc';

ALTER AUTHORIZATION ON DATABASE::registerapi TO [st];


