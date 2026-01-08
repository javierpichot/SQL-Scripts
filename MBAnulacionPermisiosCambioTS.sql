select distinct Instrumentadora from M01Cirugia
order by Instrumentadora


select * from M00UsuarioGrupo where IDUsuario ='RIW'

update M00UsuarioGrupo set IDGrupo = 'ADMISION_VER' where IDUsuarioGrupo=216

select * into M00UsuarioGrupoBKP from M00UsuarioGrupo 

update M00UsuarioGrupo set IDGrupo = 'ADMISION_VER' where IDGrupo in ('admision','administracion','direccion','enfermeria','dto. enfermeria')
update M00UsuarioGrupo set IDGrupo = 'UCE_VER' where IDGrupo in ('UCE')
update M00UsuarioGrupo set IDGrupo = 'CIRUGIA_VER' where IDGrupo in ('CIRUGIA')

delete from M00UsuarioRecurso

Admision -> admision_ver
administracion  -> admision_ver
direccion  -> admision_ver
enfermeria  -> admision_ver
dto enfermeria  -> admision_ver
uce -> uce_ver
cirugia -> cirugia_ver

select * from M00UsuarioGrupoBKP

select * into M00UsuarioGrupoBKP from M00UsuarioGrupo 

select * from M00UsuarioRecurso where IDPermiso in('modificar','crear','creareserva','FINALIZAR CONFIRMADA',)

select distinct(IDPermiso) from M00UsuarioRecurso 

select * into M00UsuarioRecursoBKP from M00UsuarioRecurso


