select distinct M00AtencionRealizada.Inicio, M00Admision.NumeroAdmision,M00Persona.Apellido,M00Persona.Nombre, M00ComodidadUtilizada.IDComodidadFuncion from m00atencionrealizada 
inner join M00Admision on M00AtencionRealizada.IDAdmisionOrigen = m00admision.IDAdmisionOrigen and M00AtencionRealizada.NumeroAdmision=M00Admision.NumeroAdmision and M00AtencionRealizada.SubNumeroAdmision=M00Admision.SubNumeroAdmision
inner join m00persona on m00persona.IDPersona=M00Admision.IDPaciente
--inner join m00comodidadutilizada on m00atencionrealizada.idcomodidadutilizada = m00comodidadutilizada.idcomodidadutilizada
inner join m00comodidadutilizada on M00ComodidadUtilizada.IDAdmisionOrigen = M00Admision.IDAdmisionOrigen and M00ComodidadUtilizada.NumeroAdmision = M00Admision.NumeroAdmision and M00ComodidadUtilizada.SubNumeroAdmision = M00Admision.SubNumeroAdmision and M00ComodidadUtilizada.IDComodidadFuncion in ('UTI', 'UCE')
where idatenciontipo=2
and YEAR(m00atencionrealizada.Inicio) = 2012
order by M00AtencionRealizada.Inicio

select * from M00ComodidadUtilizada where NumeroAdmision='04482875'
select * from M00ComodidadFuncion