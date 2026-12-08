DROP TABLE IF EXISTS TrabajosAreas;
DROP TABLE IF EXISTS TrabajadoresTrabajos;
DROP TABLE IF EXISTS TrabajadoresLicencias;
DROP TABLE IF EXISTS TrabajadoresDescansos;
DROP TABLE IF EXISTS TrabajadoresFaltas;
DROP TABLE IF EXISTS TrabajadoresSolicitables;
DROP TABLE IF EXISTS Tarjetas;
DROP TABLE IF EXISTS Solicitudes;
DROP TABLE IF EXISTS Trabajos;
DROP TABLE IF EXISTS Licencias;
DROP TABLE IF EXISTS Faltas;
DROP TABLE IF EXISTS Descansos;
DROP TABLE IF EXISTS Bajas;
DROP TABLE IF EXISTS Permisos;
DROP TABLE IF EXISTS Vacaciones;
DROP TABLE IF EXISTS Solicitables;
DROP TABLE IF EXISTS Situaciones;
DROP TABLE IF EXISTS Grados;
DROP TABLE IF EXISTS Festivos;
DROP TABLE IF EXISTS Areas;
DROP TABLE IF EXISTS Uniformes;
DROP TABLE IF EXISTS Contratos;
DROP TABLE IF EXISTS Trabajadores;

-- 1. ENTIDADES

CREATE TABLE Trabajadores (
    trabajadorId INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(150) NOT NULL,
    dni VARCHAR(9) NOT NULL UNIQUE,
    tipoTrabajador VARCHAR(20) NOT NULL,
    nPermisosDisfrutados INT NULL DEFAULT 0,
    nPermisosPendientes INT NULL DEFAULT 14,
    CHECK (tipoTrabajador IN ('fijo', 'temporal', 'sustituto', 'refuerzo')),
    CHECK (
        (nPermisosDisfrutados IS NULL OR nPermisosDisfrutados >= 0) AND
        (nPermisosPendientes IS NULL OR nPermisosPendientes >= 0) AND
        (COALESCE(nPermisosDisfrutados, 0) + COALESCE(nPermisosPendientes, 0) <= 14)
    )
);

CREATE TABLE Contratos (
    contratoId INT PRIMARY KEY AUTO_INCREMENT,
    fechaInicio DATE NOT NULL,
    fechaFin DATE NOT NULL,
    trabajadorId INT NOT NULL,
    CHECK (fechaFin >= fechaInicio),
    FOREIGN KEY (trabajadorId) REFERENCES Trabajadores(trabajadorId)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Uniformes (
    uniformeId INT PRIMARY KEY AUTO_INCREMENT,
    talla VARCHAR(20) NOT NULL,
    tipoUniforme VARCHAR(20) NOT NULL,
    trabajadorId INT NULL,
    CHECK (tipoUniforme IN ('casaca', 'pantalon', 'polo', 'chaleco', 'camisa')),
    FOREIGN KEY (trabajadorId) REFERENCES Trabajadores(trabajadorId)
        ON UPDATE CASCADE ON DELETE SET NULL
);

CREATE TABLE Areas (
    areaId INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    nTrabajadoresNecesarios INT NOT NULL,
    CHECK (nTrabajadoresNecesarios > 0)
);

CREATE TABLE Festivos (
    festivoId INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(150) NOT NULL,
    dia DATE NOT NULL UNIQUE
);

CREATE TABLE Grados (
    gradoId INT PRIMARY KEY AUTO_INCREMENT,
    numero INT NOT NULL UNIQUE,
    duracion INT NOT NULL,
    CHECK (
        (numero = 1 AND duracion = 5) OR
        (numero = 2 AND duracion = 3) OR
        (numero = 0 AND duracion = 1)
    )
);

-- 2. JERARQUÍA SITUACIONES

CREATE TABLE Situaciones (
    situacionId INT PRIMARY KEY AUTO_INCREMENT,
    fechaInicio DATE NOT NULL
);

CREATE TABLE Solicitables (
    situacionId INT PRIMARY KEY,
    FOREIGN KEY (situacionId) REFERENCES Situaciones(situacionId)
        ON DELETE CASCADE
);

CREATE TABLE Vacaciones (
    situacionId INT PRIMARY KEY,
    mes VARCHAR(20) NOT NULL,
    CHECK (mes IN ('julio', 'agosto', 'septiembre')),
    FOREIGN KEY (situacionId) REFERENCES Solicitables(situacionId)
        ON DELETE CASCADE
);

CREATE TABLE Permisos (
    situacionId INT PRIMARY KEY,
    festivoId INT NOT NULL,
    FOREIGN KEY (situacionId) REFERENCES Solicitables(situacionId)
        ON DELETE CASCADE,
    FOREIGN KEY (festivoId) REFERENCES Festivos(festivoId)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Bajas (
    situacionId INT PRIMARY KEY,
    duracion INT NULL DEFAULT 1,
    CHECK (duracion IS NULL OR duracion > 0),
    FOREIGN KEY (situacionId) REFERENCES Solicitables(situacionId)
        ON DELETE CASCADE
);

CREATE TABLE Descansos (
    situacionId INT PRIMARY KEY,
    FOREIGN KEY (situacionId) REFERENCES Situaciones(situacionId)
        ON DELETE CASCADE
);

CREATE TABLE Faltas (
    situacionId INT PRIMARY KEY,
    FOREIGN KEY (situacionId) REFERENCES Situaciones(situacionId)
        ON DELETE CASCADE
);

CREATE TABLE Licencias (
    situacionId INT PRIMARY KEY,
    motivo VARCHAR(255) NOT NULL,
    gradoId INT NOT NULL,
    FOREIGN KEY (situacionId) REFERENCES Situaciones(situacionId)
        ON DELETE CASCADE,
    FOREIGN KEY (gradoId) REFERENCES Grados(gradoId)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Trabajos (
    situacionId INT PRIMARY KEY,
    festivoId INT NULL,
    FOREIGN KEY (situacionId) REFERENCES Situaciones(situacionId)
        ON DELETE CASCADE,
    FOREIGN KEY (festivoId) REFERENCES Festivos(festivoId)
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- 3. CLASES ASOCIATIVAS

CREATE TABLE Solicitudes (
    solicitudId INT PRIMARY KEY AUTO_INCREMENT,
    diaSolicitado DATE NOT NULL,
    estadoSolicitud VARCHAR(20) NOT NULL DEFAULT 'pendiente',
    diaDisfrutado DATE NULL,
    motivoSolicitud VARCHAR(255) NOT NULL,
    situacionId INT NOT NULL,
    trabajadorId INT NOT NULL,
    CHECK (estadoSolicitud IN ('pendiente', 'aceptado', 'rechazado')),
    CHECK (diaDisfrutado IS NULL OR diaDisfrutado >= diaSolicitado),
    FOREIGN KEY (situacionId) REFERENCES Solicitables(situacionId)
        ON DELETE CASCADE,
    FOREIGN KEY (trabajadorId) REFERENCES Trabajadores(trabajadorId)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Tarjetas (
    tarjetaId INT PRIMARY KEY AUTO_INCREMENT,
    fechaEntrada DATE NOT NULL,
    fechaSalida DATE NOT NULL,
    horaEntrada TIME NOT NULL,
    horaSalida TIME NOT NULL,
    situacionId INT NOT NULL,
    trabajadorId INT NOT NULL,
    areaId INT NOT NULL,
    CHECK (
        fechaSalida > fechaEntrada OR
        (fechaSalida = fechaEntrada AND horaSalida > horaEntrada)
    ),
    FOREIGN KEY (situacionId) REFERENCES Trabajos(situacionId)
        ON DELETE CASCADE,
    FOREIGN KEY (trabajadorId) REFERENCES Trabajadores(trabajadorId)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (areaId) REFERENCES Areas(areaId)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 4. ASOCIACIONES [N..M]

CREATE TABLE TrabajadoresSolicitables (
    trabajadorSolicitableId INT PRIMARY KEY AUTO_INCREMENT,
    trabajadorId INT NOT NULL,
    situacionId INT NOT NULL,
    UNIQUE (trabajadorId, situacionId),
    FOREIGN KEY (trabajadorId) REFERENCES Trabajadores(trabajadorId)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (situacionId) REFERENCES Solicitables(situacionId)
        ON DELETE CASCADE
);

CREATE TABLE TrabajadoresFaltas (
    trabajadoresFaltasId INT PRIMARY KEY AUTO_INCREMENT,
    trabajadorId INT NOT NULL,
    situacionId INT NOT NULL,
    UNIQUE (trabajadorId, situacionId),
    FOREIGN KEY (trabajadorId) REFERENCES Trabajadores(trabajadorId)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (situacionId) REFERENCES Faltas(situacionId)
        ON DELETE CASCADE
);

CREATE TABLE TrabajadoresDescansos (
    trabajadoresDescansosId INT PRIMARY KEY AUTO_INCREMENT,
    trabajadorId INT NOT NULL,
    situacionId INT NOT NULL,
    UNIQUE (trabajadorId, situacionId),
    FOREIGN KEY (trabajadorId) REFERENCES Trabajadores(trabajadorId)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (situacionId) REFERENCES Descansos(situacionId)
        ON DELETE CASCADE
);

CREATE TABLE TrabajadoresLicencias (
    trabajadoresLicenciasId INT PRIMARY KEY AUTO_INCREMENT,
    trabajadorId INT NOT NULL,
    situacionId INT NOT NULL,
    UNIQUE (trabajadorId, situacionId),
    FOREIGN KEY (trabajadorId) REFERENCES Trabajadores(trabajadorId)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (situacionId) REFERENCES Licencias(situacionId)
        ON DELETE CASCADE
);

CREATE TABLE TrabajadoresTrabajos (
    trabajadoresTrabajosId INT PRIMARY KEY AUTO_INCREMENT,
    trabajadorId INT NOT NULL,
    situacionId INT NOT NULL,
    UNIQUE (trabajadorId, situacionId),
    FOREIGN KEY (trabajadorId) REFERENCES Trabajadores(trabajadorId)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (situacionId) REFERENCES Trabajos(situacionId)
        ON DELETE CASCADE
);

CREATE TABLE TrabajosAreas (
    trabajadoresAreasId INT PRIMARY KEY AUTO_INCREMENT,
    situacionId INT NOT NULL,
    areaId INT NOT NULL,
    UNIQUE (situacionId, areaId),
    FOREIGN KEY (situacionId) REFERENCES Trabajos(situacionId)
        ON DELETE CASCADE,
    FOREIGN KEY (areaId) REFERENCES Areas(areaId)
        ON UPDATE CASCADE ON DELETE RESTRICT
);