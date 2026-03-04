CREATE TABLE sucursal (
    id_sucursal SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(200) NOT NULL,
    ciudad VARCHAR(100) NOT NULL
);

CREATE TABLE cliente (
    id_cliente SERIAL PRIMARY KEY,
    rut VARCHAR(12) UNIQUE NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100)
);

CREATE TABLE encomienda (
    id_encomienda SERIAL PRIMARY KEY,
    id_remitente INT REFERENCES cliente(id_cliente),
    id_destinatario INT REFERENCES cliente(id_cliente),
    descripcion TEXT,
    peso_kg NUMERIC(6,2)
);

CREATE TABLE envio (
    id_envio SERIAL PRIMARY KEY,
    id_encomienda INT UNIQUE REFERENCES encomienda(id_encomienda),
    id_sucursal_origen INT REFERENCES sucursal(id_sucursal),
    id_sucursal_destino INT REFERENCES sucursal(id_sucursal),
    fecha_despacho TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    costo_total NUMERIC(10,2)     
); --SQL encomienda

CREATE TABLE categoria (
    id_categoria SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE producto (
    id_producto SERIAL PRIMARY KEY,
    id_categoria INT REFERENCES categoria(id_categoria),
    nombre VARCHAR(100) NOT NULL,
    precio_actual NUMERIC(12,2) NOT NULL
);

CREATE TABLE pedido (
    id_pedido SERIAL PRIMARY KEY,
    id_cliente INT REFERENCES cliente_retail(id_cliente),
    fecha_pedido DATE DEFAULT CURRENT_DATE
);

CREATE TABLE detalle_pedido (
    id_pedido INT REFERENCES pedido(id_pedido),
    id_producto INT REFERENCES producto(id_producto),
    cantidad INT NOT NULL,
    precio_unitario_venta NUMERIC(12,2),
    PRIMARY KEY (id_pedido, id_producto)
);-- SQL retail

CREATE TABLE banco_cliente (
    id_cliente SERIAL PRIMARY KEY,
    rut VARCHAR(12) UNIQUE NOT NULL,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE tipo_cuenta (
    id_tipo SERIAL PRIMARY KEY,
    nombre_tipo VARCHAR(50) NOT NULL
);

CREATE TABLE cuenta (
    id_cuenta SERIAL PRIMARY KEY,
    id_cliente INT REFERENCES banco_cliente(id_cliente),
    id_tipo INT REFERENCES tipo_cuenta(id_tipo),
    saldo NUMERIC(15,2) DEFAULT 0
);

CREATE TABLE transaccion (
    id_transaccion SERIAL PRIMARY KEY,
    id_cuenta INT REFERENCES cuenta(id_cuenta),
    id_tipo_trans INT REFERENCES tipo_transaccion(id_tipo_trans),
    monto NUMERIC(15,2) NOT NULL,
    fecha_hora TIMESTAMP DEFAULT CURRENT_TIMESTAMP
); --SQL cuenta