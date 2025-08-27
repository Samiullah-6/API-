-- Ensure login is enabled
ALTER LOGIN st ENABLE;
ALTER LOGIN st WITH PASSWORD = 'Change@123';

USE registerapi;
EXEC sp_addrolemember 'db_owner', 'st';

ALTER LOGIN st WITH PASSWORD = 'Change@123';

SELECT name, is_disabled 
FROM sys.sql_logins 
WHERE name = 'st';
USE registerapi;
EXEC sp_addrolemember 'db_owner', 'st';

SELECT dp.name AS DatabaseUser, dp.type_desc, dr.name AS DatabaseRole
FROM sys.database_principals dp
LEFT JOIN sys.database_role_members drm ON dp.principal_id = drm.member_principal_id
LEFT JOIN sys.database_principals dr ON drm.role_principal_id = dr.principal_id
WHERE dp.name = 'st';



SELECT name, is_disabled FROM sys.sql_logins WHERE name = 'st';

ALTER LOGIN st ENABLE;

ALTER LOGIN st WITH PASSWORD = 'Change@123' UNLOCK;

USE registerapi;
CREATE USER st FOR LOGIN st;
ALTER ROLE db_owner ADD MEMBER st;

-- Drop existing database user (not the login)
DROP USER st;

CREATE USER st FOR LOGIN st;
ALTER ROLE db_owner ADD MEMBER st;


ALTER AUTHORIZATION ON SCHEMA::st TO dbo;
DROP USER st;

