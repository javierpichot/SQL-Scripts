select accountno from CONTACT1 where contact like 'vladimir%'

select * from CONTHIST where accountno ='B4041443088%`.RUSPIR'

select ONDATE,CREATEON,* from CONTHIST where REF like'COTIZACION ENVIADA%' and RECTYPE='T'

select CONTACT1.COMPANY,CONTACT1.CONTACT,CONTACT1.PHONE1,
CONTACT2.* 
from CONTHIST inner join CONTACT1 on CONTACT1.ACCOUNTNO=CONTHIST.ACCOUNTNO
inner join CONTACT2 on CONTACT2.ACCOUNTNO=CONTACT1.ACCOUNTNO
where CONTHIST.REF like'SOLICITUD PRESENTADA%' and CONTHIST.RECTYPE='T' and CONTHIST.RESULTCODE='OK'

select top 100 * from CONTACT2

select name, EMC_ACC_EMAILS, 'http://200.0.230.10/gmcal/?user=' + USERNAME from USERS

select * from contact1 where phone1='30708766913'

select * from cal where accountno='B4041039330$BK<W,LER'


select * from cal where USERID='LVILLARE' and REF like 'RECLAMO DEUDA%'

SELECT CONVERT(varchar(1000), convert(varbinary(1000), cal.NOTES)) as deuda,contact1.accountno,contact1.Contact as RazonSocial, contact1.phone1 as cuit, day(cal.ONDATE) as dia, month(cal.ONDATE) as mes,cal.ONTIME,cal.DURATION,cal.COMPANY as persona ,cal.REF, contact1.ADDRESS1 + ' ' + isnull(contact1.city,'') as ADDRESS,CONTACT1.PHONE2 + ' ' + isnull(CONTACT1.PHONE3,'') as phone ,contact1.COMPANY as Intermediario FROM CAL inner join CONTACT1 on cal.ACCOUNTNO = CONTACT1.ACCOUNTNO WHERE USERID = 'LVILLARE'  and RECTYPE = 'T' and ref='RECLAMO DEUDA'

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">  <HTML><HEAD>  <STYLE type=text/css> P, UL, OL, DL, DIR, MENU, PRE { margin: 0 auto;}</STYLE>    <META name=GENERATOR content="MSHTML 9.00.8112.16553"></HEAD>  <BODY leftMargin=1 rightMargin=1 topMargin=1>  <DIV><FONT size=2 face="Segoe UI">  <DIV>DEUDA AL DIA DE LA FECHA $ <FONT size=2 face="Segoe UI">2803,99</FONT></DIV></FONT></DIV></BODY></HTML>