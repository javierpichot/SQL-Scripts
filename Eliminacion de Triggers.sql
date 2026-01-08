select SUBSTRING(name,4,60) as tabla, * from sysobjects where xtype ='TR'
order by tabla 

drop trigger tD_M00Admision
drop trigger tI_M00Admision
drop trigger tU_M00Admision

drop trigger tI_M00AtencionRealizada
drop trigger tD_M00AtencionRealizada
drop trigger tU_M00AtencionRealizada

drop trigger tI_M00ComodidadUtilizada
drop trigger tU_M00ComodidadUtilizada

drop trigger tU_M00EquipoMedicoAtencion
drop trigger tI_M00EquipoMedicoAtencion

drop trigger tU_M00Mensaje
drop trigger tI_M00Mensaje

drop trigger tU_M00Persona
drop trigger tI_M00Persona
drop trigger tD_M00Persona
drop trigger tU_M00PersonaFamiliar
drop trigger tI_M00PersonaFamiliar
drop trigger tU_M00PersonaTrabajo
drop trigger tI_M00PersonaTrabajo

drop trigger tI_M00UsuarioActividad
drop trigger tU_M00UsuarioActividad
drop trigger tU_M00UsuarioSeguridad
drop trigger tI_M00UsuarioSeguridad

drop trigger tU_M00XUsuarioMensaje
drop trigger tI_M00XUsuarioMensaje

drop trigger tU_M01Cardiologia
drop trigger tI_M01Cardiologia
drop trigger tD_M01Cirugia
drop trigger tU_M01Cirugia
drop trigger tI_M01Cirugia
drop trigger tU_M01Enfermeria
drop trigger tI_M01Enfermeria

drop trigger tI_M03UCO
drop trigger tU_M03UCO
drop trigger tI_M04Partos
drop trigger tU_M04Partos