select m00personatrabajo.Empresa,  M00Persona.Apellido+' '+ M00Persona.Nombre as contacto
,m00persona.email,  M00PersonaTrabajo.profesion 
from m00persona 
inner join m00personatrabajo on m00persona.idpersona=m00personatrabajo.idpersona
where email is not null and Email like '%@%'

and email not like '%gmail.com%'
and email not like '%yahoo.com%' and email not like '%hotmail.com%' and email not like '%itba.edu%'
and email not like '%fibertel.com%' and email not like '%arnet.com%' 
and email not like '%speedy.com%'
and email not like '%movi.com%'

and M00personatrabajo.Profesion <> 'AMA DE CASA'


select contact1.COMPANY, CONTACT1.CONTACT, CONTSUPP.CONTSUPREF
from CONTACT1

inner join CONTSUPP on CONTSUPP.ACCOUNTNO=CONTACT1.ACCOUNTNO and contsupp.CONTACT='E-mail Address'

where contact1.COMPANY is not null and CONTSUPP.CONTSUPREF not like '%gmail.com%'
and CONTSUPP.CONTSUPREF not like '%yahoo.com%' and CONTSUPP.CONTSUPREF not like '%hotmail.com%' and CONTSUPP.CONTSUPREF not like '%itba.edu%'
and CONTSUPP.CONTSUPREF not like '%fibertel.com%' and CONTSUPP.CONTSUPREF not like '%arnet.com%' 
and CONTSUPP.CONTSUPREF not like '%speedy.com%'
and CONTSUPP.CONTSUPREF not like '%movi.com%'