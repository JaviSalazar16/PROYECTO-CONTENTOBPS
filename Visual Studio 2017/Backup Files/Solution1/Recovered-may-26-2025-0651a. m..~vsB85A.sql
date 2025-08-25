SELECT
id,
nombre_pendiente,
descripcion_pendiente,
aprobacion,
cast(fecha_creacion as varchar(10)) as [Fecha Creacion],
estado
FROM Tb_Pendientes