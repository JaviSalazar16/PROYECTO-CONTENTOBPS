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
	update Usuarios set correo='mcorrea@contentobps.com' where cedula in (98524699)

	98524699
select * from requerimientos 
order by id desc

select * from requerimientos where id=119136

use SPA

select * from Usuarios where cedula = '98524699'

select top 10* from Tb_Logs_Consumo
order by id desc
select top 10* from logs_spa
order by id desc




	


