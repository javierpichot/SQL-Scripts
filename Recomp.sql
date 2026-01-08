/*Count : 2 */
select * from sysobjects
/*Begin_Recompile */
declare @cStatement varchar(255)

declare T_cursor CURSOR for select 'sp_recompile ' +  convert(varchar(64),name) from sysobjects where type = 'P' and uid = 1

set nocount on
OPEN T_cursor
FETCH NEXT FROM T_cursor INTO @cStatement 
WHILE (@@FETCH_STATUS <> -1)
begin
	EXEC (@cStatement)
	FETCH NEXT FROM T_cursor INTO @cStatement 
end
DEALLOCATE T_cursor

/*End_Recompile */

/*
/*Begin_UpdateStats */
declare @cStats varchar(255)

declare T_cursor CURSOR for select 'update statistics ' +  convert(varchar(64),name) from sysobjects where type = 'U'	  and uid = 1

set nocount on
OPEN T_cursor
FETCH NEXT FROM T_cursor INTO @cStats 
WHILE (@@FETCH_STATUS <> -1)
begin
	EXEC (@cStats)
	FETCH NEXT FROM T_cursor INTO @cStats 
end
DEALLOCATE T_cursor

/*End_UpdateStats */


/*Begin_ViewRebuild */
declare @cStatementv varchar(255)

declare T_cursor CURSOR for select 'sp_refreshview ' +  convert(varchar(64),name) from sysobjects where type = 'V' and uid = 1

set nocount on
OPEN T_cursor
FETCH NEXT FROM T_cursor INTO @cStatementv 
WHILE (@@FETCH_STATUS <> -1)
begin
	EXEC (@cStatementv)
	FETCH NEXT FROM T_cursor INTO @cStatementv 
end
DEALLOCATE T_cursor

/*End_ViewRebuild */
