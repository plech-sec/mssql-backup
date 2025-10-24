DECLARE
@database_name AS VARCHAR(32),
@backupfile_path AS VARCHAR(64),
@backupfile AS VARCHAR(256),
@fileDate AS NVARCHAR(32)

SELECT @fileDate = CONVERT(NVARCHAR(20),GETDATE(),112)
SELECT @fileDate = CONVERT(NVARCHAR(20),GETDATE(),112) + '_' + REPLACE(CONVERT(NVARCHAR(20),GETDATE(),108),':','')

SET @database_name = N''
SET @backupfile_path = N'D:\backup\'
SET @backupfile = @backupfile_path + REPLACE(@@SERVERNAME, '\', '_') + '_' + @database_name + '_' + N'BACKUP_FULL' + '_' + @fileDate + '.bak';

BACKUP DATABASE @database_name TO  DISK = @backupfile WITH NOFORMAT, INIT,  NAME = N'DB - Full Database Backup', SKIP, NOREWIND, NOUNLOAD,  STATS = 10, CHECKSUM

DECLARE @backupSetId AS INT
SELECT @backupSetId = position FROM msdb..backupset WHERE database_name=@database_name AND backup_set_id=(SELECT max(backup_set_id) FROM msdb..backupset WHERE database_name=@database_name )
IF @backupSetId is null BEGIN RAISERROR (N'Verify failed.', 16, 1) END

RESTORE VERIFYONLY FROM  DISK = @backupfile WITH FILE = @backupSetId,  NOUNLOAD,  NOREWIND
GO 
