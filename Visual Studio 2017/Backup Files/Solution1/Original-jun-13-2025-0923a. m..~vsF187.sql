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

use spa
SELECT 
    usu.correo
FROM usuarios usu
JOIN requerimientos req ON req.responsable = usu.cedula
WHERE 
    usu.estado = 'Activo'
    AND CAST(req.fecha_vencimiento AS DATE) = CAST(GETDATE() AS DATE)

SELECT 
    usu.correo,
	req.responsable,
	req.id
FROM usuarios usu
JOIN requerimientos req ON req.responsable = usu.cedula
WHERE 
    usu.estado = 'Activo'
    AND CAST(req.fecha_vencimiento AS DATE) = CAST(GETDATE() AS DATE)
    AND usu.correo IS NOT NULL
    AND LTRIM(RTRIM(usu.correo)) <> ''


	update requerimientos set fecha_vencimiento='2025-06-12 17:00:00.000' where id in (116653)

select * from requerimientos where responsable=1152223703

order by id desc



use SPA

select * from Usuarios where cedula = '1017157038'





	


