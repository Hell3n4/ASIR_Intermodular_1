
CREATE DATABASE OceanSafe_DB;
USE OceanSafe_DB;

-- 1. DEPARTAMENTOS 
CREATE TABLE Departamentos (
    id_depto INT PRIMARY KEY AUTO_INCREMENT,
    nombre_depto VARCHAR(50) NOT NULL,
    planta ENUM('Baja', 'Primera') NOT NULL,
    presupuesto_anual DECIMAL(12,2) DEFAULT 0.00
);

-- 2. EMPLEADOS (Datos personales y RRHH)
CREATE TABLE Empleados (
    id_empleado INT PRIMARY KEY AUTO_INCREMENT,
    dni VARCHAR(9) UNIQUE NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    telefono VARCHAR(15),
    direccion VARCHAR(255),
    fecha_nacimiento DATE,
    fecha_alta TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    iban VARCHAR(34), -- Cuenta bancaria
    id_depto INT,
    FOREIGN KEY (id_depto) REFERENCES Departamentos(id_depto)
);

-- 3. CONTRATOS Y SALARIOS 
CREATE TABLE Contratos (
    id_contrato INT PRIMARY KEY AUTO_INCREMENT,
    id_empleado INT,
    salario_base DECIMAL(10,2) NOT NULL CHECK (salario_base > 0),
    bonus_peligrosidad DECIMAL(10,2) DEFAULT 0.00, -- Plus por trabajar en el mar
    tipo_contrato ENUM('Indefinido', 'Temporal', 'Practicas') DEFAULT 'Indefinido',
    FOREIGN KEY (id_empleado) REFERENCES Empleados(id_empleado) ON DELETE CASCADE
);

-- 4. TÉCNICOS (Perfil profesional vinculado al empleado)
-- Un empleado "es" un técnico si está en esta tabla
CREATE TABLE Tecnicos (
    id_tecnico VARCHAR(10) PRIMARY KEY, -- El TEC-01 de tu XML
    id_empleado INT,
    especialidad VARCHAR(100),
    nivel_acceso INT DEFAULT 1, -- Nivel de privilegios en la red
    FOREIGN KEY (id_empleado) REFERENCES Empleados(id_empleado)
);

-- 5. ZONAS (Ubicaciones GPS para Google Maps o similar)
CREATE TABLE Zonas (
    id_zona INT PRIMARY KEY AUTO_INCREMENT,
    nombre_zona VARCHAR(100) NOT NULL,
    latitud DECIMAL(10, 8),
    longitud DECIMAL(11, 8)
);

-- 6. DISPOSITIVOS 
CREATE TABLE Dispositivos (
    id_dispositivo VARCHAR(20) PRIMARY KEY, 
    nombre_dispositivo VARCHAR(100),
    tipo VARCHAR(50) NOT NULL,
    estado ENUM('activo', 'mantenimiento', 'alerta') DEFAULT 'activo',
    coste_mensual_mant DECIMAL(8,2) DEFAULT 0.00,
    id_zona INT,
    id_tecnico VARCHAR(10),
    FOREIGN KEY (id_zona) REFERENCES Zonas(id_zona),
    FOREIGN KEY (id_tecnico) REFERENCES Tecnicos(id_tecnico)
);

-- 7. Historial de accesos al sistema (Logs)
CREATE TABLE Logs_Acceso (
    id_log INT PRIMARY KEY AUTO_INCREMENT,
    id_tecnico VARCHAR(10),
    ip_origen VARCHAR(15), -- Aquí usaremos las IPs de tu Packet Tracer
    fecha_conexion DATETIME DEFAULT CURRENT_TIMESTAMP,
    exitoso BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_tecnico) REFERENCES Tecnicos(id_tecnico)
);

-- 8. ALERTAS (Historial de incidencias de dispositivos)
CREATE TABLE Alertas (
    id_alerta INT PRIMARY KEY AUTO_INCREMENT,
    id_dispositivo VARCHAR(20),
    mensaje TEXT NOT NULL,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_dispositivo) REFERENCES Dispositivos(id_dispositivo)
);

-- Datos de las tablas
INSERT INTO Departamentos (nombre_depto, planta, presupuesto_anual) VALUES 
('Recepción', 'Baja', 45000.00),
('Administración', 'Baja', 90000.00),
('Dirección', 'Baja', 120000.00),
('CPD (Sistemas)', 'Baja', 250000.00),
('Desarrollo', 'Primera', 350000.00),
('Soporte Técnico', 'Primera', 180000.00),
('Formación', 'Primera', 60000.00);

INSERT INTO Empleados (dni, nombre, apellidos, telefono, direccion, id_depto) VALUES 
('45332211A', 'Airam', 'González Dorta', '600111222', 'Av. Colón 12, Puerto de la Cruz', 6),
('45332211B', 'Beatriz', 'Falcón Ruiz', '600222333', 'Calle Iriarte 5, La Orotava', 5),
('45332211C', 'Marcos', 'Darias Lima', '600333444', 'San Telmo 1, Puerto de la Cruz', 4),
('45332211D', 'Gara', 'Hernández Paz', '600444555', 'Calle Nueva 10, Realejos', 3),
('45332211E', 'Jonay', 'Méndez Ramos', '600555666', 'Calle Larga 2, Icod', 5),
('45332211F', 'Yaiza', 'Pérez Mesa', '600666777', 'Av. Venezuela 4, Puerto de la Cruz', 1),
('45332211G', 'Yeray', 'Sosa Castro', '600777888', 'Calle El Pozo 8, Santa Úrsula', 2),
('45332211H', 'Atteneri', 'Díaz Bello', '600888999', 'Calle Mayor 15, Tacoronte', 5),
('45332211I', 'Nauzet', 'García León', '611000111', 'Calle Arena 3, Puerto de la Cruz', 6),
('45332211J', 'Idaira', 'Rodríguez Gil', '611222333', 'Edif. Alga, Playa Jardín', 6),
('45332211K', 'Carlos', 'Ruiz Marín', '611444555', 'Calle Nieves 7, La Laguna', 5),
('45332211L', 'Lucía', 'Blanco Sanz', '611666777', 'Calle Real 12, S/C Tenerife', 2),
('45332211M', 'Rayco', 'Afonso Cruz', '611888999', 'Caserío El Drago, Icod', 4),
('45332211N', 'Elena', 'Vázquez Mora', '622000111', 'Calle Tigre 9, Puerto de la Cruz', 5),
('45332211O', 'Samuel', 'Guerra Toste', '622222333', 'Calle El Sol 1, La Orotava', 7),
('45332211P', 'Carla', 'Santos Rey', '622444555', 'Av. Familia Bethencourt, Puerto de la Cruz', 6),
('45332211Q', 'Hugo', 'López Vega', '622666777', 'Calle La Hoya 5, Puerto de la Cruz', 1),
('45332211R', 'Sara', 'Crespo Soler', '622888999', 'Calle Cupido 10, Los Silos', 5),
('45332211S', 'Mateo', 'Navarro Gil', '633000111', 'Calle Blanco 14, Puerto de la Cruz', 4),
('45332211T', 'Nerea', 'Marrero Cid', '633222333', 'Urb. La Paz, Puerto de la Cruz', 5),
('45332211U', 'Iván', 'Espinosa Val', '633444555', 'Calle Zamora 22, Realejos', 6),
('45332211V', 'Julia', 'Ortega Diez', '633666777', 'Calle Muelle 4, Puerto de la Cruz', 2),
('45332211W', 'Diego', 'Rojas Soto', '633888999', 'Calle San Juan 1, Garachico', 5),
('45332211X', 'Alba', 'Peña Flores', '644000111', 'Calle Esquivel 3, Puerto de la Cruz', 3),
('45332211Y', 'Álvaro', 'Gómez Jurado', '644222333', 'Calle Quintana 11, Puerto de la Cruz', 7);

INSERT INTO Contratos (id_empleado, salario_base, bonus_peligrosidad, tipo_contrato) VALUES 
(1, 1800.00, 200.00, 'Indefinido'), (2, 2400.00, 0.00, 'Indefinido'), 
(3, 2600.00, 150.00, 'Indefinido'), (4, 3500.00, 0.00, 'Indefinido'),
(5, 2300.00, 0.00, 'Temporal'), (6, 1200.00, 0.00, 'Indefinido'),
(7, 1600.00, 0.00, 'Indefinido'), (8, 2400.00, 0.00, 'Indefinido'),
(9, 1800.00, 200.00, 'Indefinido'), (10, 1750.00, 200.00, 'Temporal'),
(11, 2200.00, 0.00, 'Indefinido'), (12, 1650.00, 0.00, 'Indefinido'),
(13, 2700.00, 300.00, 'Indefinido'), (14, 2100.00, 0.00, 'Practicas'),
(15, 1900.00, 0.00, 'Indefinido'), (16, 1700.00, 200.00, 'Temporal'),
(17, 1250.00, 0.00, 'Indefinido'), (18, 2250.00, 0.00, 'Indefinido'),
(19, 2800.00, 400.00, 'Indefinido'), (20, 2300.00, 0.00, 'Indefinido'),
(21, 1850.00, 200.00, 'Indefinido'), (22, 1600.00, 0.00, 'Indefinido'),
(23, 2150.00, 0.00, 'Temporal'), (24, 3600.00, 0.00, 'Indefinido'),
(25, 1800.00, 0.00, 'Practicas');

INSERT INTO Tecnicos (id_tecnico, id_empleado, especialidad, nivel_acceso) VALUES 
('TEC-01', 1, 'Ciberseguridad Marítima', 3),
('TEC-02', 2, 'Hardware Ambiental', 2),
('TEC-03', 3, 'Administración de Redes CPD', 5),
('TEC-04', 5, 'Desarrollo FullStack', 2),
('TEC-05', 9, 'Mantenimiento de Boyas', 1);

INSERT INTO Zonas (nombre_zona, latitud, longitud) VALUES 
('Litoral Playa Jardín', 28.41810000, -16.55810000),
('Puerto Pesquero', 28.41920000, -16.55100000),
('Lago Martiánez', 28.41980000, -16.54350000);

INSERT INTO Dispositivos (id_dispositivo, nombre_dispositivo, tipo, estado, coste_mensual_mant, id_zona, id_tecnico_resp) VALUES 
('SN-001', 'Boya AquaGuard v2.0', 'boya_marina', 'activo', 45.50, 1, 'TEC-01'),
('SN-002', 'Boya Alerta Firmware', 'boya_marina', 'alerta', 45.50, 1, 'TEC-01'),
('SN-003', 'Estación AirSafe', 'estacion_aire', 'mantenimiento', 30.00, 2, 'TEC-02'),
('SN-004', 'Cámara Térmica AI', 'vision_marina', 'activo', 60.00, 3, 'TEC-04'),
('SN-005', 'Nodo Ciberseguridad CPD', 'firewall_hw', 'activo', 0.00, 2, 'TEC-03');

INSERT INTO Logs_Acceso (id_tecnico, ip_origen, exitoso) VALUES 
('TEC-01', '192.168.10.15', 1), -- Airam desde la VLAN de Admin
('TEC-02', '192.168.50.20', 1), -- Beatriz desde Soporte
('TEC-03', '192.168.60.5', 1),  -- Marcos desde el CPD
('TEC-01', '10.0.0.5', 0),      -- Intento fallido desde una IP externa (¡Alerta!)
('TEC-04', '192.168.50.21', 1);

INSERT INTO Alertas (id_dispositivo, mensaje) VALUES 
('SN-002', 'Intento de acceso no autorizado detectado en firmware'),
('SN-003', 'Revisión periódica: limpieza de filtros de aire salino');


-- Gestion de Usuarios:

-- 1. Crear los usuarios 
CREATE USER 'admin_oceansafe'@'localhost' IDENTIFIED BY 'Admin123!';
CREATE USER 'tecnico_user'@'localhost' IDENTIFIED BY 'Tecnico2026!';
CREATE USER 'rrhh_user'@'localhost' IDENTIFIED BY 'RRHH_Safe!';

-- 2. Permisos para el ADMINISTRADOR (Todo)
GRANT ALL PRIVILEGES ON OceanSafe_DB.* TO 'admin_oceansafe'@'localhost';

-- 3. Permisos para el TÉCNICO
-- Solo lectura en infraestructura y escritura en logs/alertas
GRANT SELECT ON OceanSafe_DB.Zonas TO 'tecnico_user'@'localhost';
GRANT SELECT ON OceanSafe_DB.Dispositivos TO 'tecnico_user'@'localhost';
GRANT SELECT ON OceanSafe_DB.Tecnicos TO 'tecnico_user'@'localhost';
GRANT INSERT, SELECT ON OceanSafe_DB.Logs_Acceso TO 'tecnico_user'@'localhost';
GRANT INSERT, SELECT ON OceanSafe_DB.Alertas TO 'tecnico_user'@'localhost';

-- 4. Permisos para RRHH
-- Solo puede tocar lo relacionado con personas y dinero
GRANT SELECT, INSERT, UPDATE ON OceanSafe_DB.Empleados TO 'rrhh_user'@'localhost';
GRANT SELECT, INSERT, UPDATE ON OceanSafe_DB.Contratos TO 'rrhh_user'@'localhost';
GRANT SELECT ON OceanSafe_DB.Departamentos TO 'rrhh_user'@'localhost';

-- 5. Aplicar cambios
FLUSH PRIVILEGES;