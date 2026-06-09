CREATE TABLE IF NOT EXISTS barberos (
    id_del_barbero BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre_del_barbero VARCHAR(255) NOT NULL,
    especialidad_del_barbero VARCHAR(255),
    esta_activo BOOLEAN
);

CREATE TABLE IF NOT EXISTS servicios (
    id_del_servicio BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre_del_servicio VARCHAR(255) NOT NULL,
    precio_del_servicio DOUBLE NOT NULL,
    duracion_en_minutos INT
);

CREATE TABLE IF NOT EXISTS servicios_barbero (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_barbero BIGINT NOT NULL,
    id_servicio BIGINT NOT NULL,
    disponible BOOLEAN
);

CREATE TABLE IF NOT EXISTS empleados (
    id_del_empleado BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(255) NOT NULL,
    cargo_en_la_barberia VARCHAR(255),
    salario_mensual DOUBLE,
    fecha_de_contrato DATE
);

CREATE TABLE IF NOT EXISTS sucursales (
    id_de_la_sucursal BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre_de_la_sucursal VARCHAR(255) NOT NULL,
    direccion_completa VARCHAR(500),
    telefono_de_la_sucursal VARCHAR(255),
    esta_abierta BOOLEAN
);
