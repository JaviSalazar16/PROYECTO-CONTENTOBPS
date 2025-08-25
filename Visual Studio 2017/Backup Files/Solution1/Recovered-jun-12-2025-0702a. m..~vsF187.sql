select rqto.fecha_vencimiento, usu.correo
from requerimientos rqto
join usuarios usu on rqto.fecha_vencimiento = usu.correo;

SELECT usu.cedula,
		usu.nombre,
		usu.correo,
		usu.estado,
		req.fecha_vencimiento

from usuarios usu
join requerimientos req on req.responsable = usu.cedula

where estado =  'Activo' and fecha_vencimiento = '2025'


SELECT 
    usu.correo
FROM usuarios usu
JOIN requerimientos req ON req.responsable = usu.cedula
WHERE 
    usu.estado = 'Activo'
    AND CAST(req.fecha_vencimiento AS DATE) = CAST(GETDATE() AS DATE)

SELECT 
    usu.correo
FROM usuarios usu
JOIN requerimientos req ON req.responsable = usu.cedula
WHERE 
    usu.estado = 'Activo'
    AND CAST(req.fecha_vencimiento AS DATE) = CAST(GETDATE() AS DATE)
    AND usu.correo IS NOT NULL
    AND LTRIM(RTRIM(usu.correo)) <> ''


select * from requerimientos

order by id desc



use SPA

select * from Usuarios where cedula = '1017157038'





	


