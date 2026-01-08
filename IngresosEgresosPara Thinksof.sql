/*EGRESOS*/
select 'INGRESO' as Movimiento, M00admision.FechaEgreso, M00Admision.NumeroAdmision, M00Persona.Apellido, M00persona.nombre, M00Institucion.IDInstitucion,M00Institucion.RazonSocial,M00Admision.InstitucionPlanFacturacion
from M00Admision
inner join M00Persona on M00Admision.IDPaciente=M00Persona.IDPersona
inner join M00Institucion on m00admision.IDInstitucionFacturacion = M00Institucion.IDInstitucion
where M00Admision.IDAdmisionOrigen='01' and M00admision.Estado='F' and convert(varchar(10),M00Admision.FechaEgreso,101) = convert(varchar(10),DATEADD(DAY,-1,GETDATE()),101)
UNION
/*INGRESOS*/
select 'EGRESO' as Movimiento, M00admision.FechaIngreso, M00Admision.NumeroAdmision, M00Persona.Apellido, M00persona.nombre, M00Institucion.IDInstitucion,M00Institucion.RazonSocial,M00Admision.InstitucionPlanFacturacion
from M00Admision
inner join M00Persona on M00Admision.IDPaciente=M00Persona.IDPersona
inner join M00Institucion on m00admision.IDInstitucionFacturacion = M00Institucion.IDInstitucion
where M00Admision.IDAdmisionOrigen='01' and M00admision.Estado in('F','C') and convert(varchar(10),M00Admision.FechaIngreso,101) = convert(varchar(10),DATEADD(DAY,-1,GETDATE()),101)
order by Movimiento,IDInstitucion
