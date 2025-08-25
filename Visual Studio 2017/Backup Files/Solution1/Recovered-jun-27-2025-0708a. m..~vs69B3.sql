USE Mutatio

GO 

DECLARE @fecha DATE = '2025-03-17'

SELECT  usuarios.documento AS Legajo,
        usuarios.documento AS Documento,
        usuarios.nombre AS Nombre,
        usuarios.apellido AS Apellido, 
        fecha_nacimiento AS FechaNacimiento,
        CAST(unica.fecha_creacion AS DATE) AS FechaIngreso, Nombre_CC AS Cliente,
        acOmnia.campana AS Segmento,
        acOmnia.sub_campana AS SubSegmento,
        usu.documento AS Lider,
        cargo.nombre AS Cargo, REPLACE(sede.nombre, '.', '') AS Sede

FROM rel_unica unica
        JOIN tb_usuarios usuarios ON unica.id_user = usuarios.id
        JOIN tb_datos_per datos ON usuarios.id = datos.id_user
        JOIN rel_linea_negocio linea ON unica.id_RelLinea = linea.id
        JOIN tb_segmento segmento ON linea.id_segmento = segmento.id
        JOIN Tb_Segmento_Estrategia segestra ON unica.id_estrategia = segestra.id
        JOIN tb_lider lider ON unica.id_Lider = lider.id
        JOIN tb_usuarios usu ON lider.id_user = usu.id
        JOIN rel_usr_ppc ppc ON unica.id_user = ppc.id_user and ppc.estado = 1
        JOIN rel_perfil_cargo perfil ON ppc.id_perfil_cargo = perfil.id
        JOIN tb_cargos cargo ON perfil.id_cargo = cargo.id
        JOIN tb_sede sede ON linea.id_sede = sede.id
        JOIN tb_cc cc ON linea.id_cc = cc.id
        JOIN tb_proceso proceso ON perfil.id_proceso = proceso.id
        JOIN V22.dbo.Actualizacion_Omnia acOmnia ON acOmnia.campana 
            COLLATE Modern_Spanish_CI_AS = segmento.nombre COLLATE Modern_Spanish_CI_AS

WHERE CAST(unica.fecha_creacion AS DATE) = @fecha
      AND unica.estado = 1 AND proceso.nombre IN ('OPERATIVO')

--****usuarios que fueron retirados****
--declare @fecha date = '2025-03-18'
SET @fecha = '2025-03-17'

SELECT  usuarios.documento AS Documento,
        usuarios.nombre AS Nombre,
        usuarios.apellido AS Apellido,
        CAST(novuser.Fecha_fin AS DATE) AS FechaRetiro,
        novuser.observacion AS Observacion,
        novedades.Nombre AS Novedad

FROM tb_usuarios usuarios
        JOIN tb_novedadesUser novuser ON usuarios.id = novuser.id_user
        JOIN tb_novedades novedades ON novuser.id_novedad = novedades.id

WHERE CAST(novuser.Fecha_fin AS DATE) = @fecha
      AND novuser.id_novedad = 32


--***usuarios que le han cambiado el cargo en una fecha
--declare @fecha date = '2025-03-17'
SET @fecha = '2025-03-17'

SELECT  usuarios.documento AS Documento,
        usuarios.nombre AS Nombre,
        usuarios.apellido AS Apellido,
        usuarios.nombre AS CargoRetirado

FROM rel_usr_ppc ppc
        join tb_usuarios usuarios ON ppc.id_user = usuarios.id
        JOIN rel_perfil_cargo perfil ON ppc.id_perfil_cargo = perfil.id
        JOIN tb_cargos cargos ON perfil.id_cargo = cargos.id

where CAST(ppc.fecha_creacion AS DATE) >= @fecha
      AND ppc.estado = 1