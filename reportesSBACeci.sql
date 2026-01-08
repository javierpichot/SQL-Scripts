exec spRptSalesbyCustomerDetail @AMOUNTOPERATOR=0,@AMOUNT=0,@NAME=0,@NAMELIST=N'',@FROMDATE='2015-06-01 00:00:00',@TODATE='2015-06-17 23:59:59',@CUSTOMERGROUPLIST=default,@CUSTOMERGROUP=0,@SHOWVOID=0,@REPORTBASIS=1

exec sproc_SalesInvoiceEntityViewForRetrieve @DocumentID=18226

select * from SalesInvoiceEntityView where financialdatetime >= '2015/01/01' order by financialdatetime 

select cast(year(FinancialDateTime) as char(4)) + RIGHT('00'+CAST(month(FinancialDateTime) AS VARCHAR(2)),2)  + RIGHT('00'+CAST(day(FinancialDateTime) AS VARCHAR(2)),2) as fecha ,
case left(alphapart,1) 
	when 'A' THEN '001'
	when 'B' THEN '006'
	END as tipo
, 
substring(alphapart,3,4) as ptoventa   , 
RIGHT('00000000000000000000'+CAST(integerpart AS VARCHAR(20)),20) as NumeroComprobante ,
RIGHT('00000000000000000000'+CAST(integerpart AS VARCHAR(20)),20) as NumeroComprobanteHasta ,
'80' as TipoDoc,
PhoneNumber NroIdentificadorComprador ,
AccountName as NombreComprador,
TotalAmount as ImporteTotalOperacion 
from SalesInvoiceEntityView where financialdatetime >= '2015/01/01' order by financialdatetime 

select cast(year(FinancialDateTime) as char(4)) + RIGHT('00'+CAST(month(FinancialDateTime) AS VARCHAR(2)),2)  + RIGHT('00'+CAST(day(FinancialDateTime) AS VARCHAR(2)),2) as fecha ,
case left(alphapart,1) 
	when 'A' THEN '001'
	when 'B' THEN '006'
	END as tipo
, 
substring(alphapart,3,4) as ptoventa   , 
RIGHT('00000000000000000000'+CAST(integerpart AS VARCHAR(20)),20) as NumeroComprobante ,
REPLACE(REPLICATE('0',15-LEN(cast(SubTotalAmount as varchar(15)))) + cast(SubTotalAmount as varchar(15)),'.','')  as ImmporteNetoGravado,

--SubTotalAmount as ImmporteNetoGravado, 
CASE 
	WHEN  TaxAmount/subTotalAmount*100 > 20 then '5'
	END as Alicuota,
REPLACE(REPLICATE('0',15-LEN(cast(TaxAmount as varchar(15)))) + cast(TaxAmount as varchar(15)),'.','')  as ImpuestoLiquidado
--TaxAmount/subTotalAmount*100 as alicuota  
from SalesInvoiceEntityView 
where financialdatetime >= '2015/01/01' and TaxAmount >0
order by financialdatetime 

BillingAddress1
BillingCity
AccountName
PhoneNumber
TaxAmount
SubTotalAmount
DocumentDisplayNumber
FinancialDateTime
TotalAmount
SettledAmount
TaxAmount/subTotalAmount*100 as alicuota



select 
--cast(year(FinancialDateTime) as char(4)) + RIGHT('00'+CAST(month(FinancialDateTime) AS VARCHAR(2)),2)  + RIGHT('00'+CAST(day(FinancialDateTime) AS VARCHAR(2)),2) +
case left(alphapart,1) 
	when 'A' THEN '001'
	when 'B' THEN '006'
	END + '0' +
substring(alphapart,3,4) + 
RIGHT('00000000000000000000'+CAST(integerpart AS VARCHAR(20)),20) +
REPLACE(REPLICATE('0',16-LEN(cast(SubTotalAmount as varchar(16)))) + cast(SubTotalAmount as varchar(16)),'.','')  +

--SubTotalAmount as ImmporteNetoGravado, 
CASE 
	WHEN  TaxAmount/subTotalAmount*100 > 20 then '0005'
	END +
REPLACE(REPLICATE('0',16-LEN(cast(TaxAmount as varchar(16)))) + cast(TaxAmount as varchar(16)),'.','')  
--TaxAmount/subTotalAmount*100 as alicuota  
from SalesInvoiceEntityView 
where financialdatetime >= '2015/04/01' and financialdatetime <= '2015/04/30' and TaxAmount >0
order by financialdatetime 


select cast(year(FinancialDateTime) as char(4)) + RIGHT('00'+CAST(month(FinancialDateTime) AS VARCHAR(2)),2)  + RIGHT('00'+CAST(day(FinancialDateTime) AS VARCHAR(2)),2) + 
case left(alphapart,1) 
	when 'A' THEN '001'
	when 'B' THEN '006'
	END + '0'+
substring(alphapart,3,4)    + 
RIGHT('00000000000000000000'+CAST(integerpart AS VARCHAR(20)),20) +
RIGHT('00000000000000000000'+CAST(integerpart AS VARCHAR(20)),20) +
'80'  +
RIGHT('00000000000000000000'+CAST(PhoneNumber AS VARCHAR(20)),20) +
cast(AccountName as char(30)) +
REPLACE(REPLICATE('0',15-LEN(cast(TotalAmount as varchar(15)))) + cast(TotalAmount as varchar(15)),'.','')+
'000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000PES000100000010000000000000000'+
cast(year(FinancialDateTime) as char(4)) + RIGHT('00'+CAST(month(FinancialDateTime)+1 AS VARCHAR(2)),2)  + RIGHT('00'+CAST(day(FinancialDateTime) AS VARCHAR(2)),2)   
from SalesInvoiceEntityView where financialdatetime >= '2015/04/01' and financialdatetime <= '2015/04/30' and integerpart >0 
order by financialdatetime 

