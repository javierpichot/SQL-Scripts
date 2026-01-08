/*Count : 1 */

declare @tablename char(255)

DECLARE t_cursor CURSOR for 
	select 'DBCC DBREINDEX(' + name + ')'
		from
			sysobjects 
			where type = 'U' 

	set NOCOUNT on
	open t_cursor
		FETCH NEXT FROM t_cursor INTO @tablename
	SELECT 'DB Index Rebuilder     by PiPi'
	while (@@fetch_status <> -1)
	begin
		if (@@fetch_status <> -2)
		begin
			exec (@tablename)
			SELECT 'INDEX Rebuid with command: ' + @tablename
		end       

		FETCH NEXT FROM t_cursor into @tablename
	end

DEALLOCATE t_cursor


