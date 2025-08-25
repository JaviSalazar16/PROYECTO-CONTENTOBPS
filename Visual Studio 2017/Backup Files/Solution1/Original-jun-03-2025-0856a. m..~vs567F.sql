SELECT
    id,  
    nombre_amenaza, 
    descripcion_amenazas, 
    CASE aprobacion
    WHEN '1' THEN 'Aprobado'
    WHEN '0' THEN 'Rechazado'
    WHEN '2' THEN 'Por aprobar'
    ELSE 'Desconocido'
    END AS aprobacion_amenaza, 
    CAST(fecha_creacion AS VARCHAR(10)) AS [Fecha Creacion],
    estado
    FROM Tb_Amenazas
    WHERE aprobacion = '2'

	INSERT INTO Tb_Riesgos VALUES ('riesgo', 'riesgo sql prueba', '2', GETDATE(), '0', '' )