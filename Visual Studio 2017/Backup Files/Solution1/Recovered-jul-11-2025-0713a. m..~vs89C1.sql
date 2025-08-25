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

		select * from Tb_Gestion_activos

		select* from Tb_Impacto_Bia
		select*from Tb_Impacto 
		select*from Tb_Activos
		select*from Tb_Interno_Externo
		select * from Tb_Gestion_activos
		select*from Tb_Activos_Bia_A
	

		SELECT a.id, b.nombre
                FROM [Tb_Gestion_activos] a 
                JOIN Tb_Activos b ON a.id_activo = b.id
                WHERE id_operacion = 32
                AND id_tipo_activo in (2,4)
                AND disponibilidad = 'A'
                AND a.estado = 1

		
		SELECT  e.nombre as Nombre_Activo, j.nombre as Tipo_Activo,f.nombre as Interno_Externo, a.plan_alterno as Plan_Alterno, a.No_usuarios_normalidad, a.No_usuarios_contingencia,
        g.nombre as RTO, h.nombre as MTPD, i.nombre as RPO,  CONCAT(c.nombre, ' ',c.apellido) as Usuario_Creador,
        CONCAT(CAST(a.fecha_creacion as date), ' ', CAST(a.fecha_creacion as time(0))) as Fecha_Creacion,
        CONCAT(d.nombre, ' ',d.apellido) as Usuario_Actualización,
        CONCAT(CAST(a.fecha_actualizacion as date), ' ', CAST(a.fecha_actualizacion as time(0))) as Fecha_Actualización
        FROM Tb_Activos_Bia_A a 
        LEFT JOIN Tb_Gestion_activos b ON a.id_activo = b.id
        LEFT JOIN Mutatio.dbo.tb_usuarios c ON a.usuario_creador= c.documento
        LEFT JOIN Mutatio.dbo.tb_usuarios d ON a.usuario_actualizacion= d.documento
        JOIN Tb_Activos e ON b.id_activo = e.id
        JOIN Tb_Interno_Externo f ON a.id_interno_externo =  f.id
        JOIN Tb_Tiempos g ON a.rto = g.id
        JOIN Tb_Tiempos h ON a.mtpd = h.id
        JOIN Tb_Tiempos i ON a.rpo = i.id
        JOIN Tb_Tipo_Activo j ON b.id_tipo_activo = j.id
        WHERE a.id_operacion = 32
        AND a.estado = 1
        AND YEAR(a.fecha_creacion)=  2025




		SELECT a.id,
            b.nombre as Tb_Gestion_activos,
            a.rango_Interno_Externo,
            c.nombre as [Interno_Externo],
            a.rango_Plan_Alterno,
            d.nombre as [Plan_Alterno],
            a.rango_No_Usuarios_Normalidad,
            e.nombre as [No_Usuarios_Normalidad],
            a.rango_No_Usuarios_Contingencia,
            f.nombre as [No_Usuarios_Contingencia],
            a.rango_Rto_,
            g.nombre as [Rto_],
            a.rango_Mtpd_,
            h.nombre as [Mtpd_],
            a.mas_Rpo_,
            i.nombre as [Rpo_]
            from Tb_Gestion_activos a
            JOIN Tb_Activos b on a.id = b.id
            JOIN Tb_Interno_Externo c on a.rango_Interno_Externo = c.id
            JOIN Tb_Interno_Externo d on a.rango_Plan_Alterno = d.id
            JOIN Tb_Interno_Externo e on a.rango_No_Usuarios_Normalidad = e.id
            JOIN Tb_Interno_Externo f on a.rango_No_Usuarios_Contingencia = f.id
            JOIN Tb_Interno_Externo g on a.rango_Rto_ = g.id
            JOIN Tb_Interno_Externo h on a.rango_Mtpd_ = h.id
            JOIN Tb_Interno_Externo i on a.mas_Rpo_ = i.id
            where a.id_operacion = 2


			
			SELECT
					a.id,
					b.nombre as Tipo_Impacto,

					a.rango_1_15_minutos,
					c.nombre as [1_minutos],

					a.rango_15_30_minutos,
					d.nombre as [15_Minutos],
            
					a.rango_30_60_minutos,
					e.nombre as [30_Minutos],
				
					a.rango_1_5_horas,
					f.nombre as [1_Horas],
				
					a.rango_5_24_horas,
					g.nombre as [5_Horas],
				
					a.rango_1_2_dias,
					h.nombre as [1_Dias],

					a.mas_2_dias,
					i.nombre as [mayor_2_Dias]

            from Tb_Impacto_Bia a

					JOIN Tb_Impacto b on a.id_impacto = b.id
					JOIN Tb_Nivel_Impacto c on a.rango_1_15_minutos = c.id
					JOIN Tb_Nivel_Impacto d on a.rango_15_30_minutos = d.id
					JOIN Tb_Nivel_Impacto e on a.rango_30_60_minutos = e.id
					JOIN Tb_Nivel_Impacto f on a.rango_1_5_horas = f.id
					JOIN Tb_Nivel_Impacto g on a.rango_5_24_horas = g.id
					JOIN Tb_Nivel_Impacto h on a.rango_1_2_dias = h.id
					JOIN Tb_Nivel_Impacto i on a.mas_2_dias = i.id

            where a.id_operacion = 2




			select* from Tb_Impacto_Bia


