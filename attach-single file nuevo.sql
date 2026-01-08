
sp_detach_db @dbname = N'SKI-DATA'

CREATE DATABASE [SKI-DATA] ON 
( FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL15.SQL2019\MSSQL\DATA\SKI-DATA.mdf'),
( FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL15.SQL2019\MSSQL\DATA\SK2.ndf')
 FOR ATTACH_REBUILD_LOG 


 