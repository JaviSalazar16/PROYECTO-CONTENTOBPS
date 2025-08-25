--Primera query selectReporteGuiasSQL
SELECT distinct a.id as idGuia,a.name as NombreGuia,
        case when a.estado = 1 then 'Disponible' when a.estado = 2 then 'Asignado' ELSE 'Inactiva' END as estado
        from tb_guias a 
        join tb_historico b on a.id = b.id_guia
        order by a.id asc

--Segunda query selectCabeceraGuiasSQL
		SELECT a.id as idCruce,
        CONCAT(c.name,' - ',b.name) as Tipo 
        from tb_formulario a
        join SENV2ASEG.dbo.tb_atributo b on a.id_atributo = b.id
        join SENV2ASEG.dbo.tb_tipoatributo c on a.id_tipo_atributo = c.id
        where a.id_guia in (1)

--Tercera query selectReporteParetosSQL

		 DECLARE @fecha_ini varchar(25)
        DECLARE @fecha_fin varchar(25)
        
        SET @fecha_ini = '2025-07-03'
        SET @fecha_fin = '2025-08-04'
        
        SELECT i.id as idGuia,i.name as Guia, 
        CASE WHEN c.ec_enc = 1 THEN 'EC' WHEN c.ec_enc = 2 THEN 'ENC' ELSE '' END TipoAtributo,
        d.name as Atributo,a.id_historico as idAseg,
        g.Codigo_CC,g.Nombre_CC,h.nombre as Segmento
                from tb_historico_detalle a
                JOIN tb_formulario b on a.id_formulario = b.id
                JOIN SENV2ASEG.dbo.tb_tipoatributo c on b.id_tipo_atributo = c.id
                JOIN SENV2ASEG.dbo.tb_atributo d on b.id_atributo = d.id
                JOIN tb_historico e on a.id_historico = e.id
                JOIN tb_guias i on b.id_guia = i.id
                JOIN Mutatio.dbo.Rel_Linea_Negocio f on i.centro_costos = f.Id
                JOIN Mutatio.dbo.Tb_CC g on f.Id_CC = g.Id
                JOIN Mutatio.dbo.Tb_Segmento h on f.Id_Segmento = h.Id
                JOIN (SELECT i.id,COUNT(a.nota) as atribGuia
                        from tb_historico_detalle a
                        JOIN tb_formulario b on a.id_formulario = b.id
                        JOIN SENV2ASEG.dbo.tb_tipoatributo c on b.id_tipo_atributo = c.id
                        JOIN SENV2ASEG.dbo.tb_atributo d on b.id_atributo = d.id
                        JOIN tb_historico e on a.id_historico = e.id
                        JOIN tb_guias i on b.id_guia = i.id
                        JOIN Mutatio.dbo.Rel_Linea_Negocio f on i.centro_costos = f.Id
                        JOIN Mutatio.dbo.Tb_CC g on f.Id_CC = g.Id
                        JOIN Mutatio.dbo.Tb_Segmento h on f.Id_Segmento = h.Id
                        WHERE b.estado = 1 and a.nota in (8,1,2,3) and
                cast(e.fecha_creacion as date) between @fecha_ini and @fecha_fin
                GROUP BY i.id) j on i.id = j.id
                WHERE b.estado = 1 and a.nota in (8,1,2,3)
                and cast(e.fecha_creacion as date) between @fecha_ini and  @fecha_fin