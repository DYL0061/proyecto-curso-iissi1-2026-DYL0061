    DELIMITER //

-- ============================================================================
-- 1. CONTRATOS: Validar que fechaFin sea posterior o igual a fechaInicio
-- ============================================================================
CREATE OR REPLACE TRIGGER trContratosFechasBI
BEFORE INSERT ON Contratos
FOR EACH ROW
BEGIN
	IF NEW.fechaFin IS NOT NULL AND NEW.fechaFin < NEW.fechaInicio THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La fecha de fin del contrato no puede ser anterior a la de inicio';
	END IF;
END //

CREATE OR REPLACE TRIGGER trContratosFechasBU
BEFORE UPDATE ON Contratos
FOR EACH ROW
BEGIN
	IF NEW.fechaFin IS NOT NULL AND NEW.fechaFin < NEW.fechaInicio THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La fecha de fin del contrato no puede ser anterior a la de inicio';
	END IF;
END //


-- ============================================================================
-- 2. TARJETAS (FICHAJES): Validar coherencia horaria (fechaSalida >= fechaEntrada)
--    y que no se solapen dos turnos del mismo trabajador
-- ============================================================================
CREATE OR REPLACE TRIGGER trTarjetasValidacionBI
BEFORE INSERT ON Tarjetas
FOR EACH ROW
BEGIN
	IF NEW.fechaSalida IS NOT NULL AND NEW.horaSalida IS NOT NULL THEN
		IF TIMESTAMP(NEW.fechaSalida, NEW.horaSalida) <= TIMESTAMP(NEW.fechaEntrada, NEW.horaEntrada) THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La fecha y hora de salida deben ser posteriores a las de entrada';
		END IF;
	END IF;

	IF EXISTS (
		SELECT 1 FROM Tarjetas t
		WHERE t.trabajadorId = NEW.trabajadorId
		  AND t.fechaEntrada = NEW.fechaEntrada
		  AND t.situacionId <> NEW.situacionId
	) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El trabajador ya tiene un fichaje registrado para esa misma noche';
	END IF;
END //

CREATE OR REPLACE TRIGGER trTarjetasValidacionBU
BEFORE UPDATE ON Tarjetas
FOR EACH ROW
BEGIN
	IF NEW.fechaSalida IS NOT NULL AND NEW.horaSalida IS NOT NULL THEN
		IF TIMESTAMP(NEW.fechaSalida, NEW.horaSalida) <= TIMESTAMP(NEW.fechaEntrada, NEW.horaEntrada) THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La fecha y hora de salida deben ser posteriores a las de entrada';
		END IF;
	END IF;
END //


-- ============================================================================
-- 3. TRABAJADORES: Evitar contadores de permisos negativos
-- ============================================================================
CREATE OR REPLACE TRIGGER trTrabajadoresPermisosBI
BEFORE INSERT ON Trabajadores
FOR EACH ROW
BEGIN
	IF NEW.nPermisosDisfrutados < 0 OR NEW.nPermisosPendientes < 0 THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El número de permisos no puede ser negativo';
	END IF;
END //

CREATE OR REPLACE TRIGGER trTrabajadoresPermisosBU
BEFORE UPDATE ON Trabajadores
FOR EACH ROW
BEGIN
	IF NEW.nPermisosDisfrutados < 0 OR NEW.nPermisosPendientes < 0 THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El número de permisos no puede ser negativo';
	END IF;
END //


-- ============================================================================
-- 4. SOLICITUDES (R.N.03): Un permiso no puede tener diaDisfrutado si no está aceptado
-- ============================================================================
CREATE OR REPLACE TRIGGER trSolicitudesPermisoBI
BEFORE INSERT ON Solicitudes
FOR EACH ROW
BEGIN
	IF NEW.diaDisfrutado IS NOT NULL AND NEW.estadoSolicitud <> 'aceptado' THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se puede disfrutar un permiso si la solicitud no está aceptada (R.N.03)';
	END IF;
END //

CREATE OR REPLACE TRIGGER trSolicitudesPermisoBU
BEFORE UPDATE ON Solicitudes
FOR EACH ROW
BEGIN
	IF NEW.diaDisfrutado IS NOT NULL AND NEW.estadoSolicitud <> 'aceptado' THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se puede disfrutar un permiso si la solicitud no está aceptada (R.N.03)';
	END IF;
END //


-- ============================================================================
-- 5. SOLAPAMIENTO DE SITUACIONES: Evitar que un trabajador tenga dos situaciones
--    el mismo día (ej. fichar trabajando estando de baja, vacaciones o descanso)
-- ============================================================================
CREATE OR REPLACE TRIGGER trSolapamientoTarjetaBI
BEFORE INSERT ON Tarjetas
FOR EACH ROW
BEGIN
	IF fSituacionTrabajadorDia(NEW.trabajadorId, NEW.fechaEntrada) NOT IN ('libre', 'trabajo') THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El trabajador no está disponible en esa fecha (tiene baja, vacaciones, permiso, licencia, descanso o falta)';
	END IF;
END //

DELIMITER ;