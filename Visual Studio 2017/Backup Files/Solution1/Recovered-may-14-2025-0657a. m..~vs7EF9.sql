select * from subModules
SELECT *FROM Modules

INSERT INTO  modules([name],statusModule, icon, [order]) VALUES ('Matriz', '1', 'fa-solid fa-triangle-exclamation', '7')

INSERT INTO  subModules ([name],statusSubModule, [order], module_id) VALUES ('Riesgos', '1', '1', '7')

INSERT INTO subModules ([name],statusSubModule, [order], module_id) VALUES ('Añadir_Riesgo', '1', '2', '7')

INSERT INTO subModules ([name],statusSubModule, [order], module_id) VALUES ('Validaciones', '1', '3', '7')

update subModules set statusSubModule = 0 where id = 12 