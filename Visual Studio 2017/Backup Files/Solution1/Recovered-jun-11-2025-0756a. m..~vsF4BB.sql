create table Tb_Ubicacion (
id INT IDENTITY (1,1) PRIMARY KEY,
nombre_ubicacion VARCHAR(255)NOT NULL,
fecha_creacion DATE NOT NULL,
usuario_creador INT NOT NULL,
estado INT NOT NULL);

INSERT INTO Tb_Ubicacion (nombre_ubicacion, fecha_creacion, usuario_creador, estado) 
VALUES ('UBICACION PRUEBA', '03/06/2025', '2754083', '1');



select*from Tb_Ubicacion
select*from Tb_Uen