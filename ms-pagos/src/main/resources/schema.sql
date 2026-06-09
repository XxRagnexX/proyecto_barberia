CREATE TABLE IF NOT EXISTS metodos_pago (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    activo BOOLEAN
);

CREATE TABLE IF NOT EXISTS metodos_pago_sucursal (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_sucursal BIGINT NOT NULL,
    id_metodo_pago BIGINT NOT NULL
);

CREATE TABLE IF NOT EXISTS reportes (
    id_del_reporte BIGINT AUTO_INCREMENT PRIMARY KEY,
    tipo_de_reporte VARCHAR(255) NOT NULL,
    total_de_ingresos_calculado DOUBLE NOT NULL,
    fecha_del_reporte DATE,
    resumen_del_reporte VARCHAR(2000)
);
