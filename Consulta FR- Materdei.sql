/*Materinad y pediatricos de 15 dias a 4 meses*/
select datediff(yy,M00Persona.FechaNacimiento,getdate()) as Edad, M00Persona.IDDocumentoTipo, M00Persona.DocumentoNumero, M00Persona.Apellido, M00Persona.nombre, M00Persona.Domicilio, M00Persona.CodigoPostal, M00Persona.Telefono, M00Persona.Sexo, 
M00Persona.IDPersonaEstadoCivil, M00Persona.FechaNacimiento, m00personaTrabajo.Profesion, m00personaTrabajo.Empresa, m00personaTrabajo.TrabajoTelefono , M00Admision.FechaIngreso, M00Admision.FechaEgreso, M00ComodidadUtilizada.IDSala, M00AdmisionCaso.Nombre,
M00PersonaFamiliar.PadreApellido +', ' + M00PersonaFamiliar.PadreNombre as Papa, M00PersonaFamiliar.MadreApellido +', ' + M00PersonaFamiliar.MadreNombre as Mama
FROM M00Persona 
LEFT JOIN m00personaTrabajo ON m00personaTrabajo.IDPersona = M00Persona.IDPersona
LEFT JOIN M00PersonaFamiliar ON M00PersonaFamiliar.IDPersona = M00Persona.IDPersona
INNER JOIN M00Admision on M00Admision.IDPaciente = M00Persona.IDPersona
inner join M00ComodidadUtilizada on M00Admision.IDComodidadUtilizada = M00ComodidadUtilizada.IDComodidadUtilizada
inner join M00AdmisionCaso on M00AdmisionCaso.IDAdmisionCaso = M00Admision.IDAdmisionCaso
where M00Admision.Estado='F' 
and DATEDIFF(DAY,M00Admision.FechaEgreso,GETDATE()) >= 15
and DATEDIFF(MONTH,M00Admision.FechaEgreso,GETDATE()) <= 4
--and M00Admision.FechaIngreso > '2012/02/13' AND IDEgresoDestino <> 'M' 
--and datediff(yy,M00Persona.FechaNacimiento,getdate()) > 24
AND M00Admision.IDAdmisionCaso  in('03','04','05') 
order by apellido

/*Los demas de 2 meses para atras a 6 meses*/
select datediff(yy,M00Persona.FechaNacimiento,getdate()) as Edad, M00Persona.IDDocumentoTipo, M00Persona.DocumentoNumero, M00Persona.Apellido, M00Persona.nombre, M00Persona.Domicilio, M00Persona.CodigoPostal, M00Persona.Telefono, M00Persona.Sexo, 
M00Persona.IDPersonaEstadoCivil, M00Persona.FechaNacimiento, m00personaTrabajo.Profesion, m00personaTrabajo.Empresa, m00personaTrabajo.TrabajoTelefono , M00Admision.FechaIngreso, M00Admision.FechaEgreso, M00ComodidadUtilizada.IDSala, M00AdmisionCaso.Nombre, M00Persona.Atributo3, Respon.Apellido, Respon.Nombre, Respon.Telefono, M00ResponsableRelacion.Nombre as RElacion
FROM M00Persona 
LEFT JOIN m00personaTrabajo ON m00personaTrabajo.IDPersona = M00Persona.IDPersona
INNER JOIN M00Admision on M00Admision.IDPaciente = M00Persona.IDPersona
inner join m00persona as Respon on respon.IDPersona = m00admision.IDPersonaResponsable 
inner join M00ResponsableRelacion on M00Admision.IDResponsableRelacion = M00ResponsableRelacion.IDResponsableRelacion
inner join M00ComodidadUtilizada on M00Admision.IDComodidadUtilizada = M00ComodidadUtilizada.IDComodidadUtilizada
inner join M00AdmisionCaso on M00AdmisionCaso.IDAdmisionCaso = M00Admision.IDAdmisionCaso
where M00Admision.Estado='F' 
-- and DATEDIFF(MONTH,M00Admision.FechaEgreso,GETDATE()) >= 2 and DATEDIFF(MONTH,M00Admision.FechaEgreso,GETDATE()) <= 6
and fechaegreso>= '2012/11/01' and fechaegreso <='2013/02/28'
--AND IDEgresoDestino <> 'M' 
and m00admision.IDAdmisionOrigen='01'
--AND M00Admision.IDAdmisionCaso not in('03','04','05') 
order by m00persona.Apellido

/*Todos de marzo a junio*/
select datediff(yy,M00Persona.FechaNacimiento,getdate()) as Edad, M00Persona.IDDocumentoTipo, M00Persona.DocumentoNumero, M00Persona.Apellido, M00Persona.nombre, M00Persona.Domicilio, M00Persona.CodigoPostal, M00Persona.Telefono, M00Persona.Sexo, 
M00Persona.IDPersonaEstadoCivil, M00Persona.FechaNacimiento, m00personaTrabajo.Profesion, m00personaTrabajo.Empresa, m00personaTrabajo.TrabajoTelefono , M00Admision.FechaIngreso, M00Admision.FechaEgreso, M00ComodidadUtilizada.IDSala, M00AdmisionCaso.Nombre,
M00PersonaFamiliar.PadreApellido +', ' + M00PersonaFamiliar.PadreNombre as Papa, M00PersonaFamiliar.MadreApellido +', ' + M00PersonaFamiliar.MadreNombre as Mama
FROM M00Persona 
LEFT JOIN m00personaTrabajo ON m00personaTrabajo.IDPersona = M00Persona.IDPersona
LEFT JOIN M00PersonaFamiliar ON M00PersonaFamiliar.IDPersona = M00Persona.IDPersona
INNER JOIN M00Admision on M00Admision.IDPaciente = M00Persona.IDPersona
inner join M00ComodidadUtilizada on M00Admision.IDComodidadUtilizada = M00ComodidadUtilizada.IDComodidadUtilizada
inner join M00AdmisionCaso on M00AdmisionCaso.IDAdmisionCaso = M00Admision.IDAdmisionCaso
where M00Admision.Estado='F' 
and M00Admision.FechaIngreso >= '2014/06/01' AND IDEgresoDestino <> 'M' 
and M00Admision.fechaIngreso <= '2014/09/30'
--and datediff(yy,M00Persona.FechaNacimiento,getdate()) > 24
order by apellido
