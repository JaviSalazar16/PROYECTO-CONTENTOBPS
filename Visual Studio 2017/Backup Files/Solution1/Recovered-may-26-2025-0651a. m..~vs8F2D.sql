-- Tabla: Tb_Pendientes
CREATE TABLE Tb_Pendientes (
    id INT IDENTITY (1,1) PRIMARY KEY,
    nombre_pendientes VARCHAR(255) NOT NULL,
    descripcion_pendientes TEXT,
	aprobacion VARCHAR (50),
    fecha_creacion DATETIME NOT NULL,
    estado INT NOT NULL,
	motivo_rechazo VARCHAR (250)
);

INSERT INTO Tb_Pendientes VALUES ('Perdida', 'Informacion', 'Aprobado', GETDATE(), '0', '' )

drop table Tb_Pendientes
Select *From Tb_Pendientes


SELECT 
    nombre_pendientes, 
    descripcion_pendientes, 
    aprobacion, 
    CONVERT(varchar, fecha_creacion, 103) + ' ' + FORMAT(fecha_creacion, 'hh:mm tt') AS fecha_hora,
    estado 
FROM Tb_Pendientes;

--SELECT 
       -- nombre_pendientes, 
       -- descripcion_pendientes, 
        --aprobacion varchar(50), 
        -- cast(fecha_creacion as date),' ',cast(fecha_creacion as time(0))) as fecha_creacion,
        --estado 
        --FROM Tb_Pendientes

		--SELECT 
    --nombre_pendientes, 
    --descripcion_pendientes, 
    --aprobacion, 
    --CAST(fecha_creacion AS DATE) AS fecha,
    --FORMAT(fecha_creacion, 'hh:mm tt') AS hora, -- Formato 12h con AM/PM
    --estado 
--FROM Tb_Pendientes;


