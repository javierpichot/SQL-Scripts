select M00Persona.Apellido, M00Persona.Nombre, m00admision.NumeroAdmision, M00Admision.FechaIngreso,M00Admision.FechaEgreso,M00ComodidadUtilizada.IDPiso

from M00Admision
inner join M00Persona on M00Admision.IDPaciente=M00Persona.IDPersona
inner join M00ComodidadUtilizada on m00admision.idcomodidadutilizada=m00comodidadutilizada.idcomodidadutilizada
where M00Admision.IDAdmisionOrigen='01' and MONTH(FechaEgreso) >= 7 and YEAR(fechaegreso)=2012 and m00admision.Estado='F' 
order by M00Admision.FechaEgreso
