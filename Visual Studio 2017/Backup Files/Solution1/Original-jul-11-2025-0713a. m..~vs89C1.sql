SELECT  b.nombre as Tipo_de_Impacto, e.nombre as rango_1_15_minutos,  f.nombre as rango_15_30_minutos,
		g.nombre as rango_30_60_minutos, h.nombre as rango_1_5_horas, i.nombre as rango_5_24_horas, 
		j.nombre as rango_1_2_dias, k.nombre as mas_2_dias, CONCAT(c.nombre, ' ',c.apellido) as Usuario_Creador,
        CONCAT(CAST(a.fecha_creacion as date), ' ', CAST(a.fecha_creacion as time(0))) as Fecha_Creacion,
        CONCAT(d.nombre, ' ',d.apellido) as Usuario_Actualización,
        CONCAT(CAST(a.fecha_actualizacion as date), ' ', CAST(a.fecha_actualizacion as time(0))) as Fecha_Actualización
        FROM Tb_Impacto_Bia a
        JOIN Tb_Impacto b ON a.id_impacto = b.id
        LEFT JOIN Mutatio.dbo.tb_usuarios c ON a.usuario_creador= c.documento
        LEFT JOIN Mutatio.dbo.tb_usuarios d ON a.usuario_actualizacion= d.documento
		JOIN Tb_Nivel_Impacto e ON a.rango_1_15_minutos  = e.id
		JOIN Tb_Nivel_Impacto f ON a.rango_15_30_minutos  = f.id
		JOIN Tb_Nivel_Impacto g ON a.rango_30_60_minutos  = g.id
		JOIN Tb_Nivel_Impacto h ON a.rango_1_5_horas  = h.id
		JOIN Tb_Nivel_Impacto i ON a.rango_5_24_horas  = i.id
		JOIN Tb_Nivel_Impacto j ON a.rango_1_2_dias  = j.id
		JOIN Tb_Nivel_Impacto k ON a.mas_2_dias = k.id
        WHERE a.id_operacion liKE '%%'
        AND a.estado = 1
        AND YEAR(a.fecha_creacion)= 2025



		SELECT nombre AS Nombre_Proceso FROM Tb_Proceso where id = ?

		select id, nombre from Tb_Proceso

		SELECT id, nombre FROM [dbo].[Tb_Interno_Externo] WHERE estado = 1

		SELECT id, nombre FROM [Tb_Tiempos] WHERE estado = 1