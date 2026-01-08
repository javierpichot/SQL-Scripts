/*SCRIPT PARA CONTROL DE ESPACIOS*/

CREATE PROCEDURE [dbo].[DBA_ControlEspacioLibre_sp] 
@Limite AS INT		 -- Limite tolerable en Mb    
AS    
--set @Limite=6000        -- seteo de megas

SET NOCOUNT ON    
DECLARE @SERVER_NAME VARCHAR(30)

SET @SERVER_NAME = (SELECT @@SERVERNAME)
PRINT 'SERVIDOR:  ' +  @SERVER_NAME

-- Valida que este el mensaje de error
   
IF NOT EXISTS (SELECT 1 FROM master.dbo.sysmessages WHERE Error = 50013)    
BEGIN    
 EXEC sp_AddMessage @msgnum = 50013,    
    @severity = 18,    
    @msgtext = 'El disco %s del servidor %s, tiene poco espacio en disco. (%i Mb libres)' ,    
    @with_log = 'TRUE'    
END    
    
-- Declaracion de variables    
DECLARE @Drive AS CHAR(1),    
 @MBFree AS INT    
    
CREATE TABLE #Espacios    
(Drive CHAR(1),    
MBFree VARCHAR(20))    
    
INSERT INTO #Espacios    
EXEC master.dbo.xp_fixeddrives    
    
DECLARE curDiscos CURSOR LOCAL READ_ONLY FOR    
      SELECT  Drive,    
       CONVERT(INT, MBFree)    
      FROM #Espacios    
OPEN curDiscos    
FETCH NEXT FROM curDiscos INTO @Drive, @MBFree     
WHILE (@@FETCH_STATUS = 0)    
BEGIN    
 -- Si encuentra algun drive con menos del @Limite    
 IF @MBFree <= @Limite    
 BEGIN    
  RAISERROR (50013, 18,1, @Drive, @@SERVERNAME, @MBFree)    
 END    
 FETCH NEXT FROM curDiscos INTO @Drive, @MBFree     
END    
CLOSE curDiscos    
DEALLOCATE curDiscos

GO


/*Ver discos */
SELECT SUM(pending_disk_io_count) AS [Number of pending I/Os] FROM sys.dm_os_schedulers 

SELECT *  FROM sys.dm_io_pending_io_requests

SELECT DB_NAME(database_id) AS [Database],[file_id], io_stall_read_ms,[io_stall_write_ms],[io_stall] FROM sys.dm_io_virtual_file_stats(null,null) 

select * 
from sys.dm_db_session_space_usage spu
join sys.dm_exec_sessions s on s.session_id = spu.session_id
join sys.dm_exec_requests r on s.session_id = r.session_id
cross apply sys.dm_exec_sql_text(sql_handle) t 
order by internal_objects_alloc_page_count desc

tareas (backups)
select top 12 start_time,
 percent_complete ,estimated_completion_time 
 from sys.dm_exec_requests 
order by start_time desc

/*Investigacion de LOG*/
SELECT 
    [Transaction ID],
    Operation,
    Context,
    AllocUnitName
    
FROM 
    fn_dblog(NULL, NULL) 
WHERE 
    Operation = 'LOP_DELETE_ROWS' and AllocUnitName ='dbo.MaestroInsumos.PK_MaestroInsumos'
    
    
    
    SELECT
    [Transaction SID], [Begin Time], Description
FROM
    fn_dblog(NULL, NULL)
WHERE
    [Transaction ID] = '0000:000133d9'
AND
    [Operation] = 'LOP_BEGIN_XACT'
    
--Then identify the user from the SID:

SELECT
    *
FROM 
    sysusers
WHERE
    [sid] = 0x73C52FFDE117CE408DC332F6CCBA83CE

/* Consultas de mails */
 select send_request_date,sent_date,sent_status,recipients,subject from sysmail_allitems
  order by mailitem_id desc

/* HISTORIAL de BACKUPS */
SELECT B.name as Database_Name, ISNULL(STR(ABS(DATEDIFF(day, GetDate(),
MAX(Backup_finish_date)))), 'NEVER') as DaysSinceLastBackup,
ISNULL(Convert(char(10), MAX(backup_finish_date), 101), 'NEVER') as LastBackupDate
FROM master.dbo.sysdatabases B
LEFT OUTER JOIN msdb.dbo.backupset A
ON A.database_name = B.name AND A.type = 'D'
WHERE B.name NOT IN('tempdb', 'model')
GROUP BY B.Name ORDER BY B.name

/*ERROR LOG */
master.dbo.xp_readerrorlog  0, 2

/* memoria por base */
DECLARE @total_buffer INT;

SELECT @total_buffer = cntr_value
   FROM sys.dm_os_performance_counters 
   WHERE RTRIM([object_name]) LIKE '%Buffer Manager'
   AND counter_name = 'Total Pages';

;WITH src AS
(
   SELECT 
       database_id, db_buffer_pages = COUNT_BIG(*)
       FROM sys.dm_os_buffer_descriptors
       --WHERE database_id BETWEEN 5 AND 32766
       GROUP BY database_id
)
SELECT
   [db_name] = CASE [database_id] WHEN 32767 
       THEN 'Resource DB' 
       ELSE DB_NAME([database_id]) END,
   db_buffer_pages,
   db_buffer_MB = db_buffer_pages / 128,
   db_buffer_percent = CONVERT(DECIMAL(6,3), 
       db_buffer_pages * 100.0 / @total_buffer)
FROM src
ORDER BY db_buffer_MB DESC;


/* procesos por base */

select sysdatabases.name, COUNT(*) as procesos from sysprocesses
inner join sysdatabases on sysdatabases.dbid=sysprocesses.dbid
group by sysdatabases.name order by procesos desc

/* procesos por consumo de cpu*/
select cmd,cpu,spid,program_name,hostname from sysprocesses where cpu > 1000
order by cpu desc

select cpu_time/1000 asCPUSeg, * from sys.dm_exec_sessions where cpu_time > 100
order by cpu_time desc

DBCC INPUTBUFFER (58)


/* QUIEN BLOQUEA TODO????????????? */
select loginame, cpu, memusage, physical_io, * 
  from  master..sysprocesses a
 where  exists ( select b.*
     from master..sysprocesses b
    where b.blocked > 0 and
   b.blocked = a.spid ) and not
 exists ( select b.*
     from master..sysprocesses b
    where b.blocked > 0 and
   b.spid = a.spid ) 
order by spid

/* PODER VER DENTRO DE LOS FETCH CURSOR */
SELECT c.session_id, es.program_name, es.login_name, es.host_name, DB_NAME(es.database_id) AS DatabaseName, c.properties, c.creation_time, c.is_open, t.text
FROM sys.dm_exec_cursors (0) c
LEFT JOIN sys.dm_exec_sessions AS es ON c.session_id = es.session_id
CROSS APPLY sys.dm_exec_sql_text (c.sql_handle) t



/* Procesos pendientes */
select database_id, 
       file_id, 
       io_stall,
       io_pending_ms_ticks,
       scheduler_address 
from sys.dm_io_virtual_file_stats(NULL, NULL) iovfs,
     sys.dm_io_pending_io_requests as iopior
where iovfs.file_handle = iopior.io_handle

/* Requerimientos de paginacion */
/* no es muy util pero... */
select *
from sys.dm_os_wait_stats  
where wait_type like 'PAGEIOLATCH%'
order by wait_type asc

/* HOST por BASE*/
select distinct HOSTNAME, spid from sysprocesses where dbid in( 
select dbid from sysdatabases where name='sif')


/* Porcentaje de ejecucion de tareas*/
SELECT percent_complete, start_time, status, command, estimated_completion_time, cpu_time, total_elapsed_time
FROM sys.dm_exec_requests

/* Porcentaje de ejecucion de SHRINK*/
SELECT percent_complete, start_time, status, command, estimated_completion_time/1000/60 As 'Minutes to Completion', total_elapsed_time/1000/60 As 'Minutes Elapsed', wait_type, last_wait_type
FROM sys.dm_exec_requests
Where command = 'DbccFilesCompact'

/* TOP QUERYS por CPU */

SELECT TOP 50
	[Avg. MultiCore/CPU time(sec)] = qs.total_worker_time / 1000000 / qs.execution_count,
	[Total MultiCore/CPU time(sec)] = qs.total_worker_time / 1000000,
	[Avg. Elapsed Time(sec)] = qs.total_elapsed_time / 1000000 / qs.execution_count,
	[Total Elapsed Time(sec)] = qs.total_elapsed_time / 1000000,
	qs.execution_count,
	[Avg. I/O] = (total_logical_reads + total_logical_writes) / qs.execution_count,
	[Total I/O] = total_logical_reads + total_logical_writes,
	Query = SUBSTRING(qt.[text], (qs.statement_start_offset / 2) + 1,
		(
			(
				CASE qs.statement_end_offset
					WHEN -1 THEN DATALENGTH(qt.[text])
					ELSE qs.statement_end_offset
				END - qs.statement_start_offset
			) / 2
		) + 1
	),
	Batch = qt.[text],
	[DB] = DB_NAME(qt.[dbid]),
	qs.last_execution_time,
	qp.query_plan
FROM sys.dm_exec_query_stats AS qs
CROSS APPLY sys.dm_exec_sql_text(qs.[sql_handle]) AS qt
CROSS APPLY sys.dm_exec_query_plan(qs.plan_handle) AS qp
where qs.execution_count > 5	--more than 5 occurences
ORDER BY [Total MultiCore/CPU time(sec)] DESC


/* fallos en tareas de report server */
SELECT
    d.SubscriptionID
   ,e.name AS ReportName
   ,e.path AS ReportPath
   ,d.LastStatus
   ,d.LastRunTime
   ,u.UserName
FROM
    dbo.Subscriptions d 
JOIN 
    dbo.Users AS u ON d.ownerid = u.UserID
JOIN 
    dbo.Catalog e ON itemid = report_oid
WHERE
    d.LastStatus like 'Failure sending mail: %'



/*
BUSCAR OBJETOS DESDE UN RID
    RID: 14:1:145604:0  
 
    DB Name - 14    RID: 10:1:301828:21    PAG: 10:1:16714977                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
    File ID - 1
    Page ID : 145604
*/
 
declare @dbName sysname
declare @dbid int
declare @tableID int
declare @indexID int
declare @partionId int
declare @pageID int
declare @mode sysname
 
set  @dbid = db_id()
set  @dbName = db_name(@dbid)
set  @tableID = null
set  @indexID = null
set  @partionId = null
 
set  @pageID = 16714977
/* Mode - LIMITED - DETAILED */
set  @mode = 'LIMITED'
set  @indexID = null
 
select
      tblPage.database_id
    , db_name(tblPage.database_id) as databaseName
    , tblPage.object_id
    , object_name(tblPage.object_id, tblPage.database_id) as objectName
    , tblPage.index_id
    , tblPage.partition_id
    , tblPage.allocation_unit_type_desc
    , tblPage.allocated_page_file_id
    , tblPage.allocated_page_page_id
    , tblPage.allocation_unit_type_desc
    , tblPage.page_type_desc
from   sys.dm_db_database_page_allocations
        (@dbid, @tableID, @indexID, @partionId, @mode) tblPage
 
where (
     (tblPage.allocated_page_page_id = @pageID)
      )


/* LLEGAR AL NOMBRE DEL OBJETO QUE ESTA BLOQUEADO*/
select *
from   master.dbo.sysprocesses
where  spid > 50
and    (
      (blocked != 0)
    ) 


SELECT resource_type, resource_associated_entity_id,  
request_status, request_mode,request_session_id,  
resource_description   
FROM sys.dm_tran_locks  
WHERE resource_database_id = 10 and request_session_id=312

  
  SELECT object_name(object_id), *  
FROM sys.partitions  
WHERE hobt_id=72057594561822720



/* LISTAR EL SCHEDULE DE JOBS */
    select 
       S.name AS JobName,
       SS.name AS ScheduleName,                    
       CASE(SS.freq_type)
            WHEN 1  THEN 'Once'
            WHEN 4  THEN 'Daily'
            WHEN 8  THEN (case when (SS.freq_recurrence_factor > 1) then  'Every ' + convert(varchar(3),SS.freq_recurrence_factor) + ' Weeks'  else 'Weekly'  end)
            WHEN 16 THEN (case when (SS.freq_recurrence_factor > 1) then  'Every ' + convert(varchar(3),SS.freq_recurrence_factor) + ' Months' else 'Monthly' end)
            WHEN 32 THEN 'Every ' + convert(varchar(3),SS.freq_recurrence_factor) + ' Months' -- RELATIVE
            WHEN 64 THEN 'SQL Startup'
            WHEN 128 THEN 'SQL Idle'
            ELSE '??'
        END AS Frequency,  
       CASE
            WHEN (freq_type = 1)                       then 'One time only'
            WHEN (freq_type = 4 and freq_interval = 1) then 'Every Day'
            WHEN (freq_type = 4 and freq_interval > 1) then 'Every ' + convert(varchar(10),freq_interval) + ' Days'
            WHEN (freq_type = 8) then (select 'Weekly Schedule' = MIN(D1+ D2+D3+D4+D5+D6+D7 )
                                        from (select SS.schedule_id,
                                                        freq_interval, 
                                                        'D1' = CASE WHEN (freq_interval & 1  <> 0) then 'Sun ' ELSE '' END,
                                                        'D2' = CASE WHEN (freq_interval & 2  <> 0) then 'Mon '  ELSE '' END,
                                                        'D3' = CASE WHEN (freq_interval & 4  <> 0) then 'Tue '  ELSE '' END,
                                                        'D4' = CASE WHEN (freq_interval & 8  <> 0) then 'Wed '  ELSE '' END,
                                                    'D5' = CASE WHEN (freq_interval & 16 <> 0) then 'Thu '  ELSE '' END,
                                                        'D6' = CASE WHEN (freq_interval & 32 <> 0) then 'Fri '  ELSE '' END,
                                                        'D7' = CASE WHEN (freq_interval & 64 <> 0) then 'Sat '  ELSE '' END
                                                    from msdb..sysschedules ss
                                                where freq_type = 8
                                            ) as F
                                        where schedule_id = SJ.schedule_id
                                    )
            WHEN (freq_type = 16) then 'Day ' + convert(varchar(2),freq_interval) 
            WHEN (freq_type = 32) then (select  freq_rel + WDAY 
                                        from (select SS.schedule_id,
                                                        'freq_rel' = CASE(freq_relative_interval)
                                                                    WHEN 1 then 'First'
                                                                    WHEN 2 then 'Second'
                                                                    WHEN 4 then 'Third'
                                                                    WHEN 8 then 'Fourth'
                                                                    WHEN 16 then 'Last'
                                                                    ELSE '??'
                                                                    END,
                                                    'WDAY'     = CASE (freq_interval)
                                                                    WHEN 1 then ' Sun'
                                                                    WHEN 2 then ' Mon'
                                                                    WHEN 3 then ' Tue'
                                                                    WHEN 4 then ' Wed'
                                                                    WHEN 5 then ' Thu'
                                                                    WHEN 6 then ' Fri'
                                                                    WHEN 7 then ' Sat'
                                                                    WHEN 8 then ' Day'
                                                                    WHEN 9 then ' Weekday'
                                                                    WHEN 10 then ' Weekend'
                                                                    ELSE '??'
                                                                    END
                                                from msdb..sysschedules SS
                                                where SS.freq_type = 32
                                                ) as WS 
                                        where WS.schedule_id = SS.schedule_id
                                        ) 
        END AS Interval,
        CASE (freq_subday_type)
            WHEN 1 then   left(stuff((stuff((replicate('0', 6 - len(active_start_time)))+ convert(varchar(6),active_start_time),3,0,':')),6,0,':'),8)
            WHEN 2 then 'Every ' + convert(varchar(10),freq_subday_interval) + ' seconds'
            WHEN 4 then 'Every ' + convert(varchar(10),freq_subday_interval) + ' minutes'
            WHEN 8 then 'Every ' + convert(varchar(10),freq_subday_interval) + ' hours'
            ELSE '??'
        END AS [Time],
        CASE SJ.next_run_date
            WHEN 0 THEN cast('n/a' as char(10))
            ELSE convert(char(10), convert(datetime, convert(char(8),SJ.next_run_date)),120)  + ' ' + left(stuff((stuff((replicate('0', 6 - len(next_run_time)))+ convert(varchar(6),next_run_time),3,0,':')),6,0,':'),8)
        END AS NextRunTime
from msdb.dbo.sysjobs S
left join msdb.dbo.sysjobschedules SJ on S.job_id = SJ.job_id  
left join msdb.dbo.sysschedules SS on SS.schedule_id = SJ.schedule_id
order by Frequency



/* PLANES DE EJECUCION DE CONSULTAS Y BLOQUEOS */
SELECT s.session_id, s.HOST_NAME, s.program_name, s.client_interface_name, s.login_name, s.status AS session_status, s.memory_usage / 128.0 AS memory_meg,
    mg.used_memory_kb, mg.granted_memory_kb, mg.requested_memory_kb, mg.ideal_memory_kb,
    DB_NAME(er.database_id) AS database_name,
    er.status AS request_status, er.command, er.percent_complete,
    er.blocking_session_id, bs.HOST_NAME AS blocking_host, bs.program_name AS blocking_program, bs.login_name AS blocking_login,
    er.wait_type, er.wait_time / 1000.0 AS wait_sec, er.last_wait_type, er.wait_resource,
    er.transaction_id, er.open_transaction_count,
    er.cpu_time / 1000.0 AS cpu_sec, er.total_elapsed_time / 1000.0 AS total_elapsed_sec, er.start_time, er.reads, er.writes, er.logical_reads,
    CASE er.transaction_isolation_level WHEN 1 THEN 'ReadUncomitted' WHEN 2 THEN 'ReadCommitted' WHEN 3 THEN 'Repeatable' WHEN 4 THEN 'Serializable' WHEN 5 THEN 'Snapshot' ELSE 'Unspecified' END AS isol_level,
    OBJECT_NAME(st.objectid, st.dbid) AS OBJECT_NAME, qp.query_plan, er.sql_handle, er.plan_handle, st.[text]

  FROM sys.dm_exec_requests er
    INNER JOIN sys.dm_exec_sessions s ON er.session_id = s.session_id
    LEFT OUTER JOIN sys.dm_exec_query_memory_grants mg ON er.session_id = mg.session_id AND er.request_id = mg.request_id
    LEFT OUTER JOIN sys.dm_exec_sessions bs ON er.blocking_session_id = bs.session_id
    OUTER APPLY sys.dm_exec_sql_text(er.sql_handle) st
    OUTER APPLY sys.dm_exec_query_plan(er.plan_handle) qp
  WHERE s.is_user_process = 1
    AND s.session_id <> @@SPID