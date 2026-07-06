CREATE DATABASE colegio;

USE colegio;

CREATE TABLE IF NOT EXISTS notas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    estudiante_id INT NOT NULL,
    asignatura VARCHAR(100) NOT NULL,
    nota DECIMAL(3,1) NOT NULL
);

SELECT * FROM notas;

DELIMITER $$

CREATE FUNCTION ClasificarDesempeño(p_estudiante_id INT)
RETURNS VARCHAR(20)
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_promedio DECIMAL(5,2);
    DECLARE v_clasificacion VARCHAR(20);

    -- Calcular el promedio de notas del estudiante
    SELECT AVG(nota) INTO v_promedio
    FROM notas
    WHERE estudiante_id = p_estudiante_id;

    -- Si el estudiante no tiene notas registradas
    IF v_promedio IS NULL THEN
        SET v_clasificacion = 'Sin registros';
    ELSEIF v_promedio < 3.0 THEN
        SET v_clasificacion = 'Bajo';
    ELSEIF v_promedio <= 4.0 THEN
        SET v_clasificacion = 'Aceptable';
    ELSE
        SET v_clasificacion = 'Sobresaliente';
    END IF;

    RETURN v_clasificacion;
END$$

DELIMITER ;

SELECT 
    estudiante_id,
    ClasificarDesempeño(estudiante_id) AS clasificacion
FROM notas
GROUP BY estudiante_id;

-- Datos de prueba
INSERT INTO notas (estudiante_id, asignatura, nota) VALUES
(1, 'Matemáticas', 2.5),
(1, 'Física', 2.0),       
(2, 'Matemáticas', 3.5),
(2, 'Física', 3.8),       
(3, 'Matemáticas', 4.5),
(3, 'Física', 4.8);     

SELECT id, estudiante_id, ClasificarDesempeño(id, estudiante_id)  AS clasificacion
FROM notas
GROUP BY estudiante_id;