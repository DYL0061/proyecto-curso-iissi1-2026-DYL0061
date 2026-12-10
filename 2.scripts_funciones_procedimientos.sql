-- Procedimientos para insertación en tablas.

DELIMITER //

CREATE OR REPLACE PROCEDURE pInsertarTrabajador (
    pNombre VARCHAR(100),
    pApellidos VARCHAR(150),
    pDni VARCHAR(9),
    pTipoTrabajador VARCHAR(20),
    pNPermisosDisfrutados INT,
    pNPermisosPendientes INT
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

CREATE OR REPLACE PROCEDURE pInsertarContrato (
    pFechaInicio DATE,
    pFechaFin DATE,
    pTrabajadorId INT
)
BEGIN
    INSERT INTO Contratos (fechaInicio, fechaFin, trabajadorId)
    VALUES (pFechaInicio, pFechaFin, pTrabajadorId);
END //

CREATE OR REPLACE PROCEDURE pInsertarUniforme (
    pTalla VARCHAR(20),
    pTipoUniforme VARCHAR(20),
    pTrabajadorId INT
)
BEGIN
    INSERT INTO Uniformes (talla, tipoUniforme, trabajadorId)
    VALUES (pTalla, pTipoUniforme, pTrabajadorId);
END //

CREATE OR REPLACE PROCEDURE pInsertarArea (
    IN pNombre VARCHAR(100),
    IN pNTrabajadoresNecesarios INT
)
BEGIN
    INSERT INTO Areas (nombre, nTrabajadoresNecesarios)
    VALUES (pNombre, pNTrabajadoresNecesarios);
END //

CREATE OR REPLACE PROCEDURE pInsertarFestivo (
    IN pNombre VARCHAR(150),
    IN pDia DATE
)
BEGIN
    INSERT INTO Festivos (nombre, dia)
    VALUES (pNombre, pDia);
END //

CREATE OR REPLACE PROCEDURE pInsertarGrado (
    IN pNumero INT,
    IN pDuracion INT
)
BEGIN
    INSERT INTO Grados (numero, duracion)
    VALUES (pNumero, pDuracion);
END //

CREATE OR REPLACE PROCEDURE pInsertarSituacion (
    IN pFechaInicio DATE
)
BEGIN
    INSERT INTO Situaciones (fechaInicio)
    VALUES (pFechaInicio);
END //

CREATE OR REPLACE PROCEDURE pInsertarSolicitable (
    IN pSituacionId INT
)
BEGIN
    INSERT INTO Solicitables (situacionId)
    VALUES (pSituacionId);
END //

CREATE OR REPLACE PROCEDURE pInsertarVacaciones (
    IN pSituacionId INT,
    IN pMes VARCHAR(20)
)
BEGIN
    INSERT INTO Vacaciones (situacionId, mes)
    VALUES (pSituacionId, pMes);
END //

CREATE OR REPLACE PROCEDURE pInsertarPermiso (
    IN pSituacionId INT,
    IN pFestivoId INT
)
BEGIN
    INSERT INTO Permisos (situacionId, festivoId)
    VALUES (pSituacionId, pFestivoId);
END //

CREATE OR REPLACE PROCEDURE pInsertarBaja (
    IN pSituacionId INT,
    IN pDuracion INT
)
BEGIN
    INSERT INTO Bajas (situacionId, duracion)
    VALUES (pSituacionId, COALESCE(pDuracion, DEFAULT(duracion)));
END //

CREATE OR REPLACE PROCEDURE pInsertarDescanso (
    IN pSituacionId INT
)
BEGIN
    INSERT INTO Descansos (situacionId)
    VALUES (pSituacionId);
END //

CREATE OR REPLACE PROCEDURE pInsertarFalta (
    IN pSituacionId INT
)
BEGIN
    INSERT INTO Faltas (situacionId)
    VALUES (pSituacionId);
END //

CREATE OR REPLACE PROCEDURE pInsertarLicencia (
    IN pSituacionId INT,
    IN pMotivo VARCHAR(255),
    IN pGradoId INT
)
BEGIN
    INSERT INTO Licencias (situacionId, motivo, gradoId)
    VALUES (pSituacionId, pMotivo, pGradoId);
END //

CREATE OR REPLACE PROCEDURE pInsertarTrabajo (
    IN pSituacionId INT,
    IN pFestivoId INT
)
BEGIN
    INSERT INTO Trabajos (situacionId, festivoId)
    VALUES (pSituacionId, pFestivoId);
END //

CREATE OR REPLACE PROCEDURE pInsertarSolicitud (
    IN pDiaSolicitado DATE,
    IN pEstadoSolicitud VARCHAR(20),
    IN pDiaDisfrutado DATE,
    IN pMotivoSolicitud VARCHAR(255),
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

CREATE OR REPLACE PROCEDURE pInsertarTrabajadorSolicitable (
    IN pTrabajadorId INT,
    IN pSituacionId INT
)
BEGIN
    INSERT INTO TrabajadoresSolicitables (trabajadorId, situacionId)
    VALUES (pTrabajadorId, pSituacionId);
END //

CREATE OR REPLACE PROCEDURE pInsertarTrabajadorFalta (
    IN pTrabajadorId INT,
    IN pSituacionId INT
)
BEGIN
    INSERT INTO TrabajadoresFaltas (trabajadorId, situacionId)
    VALUES (pTrabajadorId, pSituacionId);
END //

CREATE OR REPLACE PROCEDURE pInsertarTrabajadorDescanso (
    IN pTrabajadorId INT,
    IN pSituacionId INT
)
BEGIN
    INSERT INTO TrabajadoresDescansos (trabajadorId, situacionId)
    VALUES (pTrabajadorId, pSituacionId);
END //

CREATE OR REPLACE PROCEDURE pInsertarTrabajadorLicencia (
    IN pTrabajadorId INT,
    IN pSituacionId INT
)
BEGIN
    INSERT INTO TrabajadoresLicencias (trabajadorId, situacionId)
    VALUES (pTrabajadorId, pSituacionId);
END //

CREATE OR REPLACE PROCEDURE pInsertarTrabajadorTrabajo (
    IN pTrabajadorId INT,
    IN pSituacionId INT
)
BEGIN
    INSERT INTO TrabajadoresTrabajos (trabajadorId, situacionId)
    VALUES (pTrabajadorId, pSituacionId);
END //

CREATE OR REPLACE PROCEDURE pInsertarTrabajoArea (
    IN pSituacionId INT,
    IN pAreaId INT
)
BEGIN
    INSERT INTO TrabajosAreas (situacionId, areaId)
    VALUES (pSituacionId, pAreaId);
END //

DELIMITER ;

