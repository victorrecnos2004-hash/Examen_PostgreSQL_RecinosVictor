BEGIN;
-- ============================================================
-- 1. INSERCIONES EN DEPARTAMENTO
-- ============================================================

INSERT INTO departamento (
    nombre,
    descripcion
)
VALUES
(
    'Ventas',
    'Departamento encargado de la comercializacion de vehiculos'
),
(
    'Servicio',
    'Departamento encargado del mantenimiento y reparacion de vehiculos'
);

-- ============================================================
-- 2. INSERCIONES EN EMPLEADO
-- ============================================================

INSERT INTO empleado (
    id_departamento,
    nombre,
    apellido,
    dpi,
    telefono,
    correo,
    direccion,
    rol,
    fecha_contratacion,
    salario
)
VALUES
(
    1,
    'Carlos',
    'Ramirez',
    '1000000000001',
    '5555-1001',
    'carlos.ramirez@concesionario.com',
    'Ciudad de Guatemala',
    'Asesor de ventas',
    '2023-01-15',
    5500.00
),
(
    1,
    'Andrea',
    'Lopez',
    '1000000000002',
    '5555-1002',
    'andrea.lopez@concesionario.com',
    'Mixco, Guatemala',
    'Ejecutiva de ventas',
    '2023-06-20',
    5800.00
),
(
    1,
    'Roberto',
    'Mendez',
    '1000000000003',
    '5555-1003',
    'roberto.mendez@concesionario.com',
    'Villa Nueva, Guatemala',
    'Asesor de ventas',
    '2024-02-10',
    5300.00
),
(
    2,
    'Jose',
    'Martinez',
    '1000000000004',
    '5555-1004',
    'jose.martinez@concesionario.com',
    'Zona 7, Guatemala',
    'Mecanico automotriz',
    '2022-08-12',
    6000.00
),
(
    2,
    'Luis',
    'Gonzalez',
    '1000000000005',
    '5555-1005',
    'luis.gonzalez@concesionario.com',
    'Mixco, Guatemala',
    'Tecnico automotriz',
    '2023-09-05',
    5700.00
);

-- ============================================================
-- 3. INSERCIONES EN CLIENTE
-- ============================================================

INSERT INTO cliente (
    nombre,
    apellido,
    dpi,
    telefono,
    correo,
    direccion,
    fecha_registro
)
VALUES
(
    'Juan',
    'Perez',
    '2000000000001',
    '5555-2001',
    'juan.perez@gmail.com',
    'Zona 1, Ciudad de Guatemala',
    '2025-01-10'
),
(
    'Maria',
    'Fernandez',
    '2000000000002',
    '5555-2002',
    'maria.fernandez@gmail.com',
    'Mixco, Guatemala',
    '2025-02-15'
),
(
    'Pedro',
    'Castillo',
    '2000000000003',
    '5555-2003',
    'pedro.castillo@gmail.com',
    'Villa Nueva, Guatemala',
    '2025-03-20'
),
(
    'Sofia',
    'Morales',
    '2000000000004',
    '5555-2004',
    'sofia.morales@gmail.com',
    'Zona 10, Ciudad de Guatemala',
    '2025-04-12'
),
(
    'Ricardo',
    'Garcia',
    '2000000000005',
    '5555-2005',
    'ricardo.garcia@gmail.com',
    'Antigua Guatemala',
    '2025-05-18'
);

-- ============================================================
-- 4. INSERCIONES EN VEHICULO
-- ============================================================

INSERT INTO vehiculo (
    vin,
    marca,
    modelo,
    anio,
    color,
    kilometraje,
    precio,
    estado,
    disponible,
    fecha_ingreso
)
VALUES
(
    'TESTVIN0000000001',
    'Toyota',
    'Corolla',
    2024,
    'Blanco',
    0,
    185000.00,
    'Nuevo',
    FALSE,
    '2025-01-05'
),
(
    'TESTVIN0000000002',
    'Honda',
    'Civic',
    2023,
    'Negro',
    15000,
    145000.00,
    'Usado',
    FALSE,
    '2025-01-15'
),
(
    'TESTVIN0000000003',
    'Hyundai',
    'Tucson',
    2025,
    'Gris',
    0,
    245000.00,
    'Nuevo',
    FALSE,
    '2025-03-01'
),
(
    'TESTVIN0000000004',
    'Kia',
    'Sportage',
    2024,
    'Rojo',
    8000,
    210000.00,
    'Usado',
    FALSE,
    '2025-04-10'
),
(
    'TESTVIN0000000005',
    'Mazda',
    'CX-5',
    2025,
    'Azul',
    0,
    275000.00,
    'Nuevo',
    FALSE,
    '2025-05-01'
),
(
    'TESTVIN0000000006',
    'Nissan',
    'Sentra',
    2023,
    'Plata',
    22000,
    125000.00,
    'Usado',
    FALSE,
    '2025-06-01'
),
(
    'TESTVIN0000000007',
    'Toyota',
    'Hilux',
    2026,
    'Blanco',
    0,
    325000.00,
    'Nuevo',
    TRUE,
    CURRENT_DATE - 30
),
(
    'TESTVIN0000000008',
    'Honda',
    'CR-V',
    2025,
    'Negro',
    5000,
    285000.00,
    'Usado',
    TRUE,
    CURRENT_DATE - 20
),
(
    'TESTVIN0000000009',
    'Suzuki',
    'Swift',
    2026,
    'Rojo',
    0,
    115000.00,
    'Nuevo',
    TRUE,
    CURRENT_DATE - 10
);

-- ============================================================
-- 5. INSERCIONES EN VENTA
-- ============================================================

INSERT INTO venta (
    id_cliente,
    id_vehiculo,
    id_empleado,
    fecha_venta,
    precio_venta,
    porcentaje_comision,
    comision,
    metodo_pago
)
VALUES
(
    1,
    1,
    1,
    CURRENT_DATE - 5,
    185000.00,
    3.00,
    5550.00,
    'Transferencia'
),
(
    2,
    2,
    2,
    CURRENT_DATE - 10,
    145000.00,
    2.50,
    3625.00,
    'Efectivo'
),
(
    3,
    3,
    3,
    CURRENT_DATE - 15,
    245000.00,
    3.00,
    7350.00,
    'Financiamiento'
),
(
    1,
    4,
    1,
    CURRENT_DATE - 20,
    210000.00,
    3.00,
    6300.00,
    'Transferencia'
),
(
    2,
    5,
    2,
    CURRENT_DATE - 25,
    275000.00,
    2.50,
    6875.00,
    'Financiamiento'
),
(
    4,
    6,
    3,
    CURRENT_DATE - 40,
    125000.00,
    3.00,
    3750.00,
    'Tarjeta'
);

-- ============================================================
-- 6. INSERCIONES EN SERVICIO
-- ============================================================

INSERT INTO servicio (
    id_vehiculo,
    tipo_servicio,
    descripcion,
    fecha_servicio,
    fecha_finalizacion,
    costo,
    estado_servicio
)
VALUES
(
    1,
    'Cambio de aceite',
    'Cambio de aceite de motor y filtro',
    CURRENT_DATE - 4,
    CURRENT_DATE - 4,
    650.00,
    'Finalizado'
),
(
    2,
    'Revision de frenos',
    'Revision y sustitucion de pastillas de freno',
    CURRENT_DATE - 8,
    CURRENT_DATE - 7,
    1200.00,
    'Finalizado'
),
(
    3,
    'Mantenimiento general',
    'Revision general de motor y sistemas del vehiculo',
    CURRENT_DATE - 12,
    CURRENT_DATE - 11,
    1800.00,
    'Finalizado'
),
(
    4,
    'Cambio de bateria',
    'Sustitucion de bateria del vehiculo',
    CURRENT_DATE - 18,
    CURRENT_DATE - 18,
    950.00,
    'Finalizado'
),
(
    5,
    'Revision de suspension',
    'Inspeccion y mantenimiento de suspension',
    CURRENT_DATE - 2,
    NULL,
    1500.00,
    'En proceso'
);

-- ============================================================
-- 7. INSERCIONES EN EMPLEADO_SERVICIO
-- ============================================================

INSERT INTO empleado_servicio (
    id_empleado,
    id_servicio,
    horas_trabajadas,
    actividad_realizada
)
VALUES
(
    4,
    1,
    2.00,
    'Cambio de aceite y filtro'
),
(
    5,
    2,
    3.00,
    'Revision del sistema de frenos'
),
(
    4,
    3,
    4.00,
    'Diagnostico del motor'
),
(
    5,
    3,
    2.00,
    'Revision de componentes electricos'
),
(
    4,
    4,
    1.50,
    'Instalacion de bateria'
),
(
    5,
    5,
    3.00,
    'Revision de suspension'
),
(
    4,
    5,
    2.00,
    'Apoyo en diagnostico de suspension'
);

-- ============================================================
-- 8. INSERCIONES EN PROVEEDOR
-- ============================================================

INSERT INTO proveedor (
    nombre,
    nombre_contacto,
    telefono,
    correo,
    direccion
)
VALUES
(
    'Repuestos Centroamerica',
    'Miguel Alvarez',
    '2222-1001',
    'ventas@repuestoscentroamerica.com',
    'Zona 12, Ciudad de Guatemala'
),
(
    'Autopartes Guatemala',
    'Daniel Herrera',
    '2222-1002',
    'contacto@autopartesguatemala.com',
    'Mixco, Guatemala'
),
(
    'Distribuidora Automotriz GT',
    'Fernando Reyes',
    '2222-1003',
    'ventas@distribuidoraautomotrizgt.com',
    'Villa Nueva, Guatemala'
);

-- ============================================================
-- 9. INSERCIONES EN PIEZA
-- ============================================================

INSERT INTO pieza (
    id_proveedor,
    codigo_pieza,
    nombre,
    descripcion,
    precio,
    stock
)
VALUES
(
    1,
    'PZ001',
    'Filtro de aceite',
    'Filtro para mantenimiento de motor',
    150.00,
    50
),
(
    1,
    'PZ002',
    'Aceite de motor',
    'Aceite sintetico para motor',
    350.00,
    40
),
(
    2,
    'PZ003',
    'Pastillas de freno',
    'Juego de pastillas de freno',
    650.00,
    25
),
(
    2,
    'PZ004',
    'Bateria automotriz',
    'Bateria de 12 voltios',
    850.00,
    15
),
(
    3,
    'PZ005',
    'Amortiguador',
    'Amortiguador para suspension',
    750.00,
    20
),
(
    3,
    'PZ006',
    'Filtro de aire',
    'Filtro de aire para motor',
    180.00,
    30
);

-- ============================================================
-- 10. INSERCIONES EN DETALLE_SERVICIO
-- ============================================================

INSERT INTO detalle_servicio (
    id_servicio,
    id_pieza,
    cantidad,
    precio_unitario
)
VALUES
(
    1,
    1,
    1,
    150.00
),
(
    1,
    2,
    1,
    350.00
),
(
    2,
    3,
    1,
    650.00
),
(
    3,
    6,
    1,
    180.00
),
(
    3,
    2,
    1,
    350.00
),
(
    4,
    4,
    1,
    850.00
),
(
    5,
    5,
    1,
    750.00
);

-- ============================================================
-- 11. INSERCIONES EN HORARIO_EMPLEADO
-- ============================================================

INSERT INTO horario_empleado (
    id_empleado,
    dia_semana,
    hora_inicio,
    hora_fin
)
VALUES
(
    4,
    'Lunes',
    '08:00:00',
    '17:00:00'
),
(
    4,
    'Martes',
    '08:00:00',
    '17:00:00'
),
(
    4,
    'Miercoles',
    '08:00:00',
    '17:00:00'
),
(
    4,
    'Jueves',
    '08:00:00',
    '17:00:00'
),
(
    5,
    'Lunes',
    '09:00:00',
    '18:00:00'
),
(
    5,
    'Martes',
    '09:00:00',
    '18:00:00'
),
(
    5,
    'Viernes',
    '09:00:00',
    '18:00:00'
);

-- ============================================================
-- 12. INSERCIONES EN CLIENTE_POTENCIAL
-- ============================================================


INSERT INTO cliente_potencial (
    nombre,
    apellido,
    telefono,
    correo,
    fecha_registro,
    estado_seguimiento,
    observaciones
)
VALUES
(
    'Daniel',
    'Santos',
    '5555-3001',
    'daniel.santos@gmail.com',
    CURRENT_DATE - 7,
    'Interesado',
    'Busca un vehiculo tipo pickup'
),
(
    'Gabriela',
    'Ruiz',
    '5555-3002',
    'gabriela.ruiz@gmail.com',
    CURRENT_DATE - 5,
    'Contactado',
    'Solicito informacion sobre vehiculos familiares'
),
(
    'Fernando',
    'Torres',
    '5555-3003',
    'fernando.torres@gmail.com',
    CURRENT_DATE - 3,
    'Nuevo',
    'Busca un vehiculo economico'
),
(
    'Valeria',
    'Castro',
    '5555-3004',
    'valeria.castro@gmail.com',
    CURRENT_DATE - 2,
    'Interesado',
    'Desea conocer opciones de financiamiento'
);

-- ============================================================
-- 13. INSERCIONES EN INTERES_VEHICULO
-- ============================================================


INSERT INTO interes_vehiculo (
    id_potencial,
    id_vehiculo,
    fecha_interes,
    nivel_interes,
    comentarios
)
VALUES
(
    1,
    7,
    CURRENT_DATE - 6,
    'Alto',
    'Interesado en Toyota Hilux'
),
(
    2,
    8,
    CURRENT_DATE - 4,
    'Alto',
    'Interesada en Honda CR-V'
),
(
    3,
    9,
    CURRENT_DATE - 2,
    'Medio',
    'Busca informacion sobre Suzuki Swift'
),
(
    4,
    7,
    CURRENT_DATE - 1,
    'Medio',
    'Consulta sobre financiamiento de Toyota Hilux'
),
(
    4,
    8,
    CURRENT_DATE - 1,
    'Alto',
    'Interesada en realizar prueba de manejo'
),
(
    2,
    9,
    CURRENT_DATE,
    'Bajo',
    'Solicita cotizacion de Suzuki Swift'
);

-- ============================================================
-- FINALIZACION DE INSERCIONES
-- ============================================================
COMMIT;

-- ============================================================
-- CONSULTA DE VERIFICACION

SELECT 'departamento' AS tabla, COUNT(*) AS registros
FROM departamento
UNION ALL
SELECT 'empleado', COUNT(*)
FROM empleado
UNION ALL
SELECT 'cliente', COUNT(*)
FROM cliente
UNION ALL
SELECT 'vehiculo', COUNT(*)
FROM vehiculo
UNION ALL
SELECT 'venta', COUNT(*)
FROM venta
UNION ALL
SELECT 'servicio', COUNT(*)
FROM servicio
UNION ALL
SELECT 'empleado_servicio', COUNT(*)
FROM empleado_servicio
UNION ALL
SELECT 'proveedor', COUNT(*)
FROM proveedor
UNION ALL
SELECT 'pieza', COUNT(*)
FROM pieza
UNION ALL
SELECT 'detalle_servicio', COUNT(*)
FROM detalle_servicio
UNION ALL
SELECT 'horario_empleado', COUNT(*)
FROM horario_empleado
UNION ALL
SELECT 'cliente_potencial', COUNT(*)
FROM cliente_potencial
UNION ALL
SELECT 'interes_vehiculo', COUNT(*)
FROM interes_vehiculo
ORDER BY tabla;
