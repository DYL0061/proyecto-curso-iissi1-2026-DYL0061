-- ============================================================================
-- 1. CONSULTAS DE REQUISITOS FUNCIONALES
-- ============================================================================

-- RF.01: Situación de toda la plantilla en una fecha concreta (ej. '2026-04-03')
SELECT t.trabajadorId,
       t.nombre,
       t.apellidos,
       t.tipoTrabajador,
       fSituacionTrabajadorDia(t.trabajadorId, '2026-04-03') AS situacion
FROM Trabajadores t
ORDER BY t.apellidos, t.nombre;

-- RF.02: Trabajadores disponibles (ni ausentes ni en descanso ni trabajando) en una fecha
SELECT t.trabajadorId,
       t.nombre,
       t.apellidos,
       t.tipoTrabajador
FROM Trabajadores t
WHERE fSituacionTrabajadorDia(t.trabajadorId, '2026-04-03') = 'libre'
ORDER BY t.apellidos, t.nombre;

-- RF.03: Asignación por área y noche (incluyendo refuerzo diferenciado)
SELECT a.nombre AS area,
       s.fechaInicio,
       trb.trabajadorId,
       trb.nombre,
       trb.apellidos,
       trb.tipoTrabajador,
       CASE WHEN trb.tipoTrabajador = 'refuerzo' THEN 'Sí' ELSE 'No' END AS esRefuerzo,
       tar.fechaEntrada,
       tar.horaEntrada,
       tar.fechaSalida,
       tar.horaSalida
FROM Tarjetas tar
JOIN Trabajos tr ON tr.situacionId = tar.situacionId
JOIN Situaciones s ON s.situacionId = tr.situacionId
JOIN Areas a ON a.areaId = tar.areaId
JOIN Trabajadores trb ON trb.trabajadorId = tar.trabajadorId
WHERE s.fechaInicio = '2026-04-03'
ORDER BY a.nombre, trb.apellidos;

-- RF.04: Áreas sin cubrir en una noche concreta (RN.02)
SELECT a.areaId,
       a.nombre AS area,
       a.nTrabajadoresNecesarios,
       COUNT(tar.tarjetaId) AS asignados,
       (a.nTrabajadoresNecesarios - COUNT(tar.tarjetaId)) AS huecosSinCubrir
FROM Areas a
LEFT JOIN Tarjetas tar ON tar.areaId = a.areaId
LEFT JOIN Situaciones s ON s.situacionId = tar.situacionId AND s.fechaInicio = '2026-04-03'
GROUP BY a.areaId, a.nombre, a.nTrabajadoresNecesarios
HAVING COUNT(tar.tarjetaId) < a.nTrabajadoresNecesarios;

-- RF.07: Solicitudes pendientes
SELECT sol.solicitudId,
       t.nombre,
       t.apellidos,
       fTipoSituacion(sol.situacionId) AS tipoSolicitud,
       sol.diaSolicitado,
       s.fechaInicio AS fechaSituacion,
       sol.motivoSolicitud
FROM Solicitudes sol
JOIN Trabajadores t ON t.trabajadorId = sol.trabajadorId
JOIN Situaciones s ON s.situacionId = sol.situacionId
WHERE sol.estadoSolicitud = 'pendiente'
ORDER BY sol.diaSolicitado;

-- RF.10: Faltas en un periodo (RN.11)
SELECT t.trabajadorId,
       t.nombre,
       t.apellidos,
       s.fechaInicio,
       fCodigoEstadillo('falta') AS codigoEstadillo
FROM TrabajadoresFaltas tf
JOIN Trabajadores t ON t.trabajadorId = tf.trabajadorId
JOIN Situaciones s ON s.situacionId = tf.situacionId
WHERE s.fechaInicio BETWEEN '2026-01-01' AND '2026-12-31'
ORDER BY s.fechaInicio, t.apellidos;

-- RF.11: Uniformes asignados por tipo de prenda y talla
SELECT u.tipoUniforme,
       u.talla,
       COUNT(*) AS cantidadAsignada
FROM Uniformes u
WHERE u.trabajadorId IS NOT NULL
GROUP BY u.tipoUniforme, u.talla
ORDER BY u.tipoUniforme, u.talla;

-- RF.13: Festivos trabajados por cada trabajador en un año
SELECT t.trabajadorId,
       t.nombre,
       t.apellidos,
       f.dia AS fechaFestivo,
       f.nombre AS festivo
FROM Tarjetas tar
JOIN Trabajos tr ON tr.situacionId = tar.situacionId
JOIN Festivos f ON f.festivoId = tr.festivoId
JOIN Trabajadores t ON t.trabajadorId = tar.trabajadorId
WHERE YEAR(f.dia) = 2026
ORDER BY t.apellidos, f.dia;

-- Cursor
DELIMITER //

CREATE OR REPLACE PROCEDURE pRotarVacacionesAnio (
	IN pAnio INT
)
BEGIN
	DECLARE vDone INT DEFAULT 0;
	DECLARE vTrabajadorId INT;
	DECLARE vSitId INT;

	DECLARE curTrabajadores CURSOR FOR
		SELECT trabajadorId FROM Trabajadores;

	DECLARE CONTINUE HANDLER FOR NOT FOUND SET vDone = 1;

	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		RESIGNAL;
	END;

	OPEN curTrabajadores;

	bucle_trabajadores: LOOP
		FETCH curTrabajadores INTO vTrabajadorId;
		IF vDone = 1 THEN
			LEAVE bucle_trabajadores;
		END IF;

		-- Si ya tiene vacaciones aceptadas ese año, se salta; si no, se asignan según RN.06
		IF NOT EXISTS (
			SELECT 1
			FROM Solicitudes sol
			JOIN Vacaciones v ON v.situacionId = sol.situacionId
			JOIN Situaciones s ON s.situacionId = sol.situacionId
			WHERE sol.trabajadorId = vTrabajadorId
			  AND sol.estadoSolicitud = 'aceptado'
			  AND YEAR(s.fechaInicio) = pAnio
		) THEN
			CALL pAsignarVacacionesRotativas(vTrabajadorId, pAnio, vSitId);
		END IF;
	END LOOP bucle_trabajadores;

	CLOSE curTrabajadores;
END //

DELIMITER ;

