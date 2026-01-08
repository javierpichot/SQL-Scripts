--select m00admision.IDPaciente, count(*) 

--select m00admision.numeroadmision,a2.numeroadmision, a2.fechaingreso,M00Admision.fechaegreso, datediff(day,a2.fechaingreso,M00Admision.fechaegreso)
select M00Persona.idpersona,M00admision.numeroadmision, m00admision.fechaingreso, M00persona.Apellido,m00persona.nombre, datediff(year,M00Persona.Fechanacimiento,m00admision.fechaingreso) as edad
from m00admision inner join m00persona on m00admision.idpaciente=m00persona.idpersona
where numeroadmision in(
select distinct m00admision.numeroadmision
from m00admision
inner join m00admision a2 on M00admision.idPaciente=a2.Idpaciente and datediff(day,a2.fechaingreso,M00Admision.fechaegreso)>0  and datediff(day,a2.fechaingreso,M00Admision.fechaegreso)< 30 and a2.numeroadmision<> M00admision.numeroadmision and a2.idadmisionorigen='01' and M00admision.idadmisionorigen='01'
where year (M00admision.fechaingreso)>2010 and m00admision.estado='F' and a2.estado='F'
)
order by Apellido

--where year(fechaingreso) > 2008 and estado='F'
group by m00admision.idpaciente

having count(*) > 1

select fechaingreso,* from m00admision where idpaciente=492320

select idpaciente,fechaingreso from m00admision where numeroadmision in
('04656911',	'04652924',
'04659651',	'04652924')
