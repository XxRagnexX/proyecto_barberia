CREATE TABLE IF NOT EXISTS clientes (
    id_del_cliente BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre_del_cliente VARCHAR(255) NOT NULL,
    apellido_del_cliente VARCHAR(255) NOT NULL,
    email_del_cliente VARCHAR(255) UNIQUE NOT NULL,
    telefono_del_cliente VARCHAR(255),
    fecha_registro DATE
);

CREATE TABLE IF NOT EXISTS citas (
    id_de_la_cita BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_del_cliente_que_agenda BIGINT NOT NULL,
    id_del_barbero_asignado BIGINT NOT NULL,
    id_del_servicio_solicitado BIGINT NOT NULL,
    fecha_de_la_cita DATE NOT NULL,
    hora_de_inicio TIME NOT NULL,
    estado_de_la_cita VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS citas_resumen (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_cliente BIGINT NOT NULL,
    total_citas INT NOT NULL
);

CREATE TABLE IF NOT EXISTS resenas (
    id_de_la_resena BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_del_cliente_que_opina BIGINT NOT NULL,
    id_del_barbero_evaluado BIGINT NOT NULL,
    calificacion_de_estrellas INT NOT NULL,
    comentario_del_cliente VARCHAR(1000),
    fecha_de_la_resena DATE
);

CREATE TABLE IF NOT EXISTS resenas_resumen (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_barbero BIGINT NOT NULL,
    total_resenas INT NOT NULL,
    promedio_estrellas DOUBLE
);

CREATE TABLE IF NOT EXISTS facturas (
    id_de_la_factura BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_de_la_cita_facturada BIGINT NOT NULL,
    monto_total_cobrado DOUBLE NOT NULL,
    metodo_de_pago VARCHAR(255),
    fecha_y_hora_de_emision TIMESTAMP
);
