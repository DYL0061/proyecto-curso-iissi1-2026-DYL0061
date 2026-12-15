DELIMITER //
-- Triggers

-- 1. Contratos. Comprobar que la fechaFin del contrato es nula o es posterior a la fechaInicio
-- del contrato

-- R.I.01
CREATE OR REPLACE TRIGGER tContratosFechasAntesInsertar
BEFORE INSERT ON Contratos
FOR EACH ROW
BEGIN 
	IF NEW.fechaFin IS NOT NULL AND NEW.fechaFin < NEW.fechaInicio THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La fecha de fin del contrato no puede ser anterior a la de inicio';
	END IF;
END //

-- R.I.01
CREATE OR REPLACE TRIGGER tContratosFechasAntesActualizar
BEFORE UPDATE ON Contratos
FOR EACH ROW
BEGIN
	IF NEW.fechaFin IS NOT NULL AND NEW.fechaFin < NEW.fechaInicio THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La fecha de fin del contrato no puede ser anterior a la de inicio';
	END IF;
END //

-- 2. Tarjetas. Comprobar que la fecha y hora de salida es posterior a la de entrada
-- y evitar que se solapen dos turnos del mismo trabajador

-- R.I.04, R.I.10, R.N.10
CREATE OR REPLACE TRIGGER tTarjetasValidacionAntesInsertar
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

-- R.I.04, R.I.10, R.N.10
CREATE OR REPLACE TRIGGER tTarjetasValidacionAntesActualizar
BEFORE UPDATE ON Tarjetas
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
		AND t.tarjetaId <> NEW.tarjetaId
	) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El trabajador ya tiene un fichaje registrado para esa misma noche';
	END IF;
END //

-- 3. Trabajadores. Evitar contadores de permisos negativos

-- R.I.06, R.N.04
CREATE OR REPLACE TRIGGER tTrabajadoresPermisosAntesInsertar
BEFORE INSERT ON Trabajadores
FOR EACH ROW
BEGIN
	IF NEW.nPermisosDisfrutados < 0 OR NEW.nPermisosPendientes < 0 THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El número de permisos no puede ser negativo';
	END IF;
END //

-- R.I.06, R.N.04
CREATE OR REPLACE TRIGGER tTrabajadoresPermisosAntesActualizar
BEFORE UPDATE ON Trabajadores
FOR EACH ROW
BEGIN
	IF NEW.nPermisosDisfrutados < 0 OR NEW.nPermisosPendientes < 0 THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El número de permisos no puede ser negativo';
	END IF;
END //

-- 4. Solicitudes. Un permiso no puede tener diaDisfrutado si no está aceptado

-- R.I.06, R.N.03
CREATE OR REPLACE TRIGGER tSolicitudesPermisoAntesInsertar
BEFORE INSERT ON Solicitudes
FOR EACH ROW
BEGIN
	IF NEW.diaDisfrutado IS NOT NULL AND NEW.estadoSolicitud <> 'aceptado' THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se puede disfrutar un permiso si la solicitud no está aceptada (R.N.03)';
	END IF;
END //

-- R.I.06, R.N.03
CREATE OR REPLACE TRIGGER tSolicitudesPermisoAntesActualizar
BEFORE UPDATE ON Solicitudes
FOR EACH ROW
BEGIN
	IF NEW.diaDisfrutado IS NOT NULL AND NEW.estadoSolicitud <> 'aceptado' THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se puede disfrutar un permiso si la solicitud no está aceptada (R.N.03)';
	END IF;
END //


-- 5. Solapamiento de Situaciones. Evitar que un trabajador tenga dos situaciones el mismo día 

-- R.I.03, R.N.01, R.F.02
CREATE OR REPLACE TRIGGER tSolapamientoTarjetaAntesInsertar
BEFORE INSERT ON Tarjetas
FOR EACH ROW
BEGIN
	IF fSituacionTrabajadorDia(NEW.trabajadorId, NEW.fechaEntrada) NOT IN ('libre', 'trabajo') THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El trabajador no está disponible en esa fecha (tiene baja, vacaciones, permiso, licencia, descanso o falta)';
	END IF;
END //

-- R.I.03, R.N.01, R.F.02
CREATE OR REPLACE TRIGGER tSolapamientoTarjetaAntesActualizar
BEFORE UPDATE ON Tarjetas
FOR EACH ROW
BEGIN
	IF fSituacionTrabajadorDia(NEW.trabajadorId, NEW.fechaEntrada) NOT IN ('libre', 'trabajo') THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El trabajador no está disponible en esa fecha (tiene baja, vacaciones, permiso, licencia, descanso o falta)';
	END IF;
END //
DELIMITER ;