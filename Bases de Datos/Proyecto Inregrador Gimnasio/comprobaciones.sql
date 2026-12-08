-- Lista las PK, FK y UNIQUE de cada tabla (una sola tabla del catalogo, sin JOIN)
SELECT table_name, constraint_type, constraint_name
FROM information_schema.table_constraints
WHERE table_schema = 'public'
  AND constraint_type IN ('PRIMARY KEY', 'FOREIGN KEY', 'UNIQUE')
ORDER BY table_name, constraint_type, constraint_name;


-- Cuenta las filas de cada tabla (una tabla por SELECT, sin JOIN)
SELECT COUNT(*) FROM socios;                        -- 8
SELECT COUNT(*) FROM planes;                        -- 5
SELECT COUNT(*) FROM entrenadores;                  -- 4
SELECT COUNT(*) FROM telefonos_socios;              -- 12
SELECT COUNT(*) FROM especialidades_entrenadores;   -- 8
SELECT COUNT(*) FROM membresias;                    -- 9
SELECT COUNT(*) FROM clases;                        -- 6
SELECT COUNT(*) FROM asistencias;                   -- 19

-- Prueba FK: el socio 99 no existe -> error de llave foranea
INSERT INTO asistencias (socio_id, clase_id, fecha, hora_entrada)
VALUES (99, 1, '2026-12-07', '07:00');

-- Prueba RN7: Carlos ya tiene asistencia a Spinning el 07-dic -> error de llave duplicada
INSERT INTO asistencias (socio_id, clase_id, fecha, hora_entrada)
VALUES (1, 1, '2026-12-07', '07:10');