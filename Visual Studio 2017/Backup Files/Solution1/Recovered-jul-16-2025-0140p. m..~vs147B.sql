--SELECT a.id,
--            b.nombre as Tipo_Impacto,
--            a.rango_1_15_minutos,
--            c.nombre as [1_minutos],
--            a.rango_15_30_minutos,
--            d.nombre as [15_Minutos],
--            a.rango_30_60_minutos,
--            e.nombre as [30_Minutos],
--            a.rango_1_5_horas,
--            f.nombre as [1_Horas],
--            a.rango_5_24_horas,
--            g.nombre as [5_Horas],
--            a.rango_1_2_dias,
--            h.nombre as [1_Dias],
--            a.mas_2_dias,
--            i.nombre as [mayor_2_Dias]
--            from Tb_Impacto_Bia a
--            JOIN Tb_Impacto b on a.id_impacto = b.id
--            JOIN Tb_Nivel_Impacto c on a.rango_1_15_minutos = c.id
--            JOIN Tb_Nivel_Impacto d on a.rango_15_30_minutos = d.id
--            JOIN Tb_Nivel_Impacto e on a.rango_30_60_minutos = e.id
--            JOIN Tb_Nivel_Impacto f on a.rango_1_5_horas = f.id
--            JOIN Tb_Nivel_Impacto g on a.rango_5_24_horas = g.id
--            JOIN Tb_Nivel_Impacto h on a.rango_1_2_dias = h.id
--            JOIN Tb_Nivel_Impacto i on a.mas_2_dias = i.id
--            where a.id_operacion = 32


			SELECT  
        a.id,
        e.nombre as Nombre_Activo,
        b.id_tipo_activo,
        j.nombre as Tipo_Activo,
        a.id_interno_externo,
        f.nombre as Interno_Externo,
		a.plan_alterno,
        a.plan_alterno as Plan_Alterno,
		a.No_usuarios_normalidad,
        a.no_usuarios_normalidad as No_usuarios_normalidad,
		a.No_usuarios_contingencia,
        a.no_usuarios_contingencia as No_usuarios_contingencia,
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

		select * from Tb_Tiempos

		SELECT COUNT(*) AS total FROM [dbo].[Tb_Proveedores_Bia] WHERE id_operacion = 32 AND id_proveedor = 58 AND YEAR(fecha_creacion) = YEAR(GETDATE())


		 OPEN SYMMETRIC KEY MiClaveSimetrica
        DECRYPTION BY PASSWORD = '".BDSIMETRICA."'

        DECLARE @idOperacion int = 32
        DECLARE @selectProveedor varchar(250) = 'Prueba'
        DECLARE @selectIdProveedor int = 1
        DECLARE @selectContacto varchar(250) = 'gatito'
        DECLARE @selectIdContacto int = 1
        DECLARE @celularProveedor varchar(300) = ''
        DECLARE @getPrioridadProveedores int = 2
		DECLARE @getInterno int = 2
        DECLARE @respaldoProveedor varchar(max) = 'sebas'
		DECLARE @user bigint = 3

	IF @selectIdProveedor <> 0 BEGIN
            
                INSERT INTO [dbo].[Tb_Proveedores_Bia] (id_operacion, id_proveedor,nombre, id_user, celular, id_interno_externo,id_prioridad,proveedor_respaldo
				, estado, usuario_creador)
                VALUES (@idOperacion,@selectIdProveedor,@selectContacto,@selectIdContacto
				,ENCRYPTBYKEY(KEY_GUID('MiClaveSimetrica'), @celularProveedor),@getInterno,@getPrioridadProveedores,@respaldoProveedor,1,@user)

		END
		ELSE BEGIN 
			INSERT INTO [dbo].[Tb_Proveedores] (nombre, estado, usuario_creador)
			VALUES (@selectProveedor, 1, @user)

			DECLARE @maxId int = (SELECT MAX(id) FROM [Tb_Proveedores])

			INSERT INTO [dbo].[Tb_Proveedores_Bia] (id_operacion, id_proveedor,nombre, id_user, celular, id_interno_externo,id_prioridad,proveedor_respaldo
				, estado, usuario_creador)
                VALUES (@idOperacion,@maxId,@selectContacto,@selectIdContacto
				,ENCRYPTBYKEY(KEY_GUID('MiClaveSimetrica'), @celularProveedor),@getInterno,@getPrioridadProveedores,@respaldoProveedor,1,@user)
		END

		select * from Tb_Proveedores order by id desc 

		select * from Tb_Proveedores_Bia order by id desc 

		select*from Tb_Proveedores_Bia

		select*from Tb_Activos_Bia_A


