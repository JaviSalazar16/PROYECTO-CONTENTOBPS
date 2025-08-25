



SELECT [vehiculo],[matricula],[jahr],[modelo],[idtaller],[co],
                CONVERT(VARCHAR, [fecha_ultima_entrada], 23) AS fecha_ultima_entrada,
                [odometro_ulti_entrada],[item_resumen],[propietario],
                [telefono],[contacto_ot],[cedula],
                CONVERT(VARCHAR, [fecha_cargue], 23) AS fecha_cargue
            FROM Tb_Data_Agendamiento_Autos
			


			select* from Tb_Data_Agendamiento_Autos

			SELECT[identificador],[cedula],[nombre_cliente],[tipo_base],[base],[linea_moto],
                CONVERT(VARCHAR, [fecha_descargue], 23) AS fecha_descargue,[ciudad],
                [num_contacto],[correo],CONVERT(VARCHAR, [fecha_cargue], 23) AS fecha_cargue
            FROM Tb_Data_cotizacion 
		

			select* from Tb_Data_cotizacion


			SELECT [identificador],[nombre_cliente],[num_contacto],[correo],[ciudad],[fuente],
                CONVERT(VARCHAR, [fecha_base], 23) AS fecha_base,[linea_auto],
                CONVERT(VARCHAR, [fecha_ingreso], 23) AS fecha_ingreso,
                CONVERT(VARCHAR, [fecha_cargue], 23) AS fecha_cargue
            FROM Tb_Data_interesados  where cast(fecha_cargue as date) between '2024-01-01' and '2024-01-19' 

			select* from Tb_Data_interesados

			SELECT 
                [id],[nombre],[chasis],[ultimo_servicio],CONVERT(VARCHAR, [fecha], 23) AS fecha,
                [proximo_servicio],[placa],[cedula],[denominacion_objeto],[concesionario],
                [e_mail],[numero_de_contacto],[numero_de_contacto2],
                CONVERT(VARCHAR, [fecha_cargue], 23) AS fecha_cargue,
                ROW_NUMBER() OVER (ORDER BY id ASC) AS RowNum
            FROM Tb_Data where cast(fecha_cargue as date) between '2024-01-01' and '2024-01-19'

			select* from Tb_Data


			select top 10 * from Tb_Logs_Consumo_Api order by id desc


			WITH RegistrosOrdenados AS (
                SELECT 
                [id],[nombre],[chasis],[ultimo_servicio],CONVERT(VARCHAR, [fecha], 23) AS fecha,
                [proximo_servicio],[placa],[cedula],[denominacion_objeto],[concesionario],
                [e_mail],[numero_de_contacto],[numero_de_contacto2],
                CONVERT(VARCHAR, [fecha_cargue], 23) AS fecha_cargue,
                ROW_NUMBER() OVER (ORDER BY id ASC) AS RowNum
                FROM Tb_Data WHERE CAST(fecha_cargue AS date) between '2024-01-01' and '2024-08-01')
                SELECT * FROM RegistrosOrdenados
				select*from Tb_Data_Agendamiento_Autos
				select*from Tb_Data_interesados
                WHERE RowNum BETWEEN 1 AND 1

				WITH RegistrosOrdenados AS (
                SELECT 
                [id],[nombre],[chasis],[ultimo_servicio],CONVERT(VARCHAR, [fecha], 23) AS fecha,
                [proximo_servicio],[placa],[cedula],[denominacion_objeto],[concesionario],
                [e_mail],[numero_de_contacto],[numero_de_contacto2],
                CONVERT(VARCHAR, [fecha_cargue], 23) AS fecha_cargue,
                ROW_NUMBER() OVER (ORDER BY id ASC) AS RowNum
                FROM Tb_Data WHERE CAST(fecha_cargue AS date) BETWEEN '2024-01-01' AND '2024-08-01')
                SELECT * FROM RegistrosOrdenados
                WHERE RowNum BETWEEN 1 AND 140

			