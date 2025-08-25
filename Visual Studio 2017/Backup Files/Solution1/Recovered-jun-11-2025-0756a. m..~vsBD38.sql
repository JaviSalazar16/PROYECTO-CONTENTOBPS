create table Matriz(
id INT IDENTITY (1,1) PRIMARY KEY
nombre_matriz VARCHAR(255),
fecha_creacion DATE NOT NULL,
estado INT NOT NULL,
usuario_creador INT NOT NULL

);

CREATE TABLE matriz_riesgo (
    id INT IDENTITY(1,1) PRIMARY KEY,
    id_riesgo INT NOT NULL,
    id_amenaza INT NOT NULL,
    id_causa INT NOT NULL,
    estado INT NOT NULL,
    aprobacion VARCHAR(50),
    motivo_rechazo VARCHAR(250),
    fecha_creacion DATE NOT NULL,
    usuario_creador INT
);

SELECT r.nombre_riesgo, a.nombre_riesgo AS nombre_amenaza, c.nombre_riesgo AS nombre_causa
FROM matriz_riesgo m
JOIN riesgos r ON r.id = m.id_riesgo
JOIN amenazas a ON a.id = m.id_amenaza
JOIN causas c ON c.id = m.id_causa;


