SELECT  
		a.id,
		e.nombre as Nombre_Activo,

		b.id_tipo_activo,
		j.nombre as Tipo_Activo,

		a.id_interno_externo,
		f.nombre as Interno_Externo, 
		
		a.plan_alterno as Plan_Alterno,
		
		a.No_usuarios_normalidad as numero_usuarios_normalidad , 
		
		a.No_usuarios_contingencia as numero_usuarios_contingencia,

		a.rto,
        g.nombre as RTO,

		a.mtpd,
		h.nombre as MTPD, 
		
		a.rpo,
		i.nombre as RPO
		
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


		select * from Tb_Activos_Bia_A
		select * from Tb_Tipo_Activo
		select * from Tb_Gestion_activos
		select * from Tb_Interno_Externo

		select* from Tb_Nivel_Impacto
		select * from Tb_List_Impacto

		select*from Tb_Impacto_Bia



		select * from Tb_Impacto

		SELECT a.id, b.nombre
                FROM [Tb_Gestion_activos] a 
                JOIN Tb_Activos b ON a.id_activo = b.id
                WHERE id_operacion = 32
                AND id_tipo_activo in (2,4)
                AND disponibilidad = 'A'
                AND a.estado = 1

	select* from Tb_Activos_Bia_A

	select* from Tb_Tiempos
