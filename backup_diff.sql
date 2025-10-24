DECLARE
@database_name AS VARCHAR(32),
@backupfile_path AS VARCHAR(64),
@backupfile AS VARCHAR(256),
@fileDate AS NVARCHAR(32)

SELECT @fileDate = CONVERT(NVARCHAR(20),GETDATE(),112)
SELECT @fileDate = CONVERT(NVARCHAR(20),GETDATE(),112) + '_' + REPLACE(CONVERT(NVARCHAR(20),GETDATE(),108),':','')

SET @database_name = N''
SET @backupfile_path = N'D:\backup\'
SET @backupfile = @backupfile_path + REPLACE(@@SERVERNAME, '\', '_') + '_' + @database_name + '_' + N'BACKUP_DIFF' + '_' + @fileDate + '.bak';

BACKUP DATABASE @database_name
TO DISK = @backupfile
WITH DIFFERENTIAL;  
GO  
