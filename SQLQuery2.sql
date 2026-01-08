/*CREO TABLA CONVERSION*/

DROP TABLE [dbo].[Tabla_conversion_Tariff]
GO


CREATE TABLE [dbo].[Tabla_conversion_Tariff](
	[Item] [varchar](10) NOT NULL,
	[Movs] [int] NOT NULL
) 

GO

/*Lleno tabla conversion*/
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MAEHC',3)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MANE',1)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MIMO1',3)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MIMO2',4)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MIMO3',5)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MIMO4',7)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOFR1',1)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOFR2',2)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOFR3',3)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOFR4',4)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOHC1',2)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOHC2',3)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOHC3',4)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOHC4',5)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOHR1',2)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOHR2',3)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOHR3',4)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOHR4',5)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOIFR',1)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOIHC',1)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOIHR',1)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOIOT',1)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOOT1',1)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOOT2',2)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOOT3',3)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOOT4',4)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MORFR',2)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MORHC',2)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MORHR',2)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOROT',2)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOV',3)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOV1',2)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOV2',4)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOV3',5)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOVFR',1)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOVHC',1)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOIHR',1)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOIOT',1)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOOT1',1)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOOT2',2)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOOT3',3)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOOT4',4)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MORFR',2)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MORHC',2)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MORHR',2)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOROT',2)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOVIE',1)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOVIS',1)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOVOT',1)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('MOVRE',2)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('SCAN1',1)
INSERT INTO Tabla_conversion_Tariff (Item,Movs) VALUES('SCAN2',1)


/*
select 
inv_unit.id as eq_nbr,
bil_invoices.flex_long03 as NBR,
Tabla_conversion_Tariff.MOVS,
inv_unit_fcy_visit.time_in,
inv_unit_fcy_visit.time_out,
datediff(dd,inv_unit_fcy_visit.time_in,
inv_unit_fcy_visit.time_out) as stay
from bil_invoices
inner join bil_invoice_items on bil_invoice_items.invoice_gkey = bil_invoices.gkey
inner join argo_chargeable_unit_events on argo_chargeable_unit_events.gkey = bil_invoice_items.extract_gkey
inner join inv_unit_fcy_visit on inv_unit_fcy_visit.gkey=argo_chargeable_unit_events.ufv_gkey
inner join inv_unit on inv_unit.gkey = inv_unit_fcy_visit.unit_gkey
inner join bil_tariff_rates on bil_tariff_rates.gkey=bil_invoice_items.rate_gkey
inner join bil_tariffs on bil_tariffs.gkey= bil_tariff_rates.tariff_gkey

inner join Tabla_conversion_Tariff on Tabla_conversion_Tariff.item = bil_tariffs.id
*/
--sumar el campo si hay mas de uno
--nro contenedor y factura son unicos




select 
inv_unit.id as eq_nbr,
bil_invoices.flex_long03 as NBR,
sum(Tabla_conversion_Tariff.MOVS) as MOVS,
min(inv_unit_fcy_visit.time_in) as time_in,
max(inv_unit_fcy_visit.time_out) as time_out,
max(datediff(dd,inv_unit_fcy_visit.time_in,
inv_unit_fcy_visit.time_out)) as stay
from bil_invoices
inner join bil_invoice_items on bil_invoice_items.invoice_gkey = bil_invoices.gkey
inner join argo_chargeable_unit_events on argo_chargeable_unit_events.gkey = bil_invoice_items.extract_gkey
inner join inv_unit_fcy_visit on inv_unit_fcy_visit.gkey=argo_chargeable_unit_events.ufv_gkey
inner join inv_unit on inv_unit.gkey = inv_unit_fcy_visit.unit_gkey
inner join bil_tariff_rates on bil_tariff_rates.gkey=bil_invoice_items.rate_gkey
inner join bil_tariffs on bil_tariffs.gkey= bil_tariff_rates.tariff_gkey
inner join Tabla_conversion_Tariff on Tabla_conversion_Tariff.item = bil_tariffs.id
group by inv_unit.id,bil_invoices.flex_long03
