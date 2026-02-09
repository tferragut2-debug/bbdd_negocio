CREATE DATABASE IF NOT EXISTS bbdd_gimnasio;
USE bbdd_gimnasio;

-- Tabla Cliente
CREATE TABLE Cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(80) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefono VARCHAR(15),
    fecha_alta DATE
);

-- Tabla Entrenador
CREATE TABLE Entrenador (
    id_entrenador INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    especialidad VARCHAR(50),
    email VARCHAR(100),
    telefono VARCHAR(15)
);

-- Tabla Clase
CREATE TABLE Clase (
    id_clase INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    horario VARCHAR(50),
    capacidad INT,
    id_entrenador INT,
    FOREIGN KEY (id_entrenador) REFERENCES Entrenador(id_entrenador)
);

-- Tabla intermedia Inscripcion
CREATE TABLE Inscripcion (
    id_inscripcion INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    id_clase INT,
    fecha_inscripcion DATE,
    estado VARCHAR(20),
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
    FOREIGN KEY (id_clase) REFERENCES Clase(id_clase)
);

-- Tabla Pago
CREATE TABLE Pago (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    fecha_pago DATE,
    importe DECIMAL(8,2),
    metodo_pago VARCHAR(30),
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);