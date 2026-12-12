-- Poblado de tablas

-- Áreas
INSERT INTO Areas (areaId, nombre, nTrabajadoresNecesarios) VALUES
	(1, 'Cocina', 2),
	(2, 'Maternal', 2),
	(3, 'Infantil', 1),
	(4, 'Traumatología', 2);

-- Grados
INSERT INTO Grados (gradoId, numero, duracion) VALUES
	(1, 1, 5),
	(2, 2, 3),
	(3, 0, 1);

-- Festivos
INSERT INTO Festivos (festivoId, nombre, dia) VALUES
	(1, 'Año Nuevo', '2026-01-01'),
	(2, 'Día de Andalucía', '2026-02-28'),
	(3, 'Viernes Santo', '2026-04-03'),
	(4, 'Asunción de la Virgen', '2026-08-15'),
	(5, 'Navidad', '2026-12-25');

-- Trabajadores
INSERT INTO Trabajadores (trabajadorId, nombre, apellidos, dni, tipoTrabajador, nPermisosDisfrutados, nPermisosPendientes) VALUES
	(1, 'Manuel', 'López López', '11111111A', 'fijo', 0, 14),
	(2, 'Daniel', 'Márquez Gómez', '22222222B', 'refuerzo', 0, 14),
	(3, 'Celia', 'Pineda Gázquez', '33333333C', 'sustituto', 0, 14),
	(4, 'Carmen', 'García Trujillo', '44444444D', 'sustituto', 1, 13),
	(5, 'José Antonio', 'Morante Pérez', '55555555E', 'fijo', 5, 9),
	(6, 'Lucía', 'Fernández Ruiz', '66666666F', 'fijo', 0, 14),
	(7, 'Antonio', 'Sánchez Moreno', '77777777G', 'fijo', 0, 14),
	(8, 'Isabel', 'Torres Navarro', '88888888H', 'temporal', 0, 14);

-- Contratos (Carmen tiene dos)
INSERT INTO Contratos (fechaInicio, fechaFin, trabajadorId) VALUES
	('2015-03-01', NULL, 1),
	('2020-09-01', NULL, 2),
	('2026-04-01', '2026-04-30', 3),
	('2025-07-01', '2025-07-31', 4),
	('2026-07-01', '2026-07-31', 4),
	('2010-01-15', NULL, 5),
	('2018-05-01', NULL, 6),
	('2012-11-01', NULL, 7),
	('2026-03-01', '2026-09-30', 8);

-- Uniformes
INSERT INTO Uniformes (talla, tipoUniforme, trabajadorId) VALUES
	('M', 'polo', 1),
	('M', 'polo', 4),
	('M', 'chaleco', 4),
	('M', 'polo', 5),
	('L', 'casaca', 6),
	('S', 'pantalon', 8);

-- Situaciones
INSERT INTO Situaciones (situacionId, fechaInicio) VALUES
	(1, '2026-04-03'),
	(2, '2026-04-03'),
	(3, '2026-04-03'),
	(4, '2026-04-03'),
	(5, '2026-04-03'),
	(6, '2026-04-02'),
	(7, '2026-04-03'),
	(8, '2026-04-10'),
	(9, '2026-04-20'),
	(10, '2026-05-20'),
	(11, '2026-08-15'),
	(12, '2026-10-26'),
	(13, '2026-11-10'),
	(14, '2026-11-11'),
	(15, '2025-07-01'),
	(16, '2026-09-01'),
	(17, '2026-04-15'),
	(18, '2026-12-24'),
	(19, '2027-08-01'),
	(20, '2026-12-31'),
	(21, '2026-04-03');

-- Trabajos (los del 3 de abril y el 15 de agosto son festivos trabajados)
INSERT INTO Trabajos (situacionId, festivoId) VALUES
	(1, 3),
	(2, 3),
	(3, 3),
	(4, 3),
	(5, 3),
	(6, NULL),
	(11, 4);

-- Descansos, faltas y licencias
INSERT INTO Descansos (situacionId) VALUES (7);
INSERT INTO Faltas (situacionId) VALUES (8);
INSERT INTO Licencias (situacionId, motivo, gradoId) VALUES
	(9, 'Hospitalización de un abuelo', 2),
	(14, 'Intervención quirúrgica de un familiar', 1);

-- Solicitables
INSERT INTO Solicitables (situacionId) VALUES
	(10), (12), (13), (15), (16), (17), (18), (19), (20), (21);

-- Permisos, bajas y vacaciones
INSERT INTO Permisos (situacionId, festivoId) VALUES
	(10, 1),
	(13, 2),
	(18, 5),
	(20, 5),
	(21, 1);

INSERT INTO Bajas (situacionId, duracion) VALUES
	(12, 10),
	(17, NULL);

INSERT INTO Vacaciones (situacionId, mes) VALUES
	(15, 'julio'),
	(16, 'septiembre'),
	(19, 'agosto');

-- Solicitudes
INSERT INTO Solicitudes (diaSolicitado, estadoSolicitud, diaDisfrutado, motivoSolicitud, situacionId, trabajadorId) VALUES
	('2026-05-01', 'aceptado', '2026-05-20', 'Cumpleaños de su hijo', 10, 5),
	('2026-10-26', 'aceptado', NULL, 'Accidente laboral', 12, 5),
	('2026-10-01', 'aceptado', '2026-11-10', 'Asuntos propios', 13, 5),
	('2025-03-01', 'aceptado', NULL, 'Vacaciones', 15, 1),
	('2026-03-01', 'aceptado', NULL, 'Vacaciones', 16, 6),
	('2026-04-15', 'aceptado', NULL, 'Consulta médica', 17, 6),
	('2026-12-01', 'pendiente', NULL, 'Nochebuena con la familia', 18, 8),
	('2026-11-15', 'pendiente', NULL, 'Cambio de vacaciones', 19, 7),
	('2026-12-02', 'rechazado', NULL, 'Viaje', 20, 6),
	('2026-03-20', 'aceptado', '2026-04-03', 'Asuntos propios', 21, 4);

-- Trabajadores con descansos, faltas y licencias
INSERT INTO TrabajadoresDescansos (trabajadorId, situacionId) VALUES (8, 7);
INSERT INTO TrabajadoresFaltas (trabajadorId, situacionId) VALUES (8, 8);
INSERT INTO TrabajadoresLicencias (trabajadorId, situacionId) VALUES
	(7, 9),
	(5, 14);

-- Áreas de cada trabajo
INSERT INTO TrabajosAreas (situacionId, areaId) VALUES
	(1, 2),
	(2, 2),
	(3, 2),
	(4, 1),
	(5, 1),
	(6, 1),
	(11, 4);

-- Fichajes
INSERT INTO Tarjetas (fechaEntrada, fechaSalida, horaEntrada, horaSalida, situacionId, trabajadorId, areaId) VALUES
	('2026-04-03', '2026-04-04', '22:00', '08:00', 1, 1, 2),
	('2026-04-03', '2026-04-04', '22:00', '08:00', 2, 2, 2),
	('2026-04-03', '2026-04-04', '22:00', '08:00', 3, 3, 2),
	('2026-04-03', '2026-04-04', '22:00', '08:00', 4, 6, 1),
	('2026-04-03', '2026-04-04', '22:00', '06:30', 5, 7, 1),
	('2026-04-02', '2026-04-03', '22:00', '08:00', 6, 1, 1),
	('2026-08-15', '2026-08-16', '22:00', '08:00', 11, 5, 4);