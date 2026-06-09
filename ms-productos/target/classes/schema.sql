CREATE TABLE IF NOT EXISTS productos (
    id_del_producto BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre_del_producto VARCHAR(255) NOT NULL,
    cantidad_en_stock INT NOT NULL,
    precio_unitario_del_producto DOUBLE NOT NULL
);

CREATE TABLE IF NOT EXISTS productos_sucursal (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_sucursal BIGINT NOT NULL,
    id_producto BIGINT NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE IF NOT EXISTS proveedores (
    id_del_proveedor BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre_del_proveedor VARCHAR(255) NOT NULL,
    email_de_contacto VARCHAR(255),
    telefono_de_contacto VARCHAR(255),
    producto_que_nos_provee VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS promociones (
    id_de_la_promocion BIGINT AUTO_INCREMENT PRIMARY KEY,
    descripcion_de_la_promocion VARCHAR(500),
    porcentaje_de_descuento INT NOT NULL,
    fecha_inicio_de_promocion DATE,
    fecha_fin_de_promocion DATE
);
