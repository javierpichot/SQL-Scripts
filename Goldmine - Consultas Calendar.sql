SELECT USERID, day(cal.ONDATE) as dia, month(cal.ONDATE) as mes,cal.ONTIME,cal.DURATION,cal.COMPANY as persona ,cal.REF, contact1.ADDRESS1 + ' ' + isnull(contact1.city,'') as ADDRESS,CONTACT1.PHONE1 + ' ' + isnull(CONTACT1.PHONE2,'') as phone ,contact1.COMPANY 
FROM CAL 
inner join CONTACT1 on cal.ACCOUNTNO = CONTACT1.ACCOUNTNO 
WHERE datediff(d,ondate,getdate()) >-7 and datediff(d,ondate,getdate()) <1 and RECTYPE = 'A' 
and userid not in (SELECT  LEFT(entry,8) FROM dbo.LOOKUP  WHERE  (  ( FIELDNAME = 'MRESOURCESV' )  )   )
ORDER BY ONDATE ASC, ONTIME ASC


select cal.COMPANY, cal.ONDATE, Cal.ONTIME, LOOKUP.ENTRY ,contact1.COMPANY 
from CAL 
inner join LOOKUP on cal.USERID = LEFT(LOOKUP.entry,8)
inner join CONTACT1 on cal.ACCOUNTNO = CONTACT1.ACCOUNTNO 
WHERE datediff(d,ondate,getdate()) >-7 and datediff(d,ondate,getdate()) <1 and RECTYPE = 'A' 
and userid in (
SELECT  LEFT(entry,8)
 FROM dbo.LOOKUP 
 WHERE  (  ( FIELDNAME = 'MRESOURCESV' )  )  
 )
 ORDER BY ONDATE ASC, ONTIME ASC
 