
CREATE OR REPLACE VIEW vSituacionesTrabajador AS
SELECT u.trabajadorId,
       u.situacionId,
       u.tipo,
       s.fechaInicio,
       fFechaFinSituacion(u.situacionId) AS fechaFin
FROM (
	SELECT sol.trabajadorId, sol.situacionId, 'vacaciones' AS tipo
	FROM Solicitudes sol JOIN Vacaciones v ON v.situacionId = sol.situacionId
	WHERE sol.estadoSolicitud = 'aceptado'
	UNION ALL
	SELECT sol.trabajadorId, sol.situacionId, 'permiso'
	FROM Solicitudes sol JOIN Permisos p ON p.situacionId = sol.situacionId
	WHERE sol.estadoSolicitud = 'aceptado'
	UNION ALL
	SELECT sol.trabajadorId, sol.situacionId, 'baja'
	FROM Solicitudes sol JOIN Bajas b ON b.situacionId = sol.situacionId
	WHERE sol.estadoSolicitud = 'aceptado'
	UNION ALL
	SELECT trabajadorId, situacionId, 'licencia' FROM TrabajadoresLicencias
	UNION ALL
	SELECT trabajadorId, situacionId, 'falta' FROM TrabajadoresFaltas
	UNION ALL
	SELECT trabajadorId, situacionId, 'descanso' FROM TrabajadoresDescansos
	UNION ALL
	SELECT trabajadorId, situacionId, 'trabajo' FROM Tarjetas
) u
JOIN Situaciones s ON s.situacionId = u.situacionId;