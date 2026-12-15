-- Procedimientos de Inserción

DELIMITER //

-- R.I.01, R.I.06, R.N.04
CREATE OR REPLACE PROCEDURE pInsertarTrabajador (
	IN pNombre VARCHAR(100),
	IN pApellidos VARCHAR(150),
	IN pDni VARCHAR(9),
	IN pTipoTrabajador VARCHAR(20),
	IN pNPermisosDisfrutados INT,
	IN pNPermisosPendientes INT
)
BEGIN
	INSERT INTO Trabajadores (nombre, apellidos, dni, tipoTrabajador, nPermisosDisfrutados, nPermisosPendientes)
	VALUES (
		pNombre,
		pApellidos,
		pDni,
		pTipoTrabajador,
		COALESCE(pNPermisosDisfrutados, DEFAULT(nPermisosDisfrutados)),
		COALESCE(pNPermisosPendientes, DEFAULT(nPermisosPendientes))
	);
END //

-- R.I.01
CREATE OR REPLACE PROCEDURE pInsertarContrato (
	IN pFechaInicio DATE,
	IN pFechaFin DATE,
	IN pTrabajadorId INT
)
BEGIN
	INSERT INTO Contratos (fechaInicio, fechaFin, trabajadorId)
	VALUES (pFechaInicio, pFechaFin, pTrabajadorId);
END //

-- R.I.01, R.F.11
CREATE OR REPLACE PROCEDURE pInsertarUniforme (
	IN pTalla VARCHAR(20),
	IN pTipoUniforme VARCHAR(20),
	IN pTrabajadorId INT
)
BEGIN
	INSERT INTO Uniformes (talla, tipoUniforme, trabajadorId)
	VALUES (pTalla, pTipoUniforme, pTrabajadorId);
END //

-- R.I.02, R.N.02
CREATE OR REPLACE PROCEDURE pInsertarArea (
	IN pNombre VARCHAR(100),
	IN pNTrabajadoresNecesarios INT
)
BEGIN
	INSERT INTO Areas (nombre, nTrabajadoresNecesarios)
	VALUES (pNombre, pNTrabajadoresNecesarios);
END //

-- R.I.05
CREATE OR REPLACE PROCEDURE pInsertarFestivo (
	IN pNombre VARCHAR(150),
	IN pDia DATE
)
BEGIN
	INSERT INTO Festivos (nombre, dia)
	VALUES (pNombre, pDia);
END //

-- R.I.07, R.N.05
CREATE OR REPLACE PROCEDURE pInsertarGrado (
	IN pNumero INT,
	IN pDuracion INT
)
BEGIN
	INSERT INTO Grados (numero, duracion)
	VALUES (pNumero, pDuracion);
END //

-- R.I.03, R.N.01
CREATE OR REPLACE PROCEDURE pInsertarSituacion (
	IN pFechaInicio DATE,
	OUT pSituacionId INT
)
BEGIN
	INSERT INTO Situaciones (fechaInicio)
	VALUES (pFechaInicio);
	SET pSituacionId = LAST_INSERT_ID();
END //

-- R.I.09, R.N.03
CREATE OR REPLACE PROCEDURE pInsertarSolicitable (
	IN pSituacionId INT
)
BEGIN
	INSERT INTO Solicitables (situacionId)
	VALUES (pSituacionId);
END //

-- R.I.08
CREATE OR REPLACE PROCEDURE pInsertarVacaciones (
	IN pSituacionId INT,
	IN pMes VARCHAR(20)
)
BEGIN
	INSERT INTO Vacaciones (situacionId, mes)
	VALUES (pSituacionId, pMes);
END //

-- R.I.05, R.I.06
CREATE OR REPLACE PROCEDURE pInsertarPermiso (
	IN pSituacionId INT,
	IN pFestivoId INT
)
BEGIN
	INSERT INTO Permisos (situacionId, festivoId)
	VALUES (pSituacionId, pFestivoId);
END //

-- R.I.03, R.N.13
CREATE OR REPLACE PROCEDURE pInsertarBaja (
	IN pSituacionId INT,
	IN pDuracion INT
)
BEGIN
	INSERT INTO Bajas (situacionId, duracion)
	VALUES (pSituacionId, COALESCE(pDuracion, DEFAULT(duracion)));
END //

-- R.I.03
CREATE OR REPLACE PROCEDURE pInsertarDescanso (
	IN pSituacionId INT
)
BEGIN
	INSERT INTO Descansos (situacionId)
	VALUES (pSituacionId);
END //

-- R.I.03, R.N.11
CREATE OR REPLACE PROCEDURE pInsertarFalta (
	IN pSituacionId INT
)
BEGIN
	INSERT INTO Faltas (situacionId)
	VALUES (pSituacionId);
END //

-- R.I.07, R.N.05
CREATE OR REPLACE PROCEDURE pInsertarLicencia (
	IN pSituacionId INT,
	IN pMotivo TEXT,
	IN pGradoId INT
)
BEGIN
	INSERT INTO Licencias (situacionId, motivo, gradoId)
	VALUES (pSituacionId, pMotivo, pGradoId);
END //

-- R.I.03, R.I.05
CREATE OR REPLACE PROCEDURE pInsertarTrabajo (
	IN pSituacionId INT,
	IN pFestivoId INT
)
BEGIN
	INSERT INTO Trabajos (situacionId, festivoId)
	VALUES (pSituacionId, pFestivoId);
END //

-- R.I.09, R.N.07
CREATE OR REPLACE PROCEDURE pInsertarSolicitud (
	IN pDiaSolicitado DATE,
	IN pEstadoSolicitud VARCHAR(20),
	IN pDiaDisfrutado DATE,
	IN pMotivoSolicitud TEXT,
	IN pSituacionId INT,
	IN pTrabajadorId INT
)
BEGIN
	INSERT INTO Solicitudes (diaSolicitado, estadoSolicitud, diaDisfrutado, motivoSolicitud, situacionId, trabajadorId)
	VALUES (
		pDiaSolicitado,
		COALESCE(pEstadoSolicitud, DEFAULT(estadoSolicitud)),
		pDiaDisfrutado,
		pMotivoSolicitud,
		pSituacionId,
		pTrabajadorId
	);
END //

-- R.I.04, R.I.10, R.N.10
CREATE OR REPLACE PROCEDURE pInsertarTarjeta (
	IN pFechaEntrada DATE,
	IN pFechaSalida DATE,
	IN pHoraEntrada TIME,
	IN pHoraSalida TIME,
	IN pSituacionId INT,
	IN pTrabajadorId INT,
	IN pAreaId INT
)
BEGIN
	INSERT INTO Tarjetas (fechaEntrada, fechaSalida, horaEntrada, horaSalida, situacionId, trabajadorId, areaId)
	VALUES (pFechaEntrada, pFechaSalida, pHoraEntrada, pHoraSalida, pSituacionId, pTrabajadorId, pAreaId);
END //

-- R.I.03, R.N.11
CREATE OR REPLACE PROCEDURE pInsertarTrabajadorFalta (
	IN pTrabajadorId INT,
	IN pSituacionId INT
)
BEGIN
	INSERT INTO TrabajadoresFaltas (trabajadorId, situacionId)
	VALUES (pTrabajadorId, pSituacionId);
END //

-- R.I.03
CREATE OR REPLACE PROCEDURE pInsertarTrabajadorDescanso (
	IN pTrabajadorId INT,
	IN pSituacionId INT
)
BEGIN
	INSERT INTO TrabajadoresDescansos (trabajadorId, situacionId)
	VALUES (pTrabajadorId, pSituacionId);
END //

-- R.I.07
CREATE OR REPLACE PROCEDURE pInsertarTrabajadorLicencia (
	IN pTrabajadorId INT,
	IN pSituacionId INT
)
BEGIN
	INSERT INTO TrabajadoresLicencias (trabajadorId, situacionId)
	VALUES (pTrabajadorId, pSituacionId);
END //

-- R.I.04
CREATE OR REPLACE PROCEDURE pInsertarTrabajoArea (
	IN pSituacionId INT,
	IN pAreaId INT
)
BEGIN
	INSERT INTO TrabajosAreas (situacionId, areaId)
	VALUES (pSituacionId, pAreaId);
END //




-- Funciones

-- R.I.03, R.F.07
CREATE OR REPLACE FUNCTION fTipoSituacion (pSituacionId INT)
RETURNS VARCHAR(20)
READS SQL DATA
BEGIN
	RETURN CASE
		WHEN EXISTS (SELECT 1 FROM Vacaciones WHERE situacionId = pSituacionId) THEN 'vacaciones'
		WHEN EXISTS (SELECT 1 FROM Permisos   WHERE situacionId = pSituacionId) THEN 'permiso'
		WHEN EXISTS (SELECT 1 FROM Bajas      WHERE situacionId = pSituacionId) THEN 'baja'
		WHEN EXISTS (SELECT 1 FROM Licencias  WHERE situacionId = pSituacionId) THEN 'licencia'
		WHEN EXISTS (SELECT 1 FROM Faltas     WHERE situacionId = pSituacionId) THEN 'falta'
		WHEN EXISTS (SELECT 1 FROM Descansos  WHERE situacionId = pSituacionId) THEN 'descanso'
		WHEN EXISTS (SELECT 1 FROM Trabajos   WHERE situacionId = pSituacionId) THEN 'trabajo'
		ELSE NULL
	END;
END //

-- R.I.07, R.I.08, R.N.05, R.N.13, R.F.12
CREATE OR REPLACE FUNCTION fFechaFinSituacion (pSituacionId INT)
RETURNS DATE
READS SQL DATA
BEGIN
	DECLARE vInicio DATE;
	DECLARE vDuracion INT;
    
	SELECT fechaInicio INTO vInicio FROM Situaciones WHERE situacionId = pSituacionId;
	IF vInicio IS NULL THEN
		RETURN NULL;
	END IF;

	IF EXISTS (SELECT 1 FROM Vacaciones WHERE situacionId = pSituacionId) THEN
		RETURN LAST_DAY(vInicio);
	END IF;

    IF NOT EXISTS (SELECT 1 FROM Bajas WHERE situacionId = pSituacionId)
	   AND NOT EXISTS (SELECT 1 FROM Licencias WHERE situacionId = pSituacionId) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La situación no implica duración';
	END IF;

	SELECT duracion INTO vDuracion FROM Bajas WHERE situacionId = pSituacionId;
	
    IF vDuracion IS NULL THEN
		SELECT g.duracion INTO vDuracion
		FROM Licencias l JOIN Grados g ON g.gradoId = l.gradoId
		WHERE l.situacionId = pSituacionId;
	END IF;

    IF vDuracion IS NULL THEN
        RETURN vInicio;
    END IF;

	IF vDuracion IS NOT NULL THEN
		RETURN DATE_ADD(vInicio, INTERVAL vDuracion - 1 DAY);
	END IF;
	RETURN vInicio;
END //


-- R.N.12, R.F.12
CREATE OR REPLACE FUNCTION fCodigoEstadillo (pTipo VARCHAR(20))
RETURNS CHAR(1)
DETERMINISTIC
BEGIN
	RETURN CASE pTipo
		WHEN 'vacaciones' THEN 'V'
		WHEN 'permiso'    THEN 'P'
		WHEN 'licencia'   THEN 'L'
		WHEN 'trabajo'    THEN 'T'
		WHEN 'descanso'   THEN 'D'
		WHEN 'falta'      THEN 'F'
		WHEN 'baja'       THEN 'B'
		ELSE NULL
	END;
END //

-- R.N.06, R.F.08
CREATE OR REPLACE FUNCTION fMesSiguienteVacaciones (pMes VARCHAR(20))
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
	RETURN CASE pMes
		WHEN 'julio'      THEN 'agosto'
		WHEN 'agosto'     THEN 'septiembre'
		WHEN 'septiembre' THEN 'julio'
		ELSE 'julio'
	END;
END //

-- R.F.08
CREATE OR REPLACE FUNCTION fNumeroMesVacaciones (pMes VARCHAR(20))
RETURNS INT
DETERMINISTIC
BEGIN
	RETURN CASE pMes
		WHEN 'julio'      THEN 7
		WHEN 'agosto'     THEN 8
		WHEN 'septiembre' THEN 9
		ELSE 7
	END;
END //

-- R.N.06, R.N.08, R.F.08
CREATE OR REPLACE FUNCTION fMesVacaciones (pTrabajadorId INT, pAnio INT)
RETURNS VARCHAR(20)
READS SQL DATA
BEGIN
	DECLARE vMes VARCHAR(20);

	SELECT v.mes INTO vMes
	FROM Solicitudes sol
	JOIN Vacaciones v ON v.situacionId = sol.situacionId
	JOIN Situaciones s ON s.situacionId = sol.situacionId
	WHERE sol.trabajadorId = pTrabajadorId
	  AND sol.estadoSolicitud = 'aceptado'
	  AND YEAR(s.fechaInicio) = pAnio
	LIMIT 1;

	IF vMes IS NOT NULL THEN
		RETURN vMes;
	END IF;

	SELECT v.mes INTO vMes
	FROM Solicitudes sol
	JOIN Vacaciones v ON v.situacionId = sol.situacionId
	JOIN Situaciones s ON s.situacionId = sol.situacionId
	WHERE sol.trabajadorId = pTrabajadorId
	  AND sol.estadoSolicitud = 'aceptado'
	  AND YEAR(s.fechaInicio) = pAnio - 1
	LIMIT 1;

	IF vMes IS NULL THEN
		RETURN 'julio';
	ELSEIF vMes = 'julio' THEN
		RETURN 'agosto';
	ELSEIF vMes = 'agosto' THEN
		RETURN 'septiembre';
	ELSE
		RETURN 'julio';
	END IF;
END //



-- R.N.09, R.F.08
CREATE OR REPLACE FUNCTION fSustitutosNecesarios (pMes VARCHAR(20), pAnio INT)
RETURNS INT
READS SQL DATA
BEGIN
	RETURN (
		SELECT COUNT(DISTINCT sol.trabajadorId)
		FROM Solicitudes sol
		JOIN Vacaciones v ON v.situacionId = sol.situacionId
		JOIN Situaciones s ON s.situacionId = sol.situacionId
		WHERE v.mes = pMes
		  AND YEAR(s.fechaInicio) = pAnio
		  AND sol.estadoSolicitud = 'aceptado'
	);
END //

-- R.I.10, R.F.09
CREATE OR REPLACE FUNCTION fHorasTrabajadas (pTrabajadorId INT, pDesde DATE, pHasta DATE)
RETURNS DECIMAL(8,2)
READS SQL DATA
BEGIN
	RETURN (
		SELECT ROUND(COALESCE(SUM(
			TIMESTAMPDIFF(MINUTE, TIMESTAMP(fechaEntrada, horaEntrada), TIMESTAMP(fechaSalida, horaSalida))
		), 0) / 60, 2)
		FROM Tarjetas
		WHERE trabajadorId = pTrabajadorId
		  AND fechaEntrada BETWEEN pDesde AND pHasta
	);
END //

-- R.N.04, R.F.13
CREATE OR REPLACE FUNCTION fFestivosTrabajados (pTrabajadorId INT, pAnio INT)
RETURNS INT 
READS SQL DATA
BEGIN
	RETURN (
		SELECT COUNT(*)
		FROM Tarjetas t
		JOIN Trabajos tr ON tr.situacionId = t.situacionId
		JOIN Situaciones s ON s.situacionId = t.situacionId
		WHERE t.trabajadorId = pTrabajadorId
		  AND tr.festivoId IS NOT NULL
		  AND YEAR(s.fechaInicio) = pAnio
	);
END //


-- R.I.05, R.F.05
CREATE OR REPLACE FUNCTION fEsFestivo (pFecha DATE)
RETURNS BOOLEAN
READS SQL DATA
BEGIN
	DECLARE vCuantos INT;

	SELECT COUNT(*) INTO vCuantos
	FROM Festivos
	WHERE dia = pFecha;

	IF vCuantos > 0 THEN
		RETURN TRUE;
	ELSE
		RETURN FALSE;
	END IF;
END //

-- R.I.03, R.N.01, R.F.01, R.F.02, R.F.05, R.F.12
CREATE OR REPLACE VIEW vSituacionesTrabajador AS
SELECT
	u.trabajadorId,
	u.situacionId,
	u.tipo,
	s.fechaInicio,
	CASE
		WHEN u.tipo IN ('vacaciones', 'baja', 'licencia') THEN fFechaFinSituacion(u.situacionId)
		ELSE s.fechaInicio
	END AS fechaFin
FROM (
	SELECT sol.trabajadorId, sol.situacionId, 'vacaciones' AS tipo
	FROM Solicitudes sol
	JOIN Vacaciones v ON v.situacionId = sol.situacionId
	WHERE sol.estadoSolicitud = 'aceptado'

	UNION ALL

	SELECT sol.trabajadorId, sol.situacionId, 'permiso' AS tipo
	FROM Solicitudes sol
	JOIN Permisos p ON p.situacionId = sol.situacionId
	WHERE sol.estadoSolicitud = 'aceptado'

	UNION ALL

	SELECT sol.trabajadorId, sol.situacionId, 'baja' AS tipo
	FROM Solicitudes sol
	JOIN Bajas b ON b.situacionId = sol.situacionId
	WHERE sol.estadoSolicitud = 'aceptado'

	UNION ALL

	SELECT trabajadorId, situacionId, 'licencia' AS tipo
	FROM TrabajadoresLicencias

	UNION ALL

	SELECT trabajadorId, situacionId, 'falta' AS tipo
	FROM TrabajadoresFaltas

	UNION ALL

	SELECT trabajadorId, situacionId, 'descanso' AS tipo
	FROM TrabajadoresDescansos

	UNION ALL

	SELECT trabajadorId, situacionId, 'trabajo' AS tipo
	FROM Tarjetas
) u
JOIN Situaciones s ON s.situacionId = u.situacionId //

-- R.I.03, R.N.01, R.F.01, R.F.02, R.F.05
CREATE OR REPLACE FUNCTION fSituacionTrabajadorDia (pTrabajadorId INT, pFecha DATE)
RETURNS VARCHAR(20)
READS SQL DATA
BEGIN
	IF EXISTS (SELECT 1 FROM vSituacionesTrabajador
	           WHERE trabajadorId = pTrabajadorId AND tipo = 'baja'
	             AND pFecha BETWEEN fechaInicio AND fechaFin) THEN
		RETURN 'baja';
	END IF;
	IF EXISTS (SELECT 1 FROM vSituacionesTrabajador
	           WHERE trabajadorId = pTrabajadorId AND tipo = 'licencia'
	             AND pFecha BETWEEN fechaInicio AND fechaFin) THEN
		RETURN 'licencia';
	END IF;
	IF EXISTS (SELECT 1 FROM vSituacionesTrabajador
	           WHERE trabajadorId = pTrabajadorId AND tipo = 'vacaciones'
	             AND pFecha BETWEEN fechaInicio AND fechaFin) THEN
		RETURN 'vacaciones';
	END IF;
	IF EXISTS (SELECT 1 FROM vSituacionesTrabajador
	           WHERE trabajadorId = pTrabajadorId AND tipo = 'permiso'
	             AND pFecha BETWEEN fechaInicio AND fechaFin) THEN
		RETURN 'permiso';
	END IF;
	IF EXISTS (SELECT 1 FROM vSituacionesTrabajador
	           WHERE trabajadorId = pTrabajadorId AND tipo = 'falta'
	             AND pFecha BETWEEN fechaInicio AND fechaFin) THEN
		RETURN 'falta';
	END IF;
	IF EXISTS (SELECT 1 FROM vSituacionesTrabajador
	           WHERE trabajadorId = pTrabajadorId AND tipo = 'descanso'
	             AND pFecha BETWEEN fechaInicio AND fechaFin) THEN
		RETURN 'descanso';
	END IF;
	IF EXISTS (SELECT 1 FROM vSituacionesTrabajador
	           WHERE trabajadorId = pTrabajadorId AND tipo = 'trabajo'
	             AND pFecha BETWEEN fechaInicio AND fechaFin) THEN
		RETURN 'trabajo';
	END IF;
	RETURN 'libre';
END //


-- Procedimientos de creación

-- R.I.08, R.I.09, R.N.03, R.N.08
CREATE OR REPLACE PROCEDURE pCrearVacaciones (
	IN pTrabajadorId INT,
	IN pFechaInicio DATE,
	IN pMes VARCHAR(20),
	IN pDiaSolicitado DATE,
	IN pEstado VARCHAR(20),
	IN pMotivo TEXT,
	OUT pSituacionId INT
)
BEGIN
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		RESIGNAL;
	END;
	START TRANSACTION;
		CALL pInsertarSituacion(pFechaInicio, pSituacionId);
		CALL pInsertarSolicitable(pSituacionId);
		CALL pInsertarVacaciones(pSituacionId, pMes);
		CALL pInsertarSolicitud(pDiaSolicitado, pEstado,NULL, pMotivo, pSituacionId, pTrabajadorId);
	COMMIT;
END //

-- R.I.06, R.I.09, R.N.03
CREATE OR REPLACE PROCEDURE pCrearPermiso (
	IN pTrabajadorId INT,
	IN pFechaInicio DATE,
	IN pFestivoId INT,
	IN pDiaSolicitado DATE,
	IN pEstado VARCHAR(20),
	IN pDiaDisfrutado DATE,
	IN pMotivo TEXT,
	OUT pSituacionId INT
)
BEGIN
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		RESIGNAL;
	END;
	START TRANSACTION;
		CALL pInsertarSituacion(pFechaInicio, pSituacionId);
		CALL pInsertarSolicitable(pSituacionId);
		CALL pInsertarPermiso(pSituacionId, pFestivoId);
		CALL pInsertarSolicitud(pDiaSolicitado, pEstado, pDiaDisfrutado, pMotivo, pSituacionId, pTrabajadorId);
	COMMIT;
END //

-- R.I.03, R.N.03, R.N.13
CREATE OR REPLACE PROCEDURE pCrearBaja (
	IN pTrabajadorId INT,
	IN pFechaInicio DATE,
	IN pDuracion INT,
	IN pDiaSolicitado DATE,
	IN pEstado VARCHAR(20),
	IN pMotivo TEXT,
	OUT pSituacionId INT
)
BEGIN
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		RESIGNAL;
	END;
	START TRANSACTION;
		CALL pInsertarSituacion(pFechaInicio, pSituacionId);
		CALL pInsertarSolicitable(pSituacionId);
		CALL pInsertarBaja(pSituacionId, pDuracion);
		CALL pInsertarSolicitud(pDiaSolicitado, pEstado, NULL, pMotivo, pSituacionId, pTrabajadorId);
	COMMIT;
END //

-- R.I.07, R.N.05
CREATE OR REPLACE PROCEDURE pCrearLicencia (
	IN pTrabajadorId INT,
	IN pFechaInicio DATE,
	IN pMotivo TEXT,
	IN pGradoId INT,
	OUT pSituacionId INT
)
BEGIN
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		RESIGNAL;
	END;
	START TRANSACTION;
		CALL pInsertarSituacion(pFechaInicio, pSituacionId);
		CALL pInsertarLicencia(pSituacionId, pMotivo, pGradoId);
		CALL pInsertarTrabajadorLicencia(pTrabajadorId, pSituacionId);
	COMMIT;
END //

-- R.I.03
CREATE OR REPLACE PROCEDURE pCrearDescanso (
	IN pTrabajadorId INT,
	IN pFecha DATE,
	OUT pSituacionId INT
)
BEGIN
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		RESIGNAL;
	END;
	START TRANSACTION;
		CALL pInsertarSituacion(pFecha, pSituacionId);
		CALL pInsertarDescanso(pSituacionId);
		CALL pInsertarTrabajadorDescanso(pTrabajadorId, pSituacionId);
	COMMIT;
END //

-- R.I.03, R.N.11
CREATE OR REPLACE PROCEDURE pCrearFalta (
	IN pTrabajadorId INT,
	IN pFecha DATE,
	OUT pSituacionId INT
)
BEGIN
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		RESIGNAL;
	END;
	START TRANSACTION;
		CALL pInsertarSituacion(pFecha, pSituacionId);
		CALL pInsertarFalta(pSituacionId);
		CALL pInsertarTrabajadorFalta(pTrabajadorId, pSituacionId);
	COMMIT;
END //

-- R.I.03, R.I.05
CREATE OR REPLACE PROCEDURE pCrearTrabajo (
	IN pFecha DATE,
	IN pFestivoId INT,
	OUT pSituacionId INT
)
BEGIN
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		RESIGNAL;
	END;
	START TRANSACTION;
		CALL pInsertarSituacion(pFecha, pSituacionId);
		CALL pInsertarTrabajo(pSituacionId, pFestivoId);
	COMMIT;
END //

-- R.I.04, R.I.10, R.N.10
CREATE OR REPLACE PROCEDURE pRegistrarFichaje (
	IN pTrabajadorId INT,
	IN pSituacionId INT,
	IN pAreaId INT,
	IN pFechaEntrada DATE,
	IN pHoraEntrada TIME,
	IN pFechaSalida DATE,
	IN pHoraSalida TIME
)
BEGIN
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		RESIGNAL;
	END;
	START TRANSACTION;
		IF NOT EXISTS (
			SELECT 1 FROM TrabajosAreas
			WHERE situacionId = pSituacionId AND areaId = pAreaId
		) THEN
			CALL pInsertarTrabajoArea(pSituacionId, pAreaId);
		END IF;
		CALL pInsertarTarjeta(pFechaEntrada, pFechaSalida, pHoraEntrada, pHoraSalida,
		                      pSituacionId, pTrabajadorId, pAreaId);
	COMMIT;
END //

-- R.I.09, R.N.07, R.N.08
CREATE OR REPLACE PROCEDURE pResolverSolicitud (
	IN pSolicitudId INT,
	IN pEstado VARCHAR(20)
)
BEGIN
	DECLARE vActual VARCHAR(20);

	IF pEstado NOT IN ('aceptado', 'rechazado') THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El estado debe ser aceptado o rechazado';
	END IF;

	SELECT estadoSolicitud INTO vActual FROM Solicitudes WHERE solicitudId = pSolicitudId;
	IF vActual IS NULL THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La solicitud no existe';
	END IF;
	IF vActual <> 'pendiente' THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Solo se puede resolver una solicitud pendiente';
	END IF;

	UPDATE Solicitudes SET estadoSolicitud = pEstado WHERE solicitudId = pSolicitudId;
END //

-- R.I.06, R.N.03, R.N.04
CREATE OR REPLACE PROCEDURE pDisfrutarPermiso (
	IN pSolicitudId INT,
	IN pDia DATE
)
BEGIN
	DECLARE vTrabajadorId INT;
	DECLARE vEstado VARCHAR(20);
	DECLARE vDisfrutado DATE;
	DECLARE vEsPermiso TINYINT DEFAULT 0;
	DECLARE vPendientes INT;

	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		RESIGNAL;
	END;

	SELECT sol.trabajadorId, sol.estadoSolicitud, sol.diaDisfrutado,
	       EXISTS (SELECT 1 FROM Permisos p WHERE p.situacionId = sol.situacionId)
	INTO vTrabajadorId, vEstado, vDisfrutado, vEsPermiso
	FROM Solicitudes sol
	WHERE sol.solicitudId = pSolicitudId;

	IF vTrabajadorId IS NULL THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La solicitud no existe';
	END IF;
	IF vEsPermiso = 0 THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La solicitud no es de un permiso';
	END IF;
	IF vEstado <> 'aceptado' THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El permiso no está aceptado';
	END IF;
	IF vDisfrutado IS NOT NULL THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El permiso ya se ha disfrutado';
	END IF;

	SELECT nPermisosPendientes INTO vPendientes FROM Trabajadores WHERE trabajadorId = vTrabajadorId;
	IF COALESCE(vPendientes, 0) <= 0 THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El trabajador no tiene permisos pendientes';
	END IF;

	START TRANSACTION;
		UPDATE Solicitudes SET diaDisfrutado = pDia WHERE solicitudId = pSolicitudId;
		UPDATE Trabajadores
		SET nPermisosDisfrutados = nPermisosDisfrutados + 1,
		    nPermisosPendientes  = nPermisosPendientes - 1
		WHERE trabajadorId = vTrabajadorId;
	COMMIT;
END //

-- R.I.08, R.N.06, R.F.08
CREATE OR REPLACE PROCEDURE pAsignarVacacionesRotativas (
	IN pTrabajadorId INT,
	IN pAnio INT,
	OUT pSituacionId INT
)
BEGIN
	DECLARE vMes VARCHAR(20);
	DECLARE vFecha DATE;

	IF EXISTS (
		SELECT 1 FROM Solicitudes sol
		JOIN Vacaciones v ON v.situacionId = sol.situacionId
		JOIN Situaciones s ON s.situacionId = sol.situacionId
		WHERE sol.trabajadorId = pTrabajadorId
		  AND sol.estadoSolicitud = 'aceptado'
		  AND YEAR(s.fechaInicio) = pAnio
	) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El trabajador ya tiene vacaciones asignadas ese año';
	END IF;

	SET vMes = fMesVacaciones(pTrabajadorId, pAnio);
	SET vFecha = MAKEDATE(pAnio, 1) + INTERVAL (fNumeroMesVacaciones(vMes) - 1) MONTH;

	CALL pCrearVacaciones(pTrabajadorId, vFecha, vMes, CURDATE(), 'aceptado',
	                      'Rotación anual de vacaciones', pSituacionId);
END //

-- R.I.01, R.N.10
CREATE OR REPLACE PROCEDURE pBorrarTrabajador (
	IN pTrabajadorId INT
)
BEGIN
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		RESIGNAL;
	END;

	IF NOT EXISTS (SELECT 1 FROM Trabajadores WHERE trabajadorId = pTrabajadorId) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El trabajador no existe';
	END IF;
	IF EXISTS (SELECT 1 FROM Tarjetas WHERE trabajadorId = pTrabajadorId) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El trabajador tiene fichajes y no se puede borrar';
	END IF;

	START TRANSACTION;
		DELETE FROM Situaciones
		WHERE (
			EXISTS (SELECT 1 FROM Solicitudes s WHERE s.situacionId = Situaciones.situacionId AND s.trabajadorId = pTrabajadorId)
			OR EXISTS (SELECT 1 FROM TrabajadoresFaltas tf WHERE tf.situacionId = Situaciones.situacionId AND tf.trabajadorId = pTrabajadorId)
			OR EXISTS (SELECT 1 FROM TrabajadoresDescansos td WHERE td.situacionId = Situaciones.situacionId AND td.trabajadorId = pTrabajadorId)
			OR EXISTS (SELECT 1 FROM TrabajadoresLicencias tl WHERE tl.situacionId = Situaciones.situacionId AND tl.trabajadorId = pTrabajadorId)
		)
		AND NOT EXISTS (SELECT 1 FROM Solicitudes s WHERE s.situacionId = Situaciones.situacionId AND s.trabajadorId <> pTrabajadorId)
		AND NOT EXISTS (SELECT 1 FROM TrabajadoresFaltas tf WHERE tf.situacionId = Situaciones.situacionId AND tf.trabajadorId <> pTrabajadorId)
		AND NOT EXISTS (SELECT 1 FROM TrabajadoresDescansos td WHERE td.situacionId = Situaciones.situacionId AND td.trabajadorId <> pTrabajadorId)
		AND NOT EXISTS (SELECT 1 FROM TrabajadoresLicencias tl WHERE tl.situacionId = Situaciones.situacionId AND tl.trabajadorId <> pTrabajadorId);

		DELETE FROM Trabajadores WHERE trabajadorId = pTrabajadorId;
	COMMIT;
END //

DELIMITER ;