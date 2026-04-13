-- ============================================================
-- Script SQL - UMATA Ventaquemada
-- Programa ADSO · SENA Centro CIMM Boyacá · 2026
-- Actividad 1: Creación de BD + Tabla + Datos de prueba
-- ============================================================

-- 1. Crear y seleccionar la base de datos
DROP DATABASE IF EXISTS umata_ventaquemada;
CREATE DATABASE umata_ventaquemada
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_spanish_ci;

USE umata_ventaquemada;

-- 2. Crear tabla productores
CREATE TABLE productores (
    id                  INT             AUTO_INCREMENT PRIMARY KEY,
    nombres             VARCHAR(80)     NOT NULL,
    apellidos           VARCHAR(80)     NOT NULL,
    cedula              VARCHAR(20)     NOT NULL UNIQUE,
    vereda              VARCHAR(80)     NOT NULL,
    telefono            VARCHAR(20)     NOT NULL,
    correo              VARCHAR(100)    NULL,
    producto_principal  VARCHAR(40)     NOT NULL
                        COMMENT 'papa, cebolla, zanahoria, arveja, otro',
    hectareas           DECIMAL(6,2)    NOT NULL,
    tiene_riego         TINYINT(1)      NOT NULL DEFAULT 0
                        COMMENT '1=Si, 0=No',
    observaciones       VARCHAR(300)    NULL,
    fecha_registro      DATETIME        DEFAULT NOW()
);

-- 3. Insertar 5 datos de prueba
INSERT INTO productores
    (nombres, apellidos, cedula, vereda, telefono, correo,
     producto_principal, hectareas, tiene_riego, observaciones)
VALUES
    ('Carlos Andrés',  'Suárez Pedraza',   '7654321',  'Gaunza Arriba',      '3101234567',
     'carlos.suarez@correo.com',   'papa',      3.50, 1,
     'Productor con riego por aspersión. Solicita asistencia en control de gota.'),

    ('María Esperanza','Rodríguez Cárdenas','5512378',  'Puente Piedra',      '3209876543',
     NULL,                                              'cebolla',   1.75, 0,
     'Cultivo en ladera. Requiere análisis de suelos pendiente.'),

    ('Jorge Enrique',  'Vargas Niño',       '9988776',  'Gaunza Abajo',       '3154445566',
     'jvargas@gmail.com',          'zanahoria', 2.20, 1,
     'Agricultor con 15 años de experiencia. Usa abono orgánico propio.'),

    ('Luz Marina',     'Pineda Castillo',   '3345678',  'Paramo de Guerrero', '3002223344',
     NULL,                                              'arveja',    0.80, 0,
     'Productora nueva. Primera visita de asistencia técnica realizada.'),

    ('Hernando',       'Torres Ospina',     '6677889',  'Recycue',            '3178889900',
     'htorres_recycue@hotmail.com','papa',      5.00, 1,
     'Mayor productor de la vereda. Interesado en certificación de buenas prácticas agrícolas.');

-- 4. Verificación rápida
SELECT
    id,
    CONCAT(nombres, ' ', apellidos) AS nombre_completo,
    cedula,
    vereda,
    producto_principal,
    CONCAT(hectareas, ' ha')        AS area,
    IF(tiene_riego, 'Sí', 'No')     AS riego,
    DATE_FORMAT(fecha_registro, '%d/%m/%Y %H:%i') AS registrado
FROM productores
ORDER BY id;
