select CONTACT1.COMPANY as Intermediario, CONTACT1.TITLE as intermediario2, CONTACT1.CONTACT as razonsocial,
CONTACT1.PHONE1 as cuit, CONTACT2.USERDEF03 as status, CONTACT2.USERDEF04 as ARTactual, CONTACT1.CREATEON as Creacion,
COALESCE(em.contsupref, '')+COALESCE(em.address1, '') AS Email, sp.TITLE as ART, sp.CONTSUPREF as solpres, sp.LASTDATE as FechaSol
FROM contact1
 inner join CONTACT2 on CONTACT1.ACCOUNTNO=CONTACT2.ACCOUNTNO
 LEFT JOIN contsupp em on contact1.accountno=em.accountno and (em.contact='E-Mail Address' and em.rectype LIKE 'P')
 left JOIN CONTSUPP sp on CONTACT1.ACCOUNTNO= sp.ACCOUNTNO and  sp.RECTYPE='P' and sp.CONTACT='SOLICITUD PRESENTADA'
WHERE  CONTACT1.KEY1='RAZON SOCIAL'
