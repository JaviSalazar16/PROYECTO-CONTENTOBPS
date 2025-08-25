 OPEN SYMMETRIC KEY MiClaveSimetrica
        DECRYPTION BY PASSWORD = '".BDSIMETRICA."'

        DECLARE @idOperacion int = ?
        DECLARE @selectCliente varchar(250) = ?
        DECLARE @selectIdCliente int = ?
        DECLARE @selectContacto varchar(250) = ?
        DECLARE @selectIdContacto int = ?
		DECLARE @getPrioridadClientes int = ?
		DECLARE @getInternoClientes int = ?
        DECLARE @celularCliente varchar(300) = ?
		DECLARE @user bigint = ?

		IF @selectIdCliente <> 0 BEGIN
			
			
                INSERT INTO [dbo].[Tb_Clientes_Bia] (id_operacion, id_cliente,nombre_contacto, id_user, celular, id_interno_externo,id_prioridad
				, estado, usuario_creador)
                VALUES (@idOperacion,@selectIdCliente,@selectContacto,@selectIdContacto
				,ENCRYPTBYKEY(KEY_GUID('MiClaveSimetrica'), @celularCliente),@getInternoClientes,@getPrioridadClientes,1,@user)

		END
		ELSE BEGIN 
			INSERT INTO [dbo].[Tb_Clientes] (nombre, estado, usuario_creador)
			VALUES (@selectCliente, 1, @user)

			DECLARE @maxId int = (SELECT MAX(id) FROM [Tb_Clientes])

			 INSERT INTO [dbo].[Tb_Clientes_Bia] (id_operacion, id_cliente,nombre_contacto, id_user, celular, id_interno_externo,id_prioridad
				, estado, usuario_creador)
                VALUES (@idOperacion,@maxId,@selectContacto,@selectIdContacto
				,ENCRYPTBYKEY(KEY_GUID('MiClaveSimetrica'), @celularCliente),@getInternoClientes,@getPrioridadClientes,1,@user)
		END