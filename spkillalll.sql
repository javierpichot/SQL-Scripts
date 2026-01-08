alter procedure sp_KillAll @DatabaseName varchar(50) AS

declare @CurrentSPID integer
declare @statement varchar(100)
DECLARE t_cursor CURSOR for 
	select spid from sysprocesses inner join sysdatabases on sysprocesses.dbid=sysdatabases.dbid where sysdatabases.name= @DatabaseName

	set NOCOUNT on
	open t_cursor
		FETCH NEXT FROM t_cursor INTO @CurrentSPID
	while (@@fetch_status <> -1)
	begin
		if (@@fetch_status <> -2)
		begin
			--EXEC ('KILL ' + @CurrentSPID)
			select @statement = 'Kill ' + convert(varchar(10),@CurrentSPID)
			exec( @statement )
			SELECT 'Killed process: ' + convert(varchar(10),@CurrentSPID)
		end       

		FETCH NEXT FROM t_cursor into @CurrentSPID
	end

DEALLOCATE t_cursor


