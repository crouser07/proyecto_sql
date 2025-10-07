-- Creación de la base de datos para el sistema de gestión de hospital
CREATE DATABASE hospital;
USE hospital;

-- Tabla Departamentos: Almacena los departamentos del hospital
CREATE TABLE Departamentos (
    id_departamento INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    descripcion TEXT,
    -- Índice para búsquedas rápidas por nombre
    INDEX idx_nombre (nombre)
) COMMENT='Clasifica los departamentos del hospital';

-- Tabla Pacientes: Almacena información de los pacientes
CREATE TABLE Pacientes (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    identificacion VARCHAR(20) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    email VARCHAR(50),
    telefono VARCHAR(15),
    UNIQUE (identificacion)
) COMMENT='Registra datos personales de los pacientes';

-- Tabla Médicos: Almacena información de los médicos
CREATE TABLE Médicos (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    id_departamento INT NOT NULL,
    especialidad VARCHAR(50) NOT NULL,
    email VARCHAR(50),
    FOREIGN KEY (id_departamento) REFERENCES Departamentos(id_departamento)
) COMMENT='Registra datos de los médicos del hospital';

-- Tabla Citas: Gestiona las citas médicas
CREATE TABLE Citas (
    id_cita INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT NOT NULL,
    id_medico INT NOT NULL,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    estado VARCHAR(20) NOT NULL DEFAULT 'Programada',
    FOREIGN KEY (id_paciente) REFERENCES Pacientes(id_paciente),
    FOREIGN KEY (id_medico) REFERENCES Médicos(id_medico),
    INDEX idx_fecha_hora (fecha, hora)
) COMMENT='Administra las citas médicas programadas';

-- Tabla Historias_Clínicas: Registra el historial médico de los pacientes
CREATE TABLE Historias_Clínicas (
    id_historia INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT NOT NULL,
    id_medico INT NOT NULL,
    fecha DATE NOT NULL,
    diagnostico TEXT NOT NULL,
    tratamiento TEXT,
    FOREIGN KEY (id_paciente) REFERENCES Pacientes(id_paciente),
    FOREIGN KEY (id_medico) REFERENCES Médicos(id_medico),
    INDEX idx_fecha (fecha)
) COMMENT='Almacena los registros médicos de los pacientes';