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
ORDER BY a.nombre, trb.apellidos, trb.nombre;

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
       a.nombre AS area
FROM Trabajadores t
LEFT JOIN (Tarjetas tar
           JOIN Situaciones s ON s.situacionId = tar.situacionId
                             AND s.fechaInicio = '2026-04-03')
       ON tar.trabajadorId = t.trabajadorId
LEFT JOIN Areas a ON a.areaId = tar.areaId
ORDER BY t.apellidos, t.nombre


-- R.F.06. Consultar la ficha y los permisos pendientes de un trabajador
SELECT t.trabajadorId,
       t.nombre,
       t.apellidos,
       t.dni,
       t.tipoTrabajador,
       COUNT(sol.solicitudId) AS permisosSolicitados,
       COALESCE(t.nPermisosDisfrutados, 0) AS permisosDisfrutados,
       COALESCE(t.nPermisosPendientes, 0) AS permisosPendientes
FROM Trabajadores t
LEFT JOIN (Solicitudes sol
           JOIN Permisos p ON p.situacionId = sol.situacionId)
       ON sol.trabajadorId = t.trabajadorId
WHERE t.trabajadorId = 5
GROUP BY t.apellidos, t.nombre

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
ORDER BY sol.diaSolicitado ASC;

-- R.F.08. Consultar el cuadrante de vacaciones 
SELECT fMesVacaciones(trabajadorId, 2026) AS mes,
       nombre,
       apellidos
FROM Trabajadores
ORDER BY fNumeroMesVacaciones(mes), apellidos;

-- R.F.09. Consultar los fichajes y las horas de un trabajador
SELECT fechaEntrada,
       horaEntrada,
       fechaSalida,
       horaSalida,
       ROUND(TIMESTAMPDIFF(MINUTE, TIMESTAMP(fechaEntrada, horaEntrada), TIMESTAMP(fechaSalida, horaSalida)) / 60, 2) AS horas,
       fHorasTrabajadas(trabajadorId, '2026-01-01', '2026-12-31') AS horasAcumuladas
FROM Tarjetas
WHERE trabajadorId = 1
ORDER BY fechaEntrada;

-- R.F.10. Listar las faltas injustificadas
SELECT t.trabajadorId,
       t.nombre,
       t.apellidos,
       s.fechaInicio,
FROM TrabajadoresFaltas tf
JOIN Trabajadores t ON t.trabajadorId = tf.trabajadorId
JOIN Situaciones s ON s.situacionId = tf.situacionId
WHERE s.fechaInicio BETWEEN '2026-01-01' AND '2026-12-31'
ORDER BY s.fechaInicio, t.apellidos, t.nombre;

-- R.F.11. Consultar los uniformes que hay que pedir
SELECT u.tipoUniforme,
       u.talla,
       COUNT(*) AS cantidadAsignada
FROM Uniformes u
WHERE u.trabajadorId IS NOT NULL
GROUP BY u.tipoUniforme, u.talla
ORDER BY u.tipoUniforme, u.talla;

-- R.F.12. Consultar el estadillo mensual
SELECT t.nombre,
       t.apellidos,
       v.fechaInicio,
       v.fechaFin,
       fCodigoEstadillo(v.tipoSituacion) AS codigoEstadillo
FROM vSituacionesTrabajador v
JOIN Trabajadores t ON t.trabajadorId = v.trabajadorId
WHERE v.fechaInicio <= '2026-04-30'
  AND v.fechaFin >= '2026-04-01'
ORDER BY t.apellidos, t.nombre, v.fechaInicio;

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

