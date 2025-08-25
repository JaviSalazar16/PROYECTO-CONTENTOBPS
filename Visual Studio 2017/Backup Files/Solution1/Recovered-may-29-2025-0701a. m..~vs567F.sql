SELECT
    id,  
    nombre_causa, 
    descripcion_causas, 
    CASE aprobacion
    WHEN '1' THEN 'Aprobado'
    WHEN '0' THEN 'Rechazado'
    WHEN '2' THEN 'Por aprobar'
    ELSE 'Desconocido'
    END AS aprobacion_causa, 
    CAST(fecha_creacion AS VARCHAR(10)) AS [Fecha Creacion],
    estado
    FROM Tb_Causas
    WHERE aprobacion = '2'