--Consultas

-- RF.01 Consultar la situación diaria de la plantilla
SELECT t.trabajadorId,
       t.nombre,
       t.apellidos,
       fSituacionTrabajadorDia(t.trabajadorId, '2026-04-03') AS situacion
FROM Trabajadores t
ORDER BY t.apellidos, t.nombre;

-- RF.02 Trabajadores disponibles en una fecha 
SELECT t.trabajadorId,
       t.nombre,
       t.apellidos,
FROM Trabajadores t
WHERE fSituacionTrabajadorDia(t.trabajadorId, '2026-04-03') = 'libre'
ORDER BY t.apellidos, t.nombre;

-- RF.03 Asignación de área al trabajador
SELECT a.nombre AS area,
       s.fechaInicio,
       trb.trabajadorId,
       trb.nombre,
       trb.apellidos,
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

-- RF.04: Listar los puestos sin cubrir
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

-- R.F.05. Consultar día concreto
SELECT t.trabajadorId,
       t.nombre,
       t.apellidos,
       fSituacionTrabajadorDia(t.trabajadorId, '2026-04-03') AS situacion,
       a.nombre AS area,
       CASE WHEN f.festivoId IS NULL THEN 'No' ELSE CONCAT('Sí: ', f.nombre) END AS festivo
FROM Trabajadores t
LEFT JOIN (Tarjetas tar
           JOIN Situaciones s ON s.situacionId = tar.situacionId
                             AND s.fechaInicio = '2026-04-03')
       ON tar.trabajadorId = t.trabajadorId
LEFT JOIN Areas a ON a.areaId = tar.areaId
LEFT JOIN Festivos f ON f.dia = '2026-04-03'
ORDER BY t.apellidos, t.nombre


-- R.F.06. Consultar la ficha y los permisos pendientes de un trabajador
SELECT t.trabajadorId,
       t.nombre,
       t.apellidos,
       t.dni,
       t.telefono,
       t.fechaIngreso,
       t.nPermisosDisfrutados AS permisosDisfrutados,
       t.nPermisosPendientes AS permisosPendientes,
       (SELECT COUNT(*)
        FROM Solicitudes sol
        JOIN Permisos p ON p.situacionId = sol.situacionId
        WHERE sol.trabajadorId = t.trabajadorId
          AND sol.estadoSolicitud = 'pendiente') AS permisosSolicitadosPendientes
FROM Trabajadores t
WHERE t.trabajadorId = 1;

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

-- R.F.08. Consultar el cuadrante de vacaciones y los sustitutos necesarios
SELECT v.mes,
       GROUP_CONCAT(CONCAT(v.nombre, ' ', v.apellidos) ORDER BY v.apellidos SEPARATOR ', ') AS trabajadoresDeVacaciones,
       COUNT(*) AS sustitutosNecesarios
FROM (SELECT t.nombre,t.apellidos,fMesVacaciones(t.trabajadorId, 2026) AS mes
FROM Trabajadores t) v
GROUP BY v.mes
ORDER BY FIELD(v.mes, 'julio', 'agosto', 'septiembre');

-- R.F.09. Consultar los fichajes y las horas de un trabajador
SELECT tar.tarjetaId,
       a.nombre AS area,
       tar.fechaEntrada,
       tar.horaEntrada,
       tar.fechaSalida,
       tar.horaSalida,
       ROUND(TIMESTAMPDIFF(MINUTE, TIMESTAMP(tar.fechaEntrada, tar.horaEntrada),
                                   TIMESTAMP(tar.fechaSalida, tar.horaSalida)) / 60, 2) AS horas,
       ROUND(SUM(TIMESTAMPDIFF(MINUTE, TIMESTAMP(tar.fechaEntrada, tar.horaEntrada),
                                       TIMESTAMP(tar.fechaSalida, tar.horaSalida)))
             OVER (ORDER BY tar.fechaEntrada, tar.tarjetaId) / 60, 2) AS horasAcumuladas,
       fHorasTrabajadas(tar.trabajadorId, '2026-01-01', '2026-12-31') AS totalHorasPeriodo
FROM Tarjetas tar
JOIN Areas a ON a.areaId = tar.areaId
WHERE tar.trabajadorId = 1
  AND tar.fechaEntrada BETWEEN '2026-01-01' AND '2026-12-31'
ORDER BY tar.fechaEntrada, tar.tarjetaId;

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

-- R.F.12. Consultar el estadillo mensual
WITH RECURSIVE dias (dia) AS (
    SELECT DATE('2026-04-01')
    UNION ALL
    SELECT dia + INTERVAL 1 DAY FROM dias WHERE dia < LAST_DAY('2026-04-01')
)
SELECT t.trabajadorId,
       t.nombre,
       t.apellidos,
       GROUP_CONCAT(COALESCE(fCodigoEstadillo(fSituacionTrabajadorDia(t.trabajadorId, d.dia)), '-')
                    ORDER BY d.dia SEPARATOR ' ') AS estadillo
FROM Trabajadores t
CROSS JOIN dias d
GROUP BY t.trabajadorId, t.nombre, t.apellidos
ORDER BY t.apellidos, t.nombre;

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

