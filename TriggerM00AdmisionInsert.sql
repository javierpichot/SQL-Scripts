USE [MEDIBASE3]
GO

/****** Object:  Trigger [tI_M00Admision]    Script Date: 12/10/2017 10:15:22 a.m. ******/
DROP TRIGGER [dbo].[tI_M00Admision]
GO

/****** Object:  Trigger [dbo].[tI_M00Admision]    Script Date: 12/10/2017 10:15:22 a.m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create trigger [dbo].[tI_M00Admision] on [dbo].[M00Admision] for INSERT as
/* ERwin Builtin Mon Nov 06 17:19:06 2000 */
/* INSERT trigger on M00Admision */
begin
  declare  @numrows int,
           @nullcnt int,
           @validcnt int,
           @errno   int,
           @errmsg  varchar(255)

  select @numrows = @@rowcount
  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00Usuario R/1216 M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(CambioOrigenIDUsuario)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00Usuario
        where
          /* %JoinFKPK(inserted,M00Usuario) */
          inserted.CambioOrigenIDUsuario = M00Usuario.IDUsuario
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.CambioOrigenIDUsuario is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00Usuario does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00Medico R/1193 M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(MatriculaInternanteProvincia) or
    update(MatriculaInternante)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00Medico
        where
          /* %JoinFKPK(inserted,M00Medico) */
          inserted.MatriculaInternanteProvincia = M00Medico.MatriculaProvincia and
          inserted.MatriculaInternante = M00Medico.Matricula
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.MatriculaInternanteProvincia is null and
      inserted.MatriculaInternante is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00Medico does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00Establecimiento R/1192 M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(IDEstablecimiento) or
    update(IDRedSalud)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00Establecimiento
        where
          /* %JoinFKPK(inserted,M00Establecimiento) */
          inserted.IDEstablecimiento = M00Establecimiento.IDEstablecimiento and
          inserted.IDRedSalud = M00Establecimiento.IDRedSalud
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00Establecimiento does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00Usuario R/1186 M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(AltaIDUsuario)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00Usuario
        where
          /* %JoinFKPK(inserted,M00Usuario) */
          inserted.AltaIDUsuario = M00Usuario.IDUsuario
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.AltaIDUsuario is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00Usuario does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00Institucion R/1134 M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(IDInstitucionFacturacion)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00Institucion
        where
          /* %JoinFKPK(inserted,M00Institucion) */
          inserted.IDInstitucionFacturacion = M00Institucion.IDInstitucion
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.IDInstitucionFacturacion is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00Institucion does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00ClienteTipo R/1132 M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(IDClienteTipo)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00ClienteTipo
        where
          /* %JoinFKPK(inserted,M00ClienteTipo) */
          inserted.IDClienteTipo = M00ClienteTipo.IDClienteTipo
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.IDClienteTipo is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00ClienteTipo does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00AdmisionTipoPaciente R/1124 M00Admision ON CHILD INSERT SET NULL */
  if
    /* %ChildFK(" or",update) */
    update(IDAdmisionTipoPaciente)
  begin
    update M00Admision
      set
        /* %SetFK(M00Admision,NULL) */
        M00Admision.IDAdmisionTipoPaciente = NULL
      from M00Admision,inserted
      where
        /* %JoinPKPK(M00Admision,inserted," = "," and") */
        M00Admision.NumeroAdmision = inserted.NumeroAdmision and
        M00Admision.SubNumeroAdmision = inserted.SubNumeroAdmision and
        M00Admision.IDAdmisionOrigen = inserted.IDAdmisionOrigen and
        not exists (
          select * from M00AdmisionTipoPaciente
          where
            /* %JoinFKPK(inserted,M00AdmisionTipoPaciente," = "," and") */
            inserted.IDAdmisionTipoPaciente = M00AdmisionTipoPaciente.IDAdmisionTipoPaciente
        )
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00ResponsableRelacion R/1104 M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(IDResponsableRelacion)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00ResponsableRelacion
        where
          /* %JoinFKPK(inserted,M00ResponsableRelacion) */
          inserted.IDResponsableRelacion = M00ResponsableRelacion.IDResponsableRelacion
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.IDResponsableRelacion is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00ResponsableRelacion does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00BajaMotivo R/1100 M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(IDBajaMotivo)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00BajaMotivo
        where
          /* %JoinFKPK(inserted,M00BajaMotivo) */
          inserted.IDBajaMotivo = M00BajaMotivo.IDBajaMotivo
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.IDBajaMotivo is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00BajaMotivo does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00Usuario que dió de Baja la M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(BajaIDUsuario)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00Usuario
        where
          /* %JoinFKPK(inserted,M00Usuario) */
          inserted.BajaIDUsuario = M00Usuario.IDUsuario
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.BajaIDUsuario is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00Usuario does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00ComodidadUtilizada R/1067 M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(IDComodidadUtilizada)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00ComodidadUtilizada
        where
          /* %JoinFKPK(inserted,M00ComodidadUtilizada) */
          inserted.IDComodidadUtilizada = M00ComodidadUtilizada.IDComodidadUtilizada
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.IDComodidadUtilizada is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00ComodidadUtilizada does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00CondicionFacturacion R/1066 M00Admision ON CHILD INSERT SET NULL */
  if
    /* %ChildFK(" or",update) */
    update(IDCondicionFacturacion)
  begin
    update M00Admision
      set
        /* %SetFK(M00Admision,NULL) */
        M00Admision.IDCondicionFacturacion = NULL
      from M00Admision,inserted
      where
        /* %JoinPKPK(M00Admision,inserted," = "," and") */
        M00Admision.NumeroAdmision = inserted.NumeroAdmision and
        M00Admision.SubNumeroAdmision = inserted.SubNumeroAdmision and
        M00Admision.IDAdmisionOrigen = inserted.IDAdmisionOrigen and
        not exists (
          select * from M00CondicionFacturacion
          where
            /* %JoinFKPK(inserted,M00CondicionFacturacion," = "," and") */
            inserted.IDCondicionFacturacion = M00CondicionFacturacion.IDCondicionFacturacion
        )
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00AdmisionEstadoLlegada R/1065 M00Admision ON CHILD INSERT SET NULL */
  if
    /* %ChildFK(" or",update) */
    update(IDAdmisionEstadoLlegada)
  begin
    update M00Admision
      set
        /* %SetFK(M00Admision,NULL) */
        M00Admision.IDAdmisionEstadoLlegada = NULL
      from M00Admision,inserted
      where
        /* %JoinPKPK(M00Admision,inserted," = "," and") */
        M00Admision.NumeroAdmision = inserted.NumeroAdmision and
        M00Admision.SubNumeroAdmision = inserted.SubNumeroAdmision and
        M00Admision.IDAdmisionOrigen = inserted.IDAdmisionOrigen and
        not exists (
          select * from M00AdmisionEstadoLlegada
          where
            /* %JoinFKPK(inserted,M00AdmisionEstadoLlegada," = "," and") */
            inserted.IDAdmisionEstadoLlegada = M00AdmisionEstadoLlegada.IDAdmisionEstadoLlegada
        )
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00AdmisionEnviante R/1064 M00Admision ON CHILD INSERT SET NULL */
  if
    /* %ChildFK(" or",update) */
    update(IDAdmisionEnviante)
  begin
    update M00Admision
      set
        /* %SetFK(M00Admision,NULL) */
        M00Admision.IDAdmisionEnviante = NULL
      from M00Admision,inserted
      where
   /* %JoinPKPK(M00Admision,inserted," = "," and") */
        M00Admision.NumeroAdmision = inserted.NumeroAdmision and
        M00Admision.SubNumeroAdmision = inserted.SubNumeroAdmision and
        M00Admision.IDAdmisionOrigen = inserted.IDAdmisionOrigen and
        not exists (
          select * from M00AdmisionEnviante
          where
            /* %JoinFKPK(inserted,M00AdmisionEnviante," = "," and") */
            inserted.IDAdmisionEnviante = M00AdmisionEnviante.IDAdmisionEnviante
        )
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00DocumentoTipo R/1056 M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(ReservaIDDocumentoTipo)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00DocumentoTipo
        where
          /* %JoinFKPK(inserted,M00DocumentoTipo) */
          inserted.ReservaIDDocumentoTipo = M00DocumentoTipo.IDDocumentoTipo
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.ReservaIDDocumentoTipo is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00DocumentoTipo does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00EgresoCondicion R/1046 M00Admision ON CHILD INSERT SET NULL */
  if
    /* %ChildFK(" or",update) */
    update(IDEgresoCondicion)
  begin
    update M00Admision
      set
        /* %SetFK(M00Admision,NULL) */
        M00Admision.IDEgresoCondicion = NULL
      from M00Admision,inserted
      where
        /* %JoinPKPK(M00Admision,inserted," = "," and") */
        M00Admision.NumeroAdmision = inserted.NumeroAdmision and
        M00Admision.SubNumeroAdmision = inserted.SubNumeroAdmision and
        M00Admision.IDAdmisionOrigen = inserted.IDAdmisionOrigen and
        not exists (
          select * from M00EgresoCondicion
          where
            /* %JoinFKPK(inserted,M00EgresoCondicion," = "," and") */
            inserted.IDEgresoCondicion = M00EgresoCondicion.IDEgresoCondicion
        )
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00EgresoDestino R/1045 M00Admision ON CHILD INSERT SET NULL */
  if
    /* %ChildFK(" or",update) */
    update(IDEgresoDestino)
  begin
    update M00Admision
      set
        /* %SetFK(M00Admision,NULL) */
        M00Admision.IDEgresoDestino = NULL
      from M00Admision,inserted
      where
        /* %JoinPKPK(M00Admision,inserted," = "," and") */
        M00Admision.NumeroAdmision = inserted.NumeroAdmision and
        M00Admision.SubNumeroAdmision = inserted.SubNumeroAdmision and
        M00Admision.IDAdmisionOrigen = inserted.IDAdmisionOrigen and
        not exists (
          select * from M00EgresoDestino
          where
            /* %JoinFKPK(inserted,M00EgresoDestino," = "," and") */
            inserted.IDEgresoDestino = M00EgresoDestino.IDEgresoDestino
        )
  end

  /* ERwin Builtin Mon Nov 06 17:19:05 2000 */
  /* M00EgresoModoTraslado R/1044 M00Admision ON CHILD INSERT SET NULL */
  if
    /* %ChildFK(" or",update) */
    update(IDEgresoModoTraslado)
  begin
    update M00Admision
      set
        /* %SetFK(M00Admision,NULL) */
        M00Admision.IDEgresoModoTraslado = NULL
      from M00Admision,inserted
      where
        /* %JoinPKPK(M00Admision,inserted," = "," and") */
        M00Admision.NumeroAdmision = inserted.NumeroAdmision and
        M00Admision.SubNumeroAdmision = inserted.SubNumeroAdmision and
        M00Admision.IDAdmisionOrigen = inserted.IDAdmisionOrigen and
        not exists (
          select * from M00EgresoModoTraslado
          where
            /* %JoinFKPK(inserted,M00EgresoModoTraslado," = "," and") */
            inserted.IDEgresoModoTraslado = M00EgresoModoTraslado.IDEgresoModoTraslado
        )
  end

  /* ERwin Builtin Mon Nov 06 17:19:06 2000 */
  /* M00Medico que realizó el Egreso de la M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(MatriculaEgresoProvincia) or
    update(MatriculaEgreso)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00Medico
        where
          /* %JoinFKPK(inserted,M00Medico) */
          inserted.MatriculaEgresoProvincia = M00Medico.MatriculaProvincia and
          inserted.MatriculaEgreso = M00Medico.Matricula
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.MatriculaEgresoProvincia is null and
      inserted.MatriculaEgreso is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00Medico does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:06 2000 */
  /* M00Medico que pide que se realice la M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(MatriculaEnvianteProvincia) or
    update(MatriculaEnviante)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00Medico
        where
          /* %JoinFKPK(inserted,M00Medico) */
          inserted.MatriculaEnvianteProvincia = M00Medico.MatriculaProvincia and
          inserted.MatriculaEnviante = M00Medico.Matricula
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.MatriculaEnvianteProvincia is null and
      inserted.MatriculaEnviante is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00Medico does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:06 2000 */
  /* M00Medico que Reemplaza al Titular M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(MatriculaReemplazanteProvincia) or
    update(MatriculaReemplazante)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00Medico
        where
          /* %JoinFKPK(inserted,M00Medico) */
          inserted.MatriculaReemplazanteProvincia = M00Medico.MatriculaProvincia and
          inserted.MatriculaReemplazante = M00Medico.Matricula
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.MatriculaReemplazanteProvincia is null and
      inserted.MatriculaReemplazante is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00Medico does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:06 2000 */
  /* M00Medico que atiende la M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(MatriculaTitularProvincia) or
    update(MatriculaTitular)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00Medico
        where
          /* %JoinFKPK(inserted,M00Medico) */
          inserted.MatriculaTitularProvincia = M00Medico.MatriculaProvincia and
          inserted.MatriculaTitular = M00Medico.Matricula
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.MatriculaTitularProvincia is null and
      inserted.MatriculaTitular is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00Medico does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:06 2000 */
  /* M00Institucion a la que se facturará la M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(IDInstitucionPertenencia)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00Institucion
        where
          /* %JoinFKPK(inserted,M00Institucion) */
          inserted.IDInstitucionPertenencia = M00Institucion.IDInstitucion
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.IDInstitucionPertenencia is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00Institucion does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:06 2000 */
  /* M00AdmisionOrigen R/835 M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(IDAdmisionOrigen)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00AdmisionOrigen
        where
          /* %JoinFKPK(inserted,M00AdmisionOrigen) */
          inserted.IDAdmisionOrigen = M00AdmisionOrigen.IDAdmisionOrigen
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00AdmisionOrigen does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:06 2000 */
  /* M00Persona Responsable de la M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(IDPersonaResponsable)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00Persona
        where
          /* %JoinFKPK(inserted,M00Persona) */
          inserted.IDPersonaResponsable = M00Persona.IDPersona
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.IDPersonaResponsable is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00Persona does not exist.'
      goto error
    end
  end

  /* ERwin Builtin Mon Nov 06 17:19:06 2000 */
  /* M00Persona a la que se le realizó la M00Admision ON CHILD INSERT RESTRICT */
  if
    /* %ChildFK(" or",update) */
    update(IDPaciente)
  begin
    select @nullcnt = 0
    select @validcnt = count(*)
      from inserted,M00Persona
        where
          /* %JoinFKPK(inserted,M00Persona) */
          inserted.IDPaciente = M00Persona.IDPersona
    /* %NotnullFK(inserted," is null","select @nullcnt = count(*) from inserted where"," and") */
    select @nullcnt = count(*) from inserted where
      inserted.IDPaciente is null
    if @validcnt + @nullcnt != @numrows
    begin
      select @errno  = 30002,
             @errmsg = 'Cannot INSERT M00Admision because M00Persona does not exist.'
      goto error
    end
  end


  /* ERwin Builtin Mon Nov 06 17:19:06 2000 */
  return
error:
    raiserror @errno @errmsg
    rollback transaction
end

GO


