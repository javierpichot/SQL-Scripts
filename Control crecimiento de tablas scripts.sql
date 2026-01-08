
CREATE TABLE [dbo].[ReporteTablas](
	[Tabla] [varchar](255) NULL,
	[Fecha] [datetime] NULL,
	[Base] [varchar](255) NULL,
	[EspacioTotal] [float] NULL,
	[EspacioUsado] [float] NULL,
	[IDReporteTablas] [int] IDENTITY(1,1) NOT NULL,
	[NumFilas] [int] NULL
) ON [PRIMARY]

GO

SET ANSI_PADDING OFF
GO

insert into DBA_TOOLS.dbo.reportetablas (Tabla,Fecha,Base,EspacioTotal,EspacioUsado,NumFilas)
SELECT
        t.NAME AS NombreTabla,
        --s.Name AS Esquema,
		getdate(),        
		'MicrosoftDynamicsAXR3P',
        SUM(a.total_pages) * 8 AS EspacioTotal_KB
        SUM(a.used_pages) * 8 AS EspacioUsado_KB,
		p.rows AS NumFilas
        --(SUM(a.total_pages) - SUM(a.used_pages)) * 8 AS EspacioNoUsado_KB
FROM sys.tables t
INNER JOIN sys.indexes i ON t.OBJECT_ID = i.object_id
INNER JOIN sys.partitions p ON i.object_id = p.OBJECT_ID AND i.index_id = p.index_id
INNER JOIN sys.allocation_units a ON p.partition_id = a.container_id
LEFT OUTER JOIN sys.schemas s ON t.schema_id = s.schema_id
WHERE
t.NAME NOT LIKE 'dt%'
AND t.is_ms_shipped = 0
AND i.OBJECT_ID > 255

GROUP BY t.Name, s.Name, p.Rows
ORDER BY EspacioUsado_KB desc   



select fecha,sum(EspacioTotal),sum(EspacioUsado)
from ReporteTablas
where base='MicrosoftDynamicsAXR3P' and Fecha >'2023/1/1'
group by Base,Fecha
order by Fecha asc