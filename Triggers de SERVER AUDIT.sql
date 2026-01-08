--Primero creo una DB
CREATE DATABASE Logeo
GO

USE [Logueo]
GO

CREATE TABLE ChangeLog(
	[ChangeLogID] [int] IDENTITY(1,1) NOT NULL,
	[CreateDate] [datetime] NULL,
	[LoginName] [sysname] NULL,
	[ComputerName] [sysname] NULL,
	[ProgramName] [nvarchar](255) NULL,
	[DBName] [sysname] NOT NULL,
	[SQLEvent] [sysname] NOT NULL,
	[SchemaName] [sysname] NULL,
	[ObjectName] [sysname] NULL,
	[SQLCmd] [nvarchar](max) NULL,
	[XmlEvent] [xml] NOT NULL,
	[spid] int

 CONSTRAINT [PK_ChangeLog] PRIMARY KEY CLUSTERED 
(
	[ChangeLogID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO



/*ESTA A NIVEL SERVER*/
CREATE TRIGGER [Server_DDL_Audit] ON ALL SERVER
FOR DDL_SERVER_LEVEL_EVENTS
AS 
/*alter TRIGGER [Database_DDL_Audit] ON DATABASE
FOR DDL_DATABASE_LEVEL_EVENTS
AS*/
BEGIN
    DECLARE @EventDataXml   XML;
    DECLARE @SchemaName     SYSNAME;
    DECLARE @ObjectName     SYSNAME;
    DECLARE @EventType      SYSNAME;
 
    -- getting back event data
    SET @EventDataXml = EVENTDATA();
    
    SELECT 
        @EventType  = @EventDataXml.value('(/EVENT_INSTANCE/EventType)[1]', 'SYSNAME'),
        @SchemaName = @EventDataXml.value('(/EVENT_INSTANCE/SchemaName)[1]', 'SYSNAME'),
        @ObjectName = @EventDataXml.value('(/EVENT_INSTANCE/ObjectName)[1]', 'SYSNAME') 
    ;
    
    INSERT logueo.dbo.ChangeLog (
        [CreateDate],[LoginName], [ComputerName],[ProgramName],[DBName],[SQLEvent], [SchemaName], [ObjectName], [SQLCmd], [XmlEvent],[spid]
    )
    SELECT
        GETDATE(),
        SUSER_NAME(), 
        HOST_NAME(), 
        PROGRAM_NAME(),
        @EventDataXml.value('(/EVENT_INSTANCE/DatabaseName)[1]', 'SYSNAME'),
        @EventType, 
        @SchemaName, 
        @ObjectName, 
        @EventDataXml.value('(/EVENT_INSTANCE/TSQLCommand)[1]', 'NVARCHAR(MAX)'), 
        @EventDataXml,
		@@SPID
     ;
END; 


--Para borrarlo

USE [master]
GO
DROP TRIGGER [Server_DDL_Audit] ON ALL SERVER
GO

