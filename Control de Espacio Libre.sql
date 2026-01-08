
/****** Object:  StoredProcedure [dbo].[DBA_ControlEspacioLibre_sp]    Script Date: 02/06/2018 10:35:57 ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DBA_ControlEspacioLibre_sp]') AND type in (N'P', N'PC'))
DROP PROCEDURE [dbo].[DBA_ControlEspacioLibre_sp]
GO

/****** Object:  StoredProcedure [dbo].[DBA_ControlEspacioLibre_sp]    Script Date: 02/06/2018 10:35:57 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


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

