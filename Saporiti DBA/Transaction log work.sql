        SELECT name AS [File Name], 
        physical_name AS [Physical Name], 
        size/128.0 AS [Total Size in MB], 
        size/128.0 - CAST(FILEPROPERTY(name, 'SpaceUsed') AS int)/128.0 AS [Available Space In MB], 
        [growth], [file_id]
        FROM sys.database_files
        WHERE type_desc = 'LOG'


		DBCC OPENTRAN

		DBCC LOGINFO
		DBCC SQLPERF(logspace)
		BACKUP LOG goldmine TO DISK = 'C:\temp\DBUtil.trn'
		DBCC SHRINKFILE (2, TRUNCATEONLY)
