-- Nombre: Alejandro Castellano
-- Grupo: Castellano Jhoel
-- Proyecto: Proyecto integrador - Gimnasio - 02_seed.sql
-- Docente: Fabian Aguirre - Base de Datos I

/* =========================================================
   1) socios (8)
   - Luis (3) tiene cedula de Guayas que empieza con 0.
   - Luis no dio correo (NULL): el correo es opcional.
   - Kevin (5) es extranjero y se registra con pasaporte.
   - Sofia (6) recien se inscribio y aun no compra membresia.
   ========================================================= */

INSERT INTO socios (cedula, nombres, apellidos, fecha_nacimiento, correo, fecha_registro)
VALUES
    ('1712345678', 'Carlos Andres', 'Andrade Mena',   '1995-03-14', 'carlos.andrade@gmail.com',  '2026-01-10'),
    ('1723456789', 'Maria Jose',    'Torres Vaca',    '1998-07-22', 'mariajo.torres@hotmail.com', '2026-09-01'),
    ('0912345678', 'Luis Fernando', 'Perez Bravo',    '1990-11-05', NULL,                         '2026-10-15'),
    ('1756789012', 'Ana Lucia',     'Gomez Rivera',   '2001-02-28', 'ana.gomez@outlook.com',      '2026-08-01'),
    ('AB1234567',  'Kevin',         'Morales Ortiz',  '1993-05-19', 'kevin.morales@gmail.com',    '2026-11-02'),
    ('1767890123', 'Sofia Isabel',  'Ruiz Paredes',   '2004-12-10', 'sofia.ruiz@gmail.com',       '2026-12-05'),
    ('1778901234', 'Diego Javier',  'Herrera Silva',  '1987-09-30', 'diego.herrera@yahoo.com',    '2026-03-01'),
    ('1789012345', 'Valeria',       'Castro Moreno',  '1999-04-17', 'vale.castro@gmail.com',      '2026-11-20');


/* =========================================================
   2) planes (5)
   - Estudiantil (5) todavia no lo compra nadie.
   ========================================================= */

INSERT INTO planes (nombre, duracion_dias, precio, descripcion)
VALUES
    ('Mensual',     30,  30.00,  'Acceso libre a maquinas y clases grupales por 30 dias'),
    ('Trimestral',  90,  80.00,  'Tres meses con acceso completo'),
    ('Semestral',   180, 150.00, 'Seis meses con acceso completo'),
    ('Anual',       365, 280.00, 'Un anio con acceso completo y evaluacion fisica'),
    ('Estudiantil', 30,  22.00,  'Plan mensual con carnet estudiantil vigente');


/* =========================================================
   3) entrenadores (4)
   - Paola (4) es nueva y aun no tiene clases asignadas.
   ========================================================= */

INSERT INTO entrenadores (cedula, nombres, apellidos, telefono)
VALUES
    ('1711122233', 'Andres',   'Villacis Proano', '0991112233'),
    ('1722233344', 'Gabriela', 'Salazar Lopez',   '0982223344'),
    ('1733344455', 'Jorge',    'Cevallos Ruiz',   '0973334455'),
    ('1744455566', 'Paola',    'Benitez Vega',    '0964445566');


/* =========================================================
   4) telefonos_socios (12)
   Todo socio tiene al menos un telefono (RN1).
   Carlos, Ana y Diego tienen varios (atributo multivaluado).
   ========================================================= */

INSERT INTO telefonos_socios (socio_id, numero, tipo)
VALUES
    (1, '0991234567', 'Celular'),
    (1, '0987654321', 'Emergencia'),
    (2, '0998765432', 'Celular'),
    (3, '0961234567', 'Celular'),
    (4, '0954321098', 'Celular'),
    (4, '022345678',  'Casa'),
    (4, '0993456789', 'Emergencia'),
    (5, '3001234567', 'Celular'),        -- numero de Colombia
    (6, '0976543210', 'Celular'),
    (7, '0945678901', 'Celular'),
    (7, '0932109876', 'Emergencia'),
    (8, '0923456780', 'Celular');


/* =========================================================
   5) especialidades_entrenadores (8)
   Un entrenador puede tener varias especialidades.
   ========================================================= */

INSERT INTO especialidades_entrenadores (entrenador_id, especialidad)
VALUES
    (1, 'Spinning'),
    (1, 'Crossfit'),
    (2, 'Yoga'),
    (2, 'Pilates'),
    (3, 'Crossfit'),
    (3, 'Funcional'),
    (3, 'Spinning'),
    (4, 'Zumba');


/* =========================================================
   6) membresias (9)
   Vigente = fecha_inicio <= fecha < fecha_inicio + duracion_dias
   - Carlos (1): Mensual pagado a 25.00 (antes del alza, RN4),
     luego renovo con Anual -> varias membresias (RN3).
   - Maria (2): Trimestral vencida el 30-nov y renovo con Mensual.
   - Luis (3): Mensual vencida el 14-nov y NO renovo.
   - Diego (7): Anual pagado a 260.00 (precio anterior, RN4).
   ========================================================= */

INSERT INTO membresias (socio_id, plan_id, fecha_inicio, precio_pagado)
VALUES
    (1, 1, '2026-01-10', 25.00),    -- vencida
    (1, 4, '2026-02-09', 280.00),   -- vigente hasta 2027-02-09
    (2, 2, '2026-09-01', 80.00),    -- vencida (termina 2026-11-30)
    (2, 1, '2026-12-01', 30.00),    -- vigente hasta 2026-12-31
    (3, 1, '2026-10-15', 30.00),    -- vencida (termina 2026-11-14)
    (4, 3, '2026-08-01', 150.00),   -- vigente hasta 2027-01-28
    (5, 2, '2026-11-02', 80.00),    -- vigente hasta 2027-01-31
    (7, 4, '2026-03-01', 260.00),   -- vigente hasta 2027-03-01
    (8, 1, '2026-11-20', 30.00);    -- vigente hasta 2026-12-20


/* =========================================================
   7) clases (6)
   - Hay dos clases de Yoga en dias distintos (por eso id artificial).
   - Crossfit del miercoles tiene capacidad pequena (3).
   ========================================================= */

INSERT INTO clases (nombre, dia_semana, hora_inicio, hora_fin, capacidad, entrenador_id)
VALUES
    ('Spinning', 'Lunes',     '07:00', '08:00', 15, 1),
    ('Yoga',     'Martes',    '18:00', '19:00', 12, 2),
    ('Crossfit', 'Miercoles', '19:00', '20:00', 3,  3),
    ('Yoga',     'Jueves',    '07:00', '08:00', 12, 2),
    ('Spinning', 'Viernes',   '18:00', '19:00', 15, 3),
    ('Crossfit', 'Sabado',    '09:00', '10:00', 10, 1);


/* =========================================================
   8) asistencias (19)
   Cada fecha cae en el dia_semana de su clase y cada socio
   tenia membresia vigente ese dia (RN5).
   - Crossfit 02-dic: 3 asistencias = capacidad llena (RN6).
   - Carlos va a Spinning en dos fechas distintas: permitido;
     lo que no se permite es repetir la misma fecha (RN7).
   - Luis solo asiste antes de que venza su membresia.
   ========================================================= */

INSERT INTO asistencias (socio_id, clase_id, fecha, hora_entrada)
VALUES
    -- Spinning lunes 09-nov
    (3, 1, '2026-11-09', '06:55'),
    (1, 1, '2026-11-09', '06:58'),
    (5, 1, '2026-11-09', '07:03'),
    -- Yoga jueves 12-nov
    (3, 4, '2026-11-12', '06:50'),
    (4, 4, '2026-11-12', '07:00'),
    -- Yoga martes 24-nov
    (4, 2, '2026-11-24', '17:55'),
    (2, 2, '2026-11-24', '17:58'),
    (8, 2, '2026-11-24', '18:05'),
    -- Spinning viernes 27-nov
    (7, 5, '2026-11-27', '17:50'),
    (5, 5, '2026-11-27', '18:02'),
    -- Crossfit sabado 28-nov
    (1, 6, '2026-11-28', '08:55'),
    (4, 6, '2026-11-28', '09:00'),
    (7, 6, '2026-11-28', '09:04'),
    -- Crossfit miercoles 02-dic (capacidad 3: clase llena)
    (1, 3, '2026-12-02', '18:52'),
    (2, 3, '2026-12-02', '18:57'),
    (7, 3, '2026-12-02', '19:01'),
    -- Spinning lunes 07-dic
    (1, 1, '2026-12-07', '06:54'),
    (5, 1, '2026-12-07', '06:59'),
    (8, 1, '2026-12-07', '07:05');

	