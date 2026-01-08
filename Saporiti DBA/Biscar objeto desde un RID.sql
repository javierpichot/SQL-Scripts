/*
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