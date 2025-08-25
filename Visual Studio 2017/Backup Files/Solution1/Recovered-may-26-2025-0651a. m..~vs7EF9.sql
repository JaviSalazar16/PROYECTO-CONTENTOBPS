select * from subModules
SELECT *FROM Modules

INSERT INTO  modules([name],statusModule, icon, [order]) VALUES ('Matriz', '1', 'fa-solid fa-triangle-exclamation', '7')

INSERT INTO  subModules ([name],statusSubModule, [order], module_id) VALUES ('Aprobacion', '1', '1', '7')

INSERT INTO subModules ([name],statusSubModule, [order], module_id) VALUES ('Añadir_Riesgo', '1', '2', '7')

INSERT INTO subModules ([name],statusSubModule, [order], module_id) VALUES ('Matriz', '1', '3', '7')

update subModules set [name] = 'Aprobacion' where id = 7


-- Tabla: Tb_Riesgos
CREATE TABLE Tb_Riesgos (
    id INT IDENTITY (1,1) PRIMARY KEY,
    nombre_riesgo VARCHAR(255) NOT NULL,
    descripcion_riesgos TEXT,
	aprobacion VARCHAR (50),
    fecha_creacion DATE NOT NULL,
    estado INT NOT NULL,
	motivo_rechazo VARCHAR (250)
);



INSERT INTO Tb_Riesgos VALUES ('Perdida', 'Informacion', 'Aprobado', GETDATE(), '0', '' )

select*from Tb_Riesgos

-- Tabla: Tb_Amenazas
CREATE TABLE Tb_Amenazas (
    id INT IDENTITY (1,1) PRIMARY KEY,
    nombre_amenaza VARCHAR(255) NOT NULL,
    descripcion_amenazas TEXT,
	aprobacion VARCHAR (50),
    fecha_creacion DATE NOT NULL,
    estado INT NOT NULL,
	motivo_rechazo VARCHAR (250)
);

INSERT INTO Tb_Amenazas VALUES ('Perdida', 'Informacion', 'Aprobado', GETDATE(), '0', '' )

-- Tabla: Tb_Causas
CREATE TABLE Tb_Causas (
    id INT IDENTITY (1,1) PRIMARY KEY,
    nombre_causa VARCHAR(255) NOT NULL,
    descripcion_causas TEXT,
	aprobacion VARCHAR (50),
    fecha_creacion DATE NOT NULL,
    estado INT NOT NULL,
	motivo_rechazo VARCHAR (250)
);

INSERT INTO Tb_Causas VALUES ('Perdida', 'Informacion', 'Aprobado', GETDATE(), '0', '' )


-- Tabla: Tb_Pendientes
CREATE TABLE Tb_Pendientes (
	id INT IDENTITY (1,1) PRIMARY KEY,
	nombre_pendiente VARCHAR (255) NOT NULL,
	descripcion_pendiente TEXT,
	aprobacion VARCHAR (50),
	fecha_creacion DATE NOT NULL,
	estado INT NOT NULL,
	motivo_rechazo VARCHAR (250)
);
ALTER TABLE Tb_Pendientes RENAME COLUMN	
INSERT INTO Tb_Pendientes VALUES ('Pendientes','Lista de pendientes','Aprobado',GETDATE(),'0','')


Select *From Tb_Pendientes


SELECT 
        nombre_riesgo, 
        descripcion_riesgos, 
        aprobacion, 
         cast(fecha_creacion as varchar(10)) as [Fecha Creacion],
        estado 
        FROM Tb_Riesgos

		
		update Tb_Riesgos set estado=0



	SELECT 
        id,
        nombre_riesgo, 
        descripcion_riesgos, 
        aprobacion, 
        cast(fecha_creacion as varchar(10)) as [Fecha Creacion],
        estado
        FROM Tb_Riesgos 


--select concat(cast(fecha_creacion as date),' ',cast(fecha_creacion as time(0))) as fecha_creacion from  Tb_Riesgos

 --SELECT  
        --nombre_causa, 
        --descripcion_causas, 
        --aprobacion, 
        --fecha_creacion, 
        --estado 
        --FROM Tb_Causas


		SELECT id,Codigo_CC,Nombre_CC  FROM Mutatio.dbo.tb_cc WHERE estado = 1


 --SELECT 
        --nombre_riesgo, 
        --descripcion_riesgos, 
        --aprobacion, 
        --CONVERT(varchar, Fecha_Creacion, 23) AS [Fecha creacion],
        --estado 
        --FROM Tb_Riesgos


		select * from Mutatio.dbo.tb_cc


		SELECT *
FROM Tb_Riesgos a
CROSS JOIN Tb_Amenazas b
CROSS JOIN Tb_Causas c
WHERE a.estado = 0 AND b.estado = 0 AND c.estado = 0;
	 
	 UPDATE Tb_Riesgos SET aprobacion = 1 WHERE id = 1

	 select * from Tb_Riesgos