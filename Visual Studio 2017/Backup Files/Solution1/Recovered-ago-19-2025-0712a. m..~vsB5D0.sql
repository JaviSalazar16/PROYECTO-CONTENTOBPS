SELECT distinct a.id as idGuia, a.name as NombreGuia, c.fecha_registro, 
    case when a.estado = 1 then 'Disponible' when a.estado = 2 then 'Asignado' ELSE 'Inactiva' END as estado
    FROM tb_guias a
    join tb_historico b on a.id = b.id_guia
    join tb_historico c on b.fecha_registro = c.fecha_registro
    order by a.id asc;




	



	DECLARE @fecha_ini varchar(25)
        DECLARE @fecha_fin varchar(25)
        
        SET @fecha_ini = '2025-01-22'
        SET @fecha_fin = CAST(GETDATE() AS date)
        

	SELECT DISTINCT a.id AS idGuia, a.name AS NombreGuia, b.fecha_registro,
    CASE WHEN a.estado = 1 THEN 'Disponible' WHEN a.estado = 2 THEN 'Asignado' ELSE 'Inactiva' END AS estado
    FROM tb_guias a
    JOIN tb_historico b ON a.id = b.id_guia
    WHERE CAST(b.fecha_registro AS date) BETWEEN @fecha_ini AND @fecha_fin ORDER BY a.id DESC;





        SELECT DISTINCT a.id AS idGuia, a.name AS NombreGuia, b.fecha_registro,
        CASE WHEN a.estado = 1 THEN 'Disponible' WHEN a.estado = 2 THEN 'Asignado' ELSE 'Inactiva' END AS estado
        FROM tb_guias a
        JOIN tb_historico b ON a.id = b.id_guia
        WHERE CAST(b.fecha_registro AS date) BETWEEN '2025-01-22' AND CAST(GETDATE() AS date)
        ORDER BY a.id DESC;



select * from tb_guias order by id desc;
select * from tb_historico order by id desc;
select * from tb_historico where cast(fecha_registro as date) = '2024-12-20';


SELECT DISTINCT a.id AS idGuia, a.name AS NombreGuia, b.fecha_registro,
        CASE WHEN a.estado = 1 THEN 'Disponible' WHEN a.estado = 2 THEN 'Asignado' ELSE 'Inactiva' END AS estado
        FROM tb_guias a
        JOIN tb_historico b ON a.id = b.id_guia
        WHERE CAST(b.fecha_registro AS date) BETWEEN '2024-12-20' AND CAST(GETDATE() AS date)
        ORDER BY a.id DESC;

