-- ============================================================
-- 1. TABLA DEPARTAMENTO
-- ============================================================

CREATE TABLE departamento (
    id_departamento SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion TEXT
);

-- ============================================================
-- 2. TABLA EMPLEADO
-- ============================================================

CREATE TABLE empleado (
    id_empleado SERIAL PRIMARY KEY,
    id_departamento INTEGER NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    dpi VARCHAR(20) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    correo VARCHAR(100) UNIQUE,
    direccion VARCHAR(150),
    rol VARCHAR(50) NOT NULL,
    fecha_contratacion DATE NOT NULL,
    salario NUMERIC(12,2) NOT NULL,
    CONSTRAINT chk_salario_empleado
        CHECK (salario >= 0),
    CONSTRAINT fk_empleado_departamento
        FOREIGN KEY (id_departamento)
        REFERENCES departamento(id_departamento)
);

-- ============================================================
-- 3. TABLA CLIENTE
-- ============================================================

CREATE TABLE cliente (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    dpi VARCHAR(20) UNIQUE,
    telefono VARCHAR(20),
    correo VARCHAR(100) UNIQUE,
    direccion VARCHAR(150),
    fecha_registro DATE NOT NULL DEFAULT CURRENT_DATE
);

-- ============================================================
-- 4. TABLA VEHICULO
-- ============================================================

CREATE TABLE vehiculo (
    id_vehiculo SERIAL PRIMARY KEY,
    vin VARCHAR(17) NOT NULL UNIQUE,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    anio INTEGER NOT NULL,
    color VARCHAR(30),
    kilometraje INTEGER NOT NULL DEFAULT 0,
    precio NUMERIC(12,2) NOT NULL,
    estado VARCHAR(10) NOT NULL,
    disponible BOOLEAN NOT NULL DEFAULT TRUE,
    fecha_ingreso DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT chk_anio_vehiculo
        CHECK (anio BETWEEN 1900 AND 2100),
    CONSTRAINT chk_kilometraje
        CHECK (kilometraje >= 0),
    CONSTRAINT chk_precio_vehiculo
        CHECK (precio > 0),
    CONSTRAINT chk_estado_vehiculo
        CHECK (estado IN ('Nuevo', 'Usado'))
);

-- ============================================================
-- 5. TABLA VENTA
-- ============================================================

CREATE TABLE venta (
    id_venta SERIAL PRIMARY KEY,
    id_cliente INTEGER NOT NULL,
    id_vehiculo INTEGER NOT NULL UNIQUE,
    id_empleado INTEGER NOT NULL,
    fecha_venta DATE NOT NULL DEFAULT CURRENT_DATE,
    precio_venta NUMERIC(12,2) NOT NULL,
    porcentaje_comision NUMERIC(5,2) NOT NULL DEFAULT 0,
    comision NUMERIC(12,2) NOT NULL DEFAULT 0,
    metodo_pago VARCHAR(30) NOT NULL,
    CONSTRAINT chk_precio_venta
        CHECK (precio_venta > 0),
    CONSTRAINT chk_porcentaje_comision
        CHECK (porcentaje_comision BETWEEN 0 AND 100),
    CONSTRAINT chk_comision
        CHECK (comision >= 0),
    CONSTRAINT chk_metodo_pago
        CHECK (
            metodo_pago IN (
                'Efectivo',
                'Tarjeta',
                'Transferencia',
                'Financiamiento'
            )
        ),
    CONSTRAINT fk_venta_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente),
    CONSTRAINT fk_venta_vehiculo
        FOREIGN KEY (id_vehiculo)
        REFERENCES vehiculo(id_vehiculo),
    CONSTRAINT fk_venta_empleado
        FOREIGN KEY (id_empleado)
        REFERENCES empleado(id_empleado)
);

-- ============================================================
-- 6. TABLA SERVICIO
-- ============================================================

CREATE TABLE servicio (
    id_servicio SERIAL PRIMARY KEY,
    id_vehiculo INTEGER NOT NULL,
    tipo_servicio VARCHAR(80) NOT NULL,
    descripcion TEXT,
    fecha_servicio DATE NOT NULL,
    fecha_finalizacion DATE,
    costo NUMERIC(12,2) NOT NULL DEFAULT 0,
    estado_servicio VARCHAR(20) NOT NULL DEFAULT 'Pendiente',
    CONSTRAINT chk_costo_servicio
        CHECK (costo >= 0),
    CONSTRAINT chk_estado_servicio
        CHECK (
            estado_servicio IN (
                'Pendiente',
                'En proceso',
                'Finalizado',
                'Cancelado'
            )
        ),
    CONSTRAINT chk_fecha_finalizacion
        CHECK (
            fecha_finalizacion IS NULL
            OR fecha_finalizacion >= fecha_servicio
        ),
    CONSTRAINT fk_servicio_vehiculo
        FOREIGN KEY (id_vehiculo)
        REFERENCES vehiculo(id_vehiculo)
);

-- ============================================================
-- 7. TABLA EMPLEADO_SERVICIO
-- ============================================================

CREATE TABLE empleado_servicio (
    id_empleado_servicio SERIAL PRIMARY KEY,
    id_empleado INTEGER NOT NULL,
    id_servicio INTEGER NOT NULL,
    horas_trabajadas NUMERIC(6,2) NOT NULL DEFAULT 0,
    actividad_realizada TEXT,
    CONSTRAINT chk_horas_trabajadas
        CHECK (horas_trabajadas >= 0),
    CONSTRAINT uq_empleado_servicio
        UNIQUE (id_empleado, id_servicio),
    CONSTRAINT fk_empleado_servicio_empleado
        FOREIGN KEY (id_empleado)
        REFERENCES empleado(id_empleado),
    CONSTRAINT fk_empleado_servicio_servicio
        FOREIGN KEY (id_servicio)
        REFERENCES servicio(id_servicio)
);

-- ============================================================
-- 8. TABLA PROVEEDOR
-- ============================================================

CREATE TABLE proveedor (
    id_proveedor SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    nombre_contacto VARCHAR(100),
    telefono VARCHAR(20),
    correo VARCHAR(100) UNIQUE,
    direccion VARCHAR(150)
);

-- ============================================================
-- 9. TABLA PIEZA
-- ============================================================

CREATE TABLE pieza (
    id_pieza SERIAL PRIMARY KEY,
    id_proveedor INTEGER NOT NULL,
    codigo_pieza VARCHAR(30) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio NUMERIC(12,2) NOT NULL,
    stock INTEGER NOT NULL DEFAULT 0,
    CONSTRAINT chk_precio_pieza
        CHECK (precio >= 0),
    CONSTRAINT chk_stock_pieza
        CHECK (stock >= 0),
    CONSTRAINT fk_pieza_proveedor
        FOREIGN KEY (id_proveedor)
        REFERENCES proveedor(id_proveedor)
);

-- ============================================================
-- 10. TABLA DETALLE_SERVICIO
-- ============================================================

CREATE TABLE detalle_servicio (
    id_detalle SERIAL PRIMARY KEY,
    id_servicio INTEGER NOT NULL,
    id_pieza INTEGER NOT NULL,
    cantidad INTEGER NOT NULL,
    precio_unitario NUMERIC(12,2) NOT NULL,
    CONSTRAINT chk_cantidad_pieza
        CHECK (cantidad > 0),
    CONSTRAINT chk_precio_unitario
        CHECK (precio_unitario >= 0),
    CONSTRAINT uq_servicio_pieza
        UNIQUE (id_servicio, id_pieza),
    CONSTRAINT fk_detalle_servicio
        FOREIGN KEY (id_servicio)
        REFERENCES servicio(id_servicio),
    CONSTRAINT fk_detalle_pieza
        FOREIGN KEY (id_pieza)
        REFERENCES pieza(id_pieza)
);

-- ============================================================
-- 11. TABLA HORARIO_EMPLEADO
-- ============================================================

CREATE TABLE horario_empleado (
    id_horario SERIAL PRIMARY KEY,
    id_empleado INTEGER NOT NULL,
    dia_semana VARCHAR(15) NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    CONSTRAINT chk_dia_semana
        CHECK (
            dia_semana IN (
                'Lunes',
                'Martes',
                'Miercoles',
                'Jueves',
                'Viernes',
                'Sabado',
                'Domingo'
            )
        ),
    CONSTRAINT chk_horario
        CHECK (hora_fin > hora_inicio),
    CONSTRAINT uq_horario_empleado
        UNIQUE (id_empleado, dia_semana, hora_inicio),
    CONSTRAINT fk_horario_empleado
        FOREIGN KEY (id_empleado)
        REFERENCES empleado(id_empleado)
);

-- ============================================================
-- 12. TABLA CLIENTE_POTENCIAL
-- ============================================================

CREATE TABLE cliente_potencial (
    id_potencial SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    telefono VARCHAR(20),
    correo VARCHAR(100) UNIQUE,
    fecha_registro DATE NOT NULL DEFAULT CURRENT_DATE,
    estado_seguimiento VARCHAR(30) NOT NULL DEFAULT 'Nuevo',
    observaciones TEXT,
    CONSTRAINT chk_estado_seguimiento
        CHECK (
            estado_seguimiento IN (
                'Nuevo',
                'Contactado',
                'Interesado',
                'Descartado',
                'Convertido'
            )
        )
);

-- ============================================================
-- 13. TABLA INTERES_VEHICULO
-- ============================================================

CREATE TABLE interes_vehiculo (
    id_interes SERIAL PRIMARY KEY,
    id_potencial INTEGER NOT NULL,
    id_vehiculo INTEGER NOT NULL,
    fecha_interes DATE NOT NULL DEFAULT CURRENT_DATE,
    nivel_interes VARCHAR(20) NOT NULL DEFAULT 'Medio',
    comentarios TEXT,
    CONSTRAINT chk_nivel_interes
        CHECK (
            nivel_interes IN (
                'Bajo',
                'Medio',
                'Alto'
            )
        ),
    CONSTRAINT uq_interes_vehiculo
        UNIQUE (id_potencial, id_vehiculo),
    CONSTRAINT fk_interes_cliente
        FOREIGN KEY (id_potencial)
        REFERENCES cliente_potencial(id_potencial),
    CONSTRAINT fk_interes_vehiculo
        FOREIGN KEY (id_vehiculo)
        REFERENCES vehiculo(id_vehiculo)
);

-- ============================================================
-- INDICES PARA OPTIMIZAR CONSULTAS
-- ============================================================
CREATE INDEX idx_empleado_departamento
ON empleado(id_departamento);
CREATE INDEX idx_venta_cliente
ON venta(id_cliente);
CREATE INDEX idx_venta_empleado
ON venta(id_empleado);
CREATE INDEX idx_venta_fecha
ON venta(fecha_venta);
CREATE INDEX idx_servicio_vehiculo
ON servicio(id_vehiculo);
CREATE INDEX idx_empleado_servicio_servicio
ON empleado_servicio(id_servicio);
CREATE INDEX idx_pieza_proveedor
ON pieza(id_proveedor);
CREATE INDEX idx_detalle_servicio_pieza
ON detalle_servicio(id_pieza);
CREATE INDEX idx_horario_empleado
ON horario_empleado(id_empleado);
CREATE INDEX idx_interes_vehiculo_vehiculo
ON interes_vehiculo(id_vehiculo);