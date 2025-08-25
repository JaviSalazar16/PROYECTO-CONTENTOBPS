SELECT 
        id,
        nombre_riesgo, 
        descripcion_riesgos,
        CASE estado
            WHEN 1 THEN 'Activo'
            WHEN 0 THEN 'Inactivo'
            ELSE 'Desconocido'
        END AS estado_riesgo,
		estado,
        CAST(fecha_creacion as varchar(10)) as [Fecha Creacion]
        FROM Tb_Riesgos WHERE aprobacion = '1'

		select*from Tb_Riesgos