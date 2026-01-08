select distinct M00Medico.Apellido, M00Medico.Nombre, M00Medico.Matricula from M00EquipoMedicoAtencion
inner join M00AtencionRealizada on m00equipomedicoatencion.idatencionrealizada=M00AtencionRealizada.IDAtencionRealizada
inner join M00Medico on m00equipomedicoatencion.matricula = m00medico.matricula and m00equipomedicoatencion.matriculaprovincia=m00medico.MatriculaProvincia
where IDFuncionMedico='ANE'
order by apellido

