select * from subModules
SELECT *FROM Modules

INSERT INTO  modules([name],statusModule, icon, [order]) VALUES ('Matriz', '1', 'fa-solid fa-triangle-exclamation', '7')

INSERT INTO  subModules ([name],statusSubModule, [order], module_id) VALUES ('Aprobacion', '1', '1', '7')

INSERT INTO subModules ([name],statusSubModule, [order], module_id) VALUES ('Añadir_Riesgo', '1', '2', '7')

INSERT INTO subModules ([name],statusSubModule, [order], module_id) VALUES ('Matriz', '1', '3', '7')

update subModules set [name] = 'Referencias' where id = 7

Create table Riesgos (nombre varchar (50), descripcion varchar (50), fechaDC int, estado int) 
Create table Amenazas (nombre varchar (50), descripcion varchar (50), fechaDC int, estado int)
Create table Causas (nombre varchar (50), descripcion varchar (50), fechaDC int, estado int)