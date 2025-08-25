select * from subModules
SELECT *FROM Modules

INSERT INTO  modules([name],statusModule, icon, [order]) VALUES ('Matriz', '1', 'fa-solid fa-triangle-exclamation', '7')

INSERT INTO  subModules ([name],statusSubModule, [order], module_id) VALUES ('Aprobacion', '1', '1', '7')

INSERT INTO subModules ([name],statusSubModule, [order], module_id) VALUES ('Añadir_Riesgo', '1', '2', '7')

INSERT INTO subModules ([name],statusSubModule, [order], module_id) VALUES ('Matriz', '1', '3', '7')

update subModules set [name] = 'Referencias' where id = 7

-- Tabla: Tb_Riesgos
CREATE TABLE Tb_Riesgos (
    id INT IDENTITY (1,1) PRIMARY KEY,
    nombre_riesgo VARCHAR(255) NOT NULL,
    descripcion_riesgos TEXT,
	aprobacion VARCHAR (50),
    fecha_creacion DATE NOT NULL,
    estado INT NOT NULL
);

INSERT INTO Tb_Riesgos VALUES ('Perdida', 'Informacion', 'Aprobado', GETDATE(), '0' )


-- Tabla: Tb_Amenazas
CREATE TABLE Tb_Amenazas (
    id INT IDENTITY (1,1) PRIMARY KEY,
    nombre_amenaza VARCHAR(255) NOT NULL,
    descripcion_amenazas TEXT,
	aprobacion VARCHAR (50),
    fecha_creacion DATE NOT NULL,
    estado INT NOT NULL
);
INSERT INTO Tb_Amenazas VALUES ('Perdida', 'Informacion', 'Aprobado', GETDATE(), '0' )

-- Tabla: Tb_Causas
CREATE TABLE Tb_Causas (
    id INT IDENTITY (1,1) PRIMARY KEY,
    nombre_causa VARCHAR(255) NOT NULL,
    descripcion_causas TEXT,
	aprobacion VARCHAR (50),
    fecha_creacion DATE NOT NULL,
    estado INT NOT NULL
);

INSERT INTO Tb_Causas VALUES ('Perdida', 'Informacion', 'Aprobado', GETDATE(), '0' )


Select *From Tb_Riesgos, Tb_Amenazas, Tb_Causas

