-- ============================================================
-- CONSULTA 1: LISTAR VEHICULOS DISPONIBLES
-- ============================================================

SELECT
    id_vehiculo,
    vin,
    marca,
    modelo,
    anio,
    color,
    kilometraje,
    precio,
    estado,
    disponible
FROM vehiculo
WHERE disponible = TRUE
ORDER BY precio ASC;

-- ============================================================
-- CONSULTA 2: CLIENTES CON COMPRAS RECIENTES
-- ============================================================

SELECT
    c.id_cliente,
    c.nombre,
    c.apellido,
    c.telefono,
    c.correo,
    v.id_venta,
    v.fecha_venta,
    v.precio_venta,
    vh.marca,
    vh.modelo,
    vh.anio,
    vh.estado
FROM cliente c
INNER JOIN venta v
    ON c.id_cliente = v.id_cliente
INNER JOIN vehiculo vh
    ON v.id_vehiculo = vh.id_vehiculo
WHERE v.fecha_venta
      BETWEEN CURRENT_DATE - 30 AND CURRENT_DATE
ORDER BY v.fecha_venta DESC;

-- ============================================================
-- CONSULTA 3: HISTORIAL DE SERVICIOS POR VEHICULO
-- ============================================================

SELECT
    vh.id_vehiculo,
    vh.marca,
    vh.modelo,
    vh.anio,
    vh.vin,
    s.id_servicio,
    s.tipo_servicio,
    s.descripcion,
    s.fecha_servicio,
    s.fecha_finalizacion,
    s.costo,
    s.estado_servicio,
    STRING_AGG(
        e.nombre || ' ' || e.apellido,
        ', '
        ORDER BY e.nombre, e.apellido
    ) AS empleados_involucrados,
    COALESCE(
        SUM(es.horas_trabajadas),
        0
    ) AS total_horas_trabajadas
FROM vehiculo vh
INNER JOIN servicio s
    ON vh.id_vehiculo = s.id_vehiculo
LEFT JOIN empleado_servicio es
    ON s.id_servicio = es.id_servicio
LEFT JOIN empleado e
    ON es.id_empleado = e.id_empleado
WHERE vh.id_vehiculo = 3
GROUP BY
    vh.id_vehiculo,
    vh.marca,
    vh.modelo,
    vh.anio,
    vh.vin,
    s.id_servicio,
    s.tipo_servicio,
    s.descripcion,
    s.fecha_servicio,
    s.fecha_finalizacion,
    s.costo,
    s.estado_servicio
ORDER BY s.fecha_servicio DESC;

-- ============================================================
-- CONSULTA 4: PROVEEDORES DE PIEZAS UTILIZADOS
-- ============================================================

SELECT
    p.id_proveedor,
    p.nombre AS proveedor,
    p.nombre_contacto,
    p.telefono,
    p.correo,
    COUNT(DISTINCT pi.id_pieza)
        AS tipos_piezas_utilizadas,
    COUNT(DISTINCT s.id_servicio)
        AS servicios_atendidos,
    SUM(ds.cantidad)
        AS cantidad_total_piezas,
    SUM(ds.cantidad * ds.precio_unitario)
        AS valor_total_piezas
FROM proveedor p
INNER JOIN pieza pi
    ON p.id_proveedor = pi.id_proveedor
INNER JOIN detalle_servicio ds
    ON pi.id_pieza = ds.id_pieza
INNER JOIN servicio s
    ON ds.id_servicio = s.id_servicio
GROUP BY
    p.id_proveedor,
    p.nombre,
    p.nombre_contacto,
    p.telefono,
    p.correo
ORDER BY valor_total_piezas DESC;

-- ============================================================
-- CONSULTA 5: RENDIMIENTO DEL PERSONAL DE VENTAS
-- ============================================================

SELECT
    e.id_empleado,
    e.nombre,
    e.apellido,
    e.rol,
    d.nombre AS departamento,
    COUNT(v.id_venta)
        AS total_ventas,
    COALESCE(
        SUM(v.precio_venta),
        0
    ) AS ingresos_generados,
    COALESCE(
        SUM(v.comision),
        0
    ) AS comisiones_generadas
FROM empleado e
INNER JOIN departamento d
    ON e.id_departamento = d.id_departamento
LEFT JOIN venta v
    ON e.id_empleado = v.id_empleado
    AND v.fecha_venta
        BETWEEN CURRENT_DATE - 30 AND CURRENT_DATE
WHERE d.nombre = 'Ventas'
GROUP BY
    e.id_empleado,
    e.nombre,
    e.apellido,
    e.rol,
    d.nombre
ORDER BY comisiones_generadas DESC;

-- ============================================================
-- CONSULTA 6: SERVICIOS REALIZADOS POR UN EMPLEADO
-- ============================================================

SELECT
    e.id_empleado,
    e.nombre AS nombre_empleado,
    e.apellido AS apellido_empleado,
    e.rol,
    s.id_servicio,
    s.tipo_servicio,
    s.descripcion,
    s.fecha_servicio,
    s.fecha_finalizacion,
    s.estado_servicio,
    es.actividad_realizada,
    es.horas_trabajadas,
    vh.id_vehiculo,
    vh.marca,
    vh.modelo,
    vh.anio,
    vh.vin
FROM empleado e
INNER JOIN empleado_servicio es
    ON e.id_empleado = es.id_empleado
INNER JOIN servicio s
    ON es.id_servicio = s.id_servicio
INNER JOIN vehiculo vh
    ON s.id_vehiculo = vh.id_vehiculo
WHERE e.id_empleado = 4
ORDER BY s.fecha_servicio DESC;

-- ============================================================
-- CONSULTA 7: CLIENTES POTENCIALES Y VEHICULOS DE INTERES
-- ============================================================

SELECT
    cp.id_potencial,
    cp.nombre,
    cp.apellido,
    cp.telefono,
    cp.correo,
    cp.estado_seguimiento,
    iv.fecha_interes,
    iv.nivel_interes,
    iv.comentarios,
    vh.id_vehiculo,
    vh.marca,
    vh.modelo,
    vh.anio,
    vh.precio,
    vh.disponible
FROM cliente_potencial cp
LEFT JOIN interes_vehiculo iv
    ON cp.id_potencial = iv.id_potencial
LEFT JOIN vehiculo vh
    ON iv.id_vehiculo = vh.id_vehiculo
ORDER BY
    cp.id_potencial,
    CASE iv.nivel_interes
        WHEN 'Alto' THEN 1
        WHEN 'Medio' THEN 2
        WHEN 'Bajo' THEN 3
        ELSE 4
    END,
    iv.fecha_interes DESC;

-- ============================================================
-- CONSULTA 8: EMPLEADOS DEL DEPARTAMENTO DE SERVICIO
-- ============================================================

SELECT
    e.id_empleado,
    e.nombre,
    e.apellido,
    e.rol,
    e.fecha_contratacion,
    d.nombre AS departamento,
    h.dia_semana,
    h.hora_inicio,
    h.hora_fin
FROM empleado e
INNER JOIN departamento d
    ON e.id_departamento = d.id_departamento
LEFT JOIN horario_empleado h
    ON e.id_empleado = h.id_empleado
WHERE d.nombre = 'Servicio'
ORDER BY
    e.id_empleado,
    CASE h.dia_semana
        WHEN 'Lunes' THEN 1
        WHEN 'Martes' THEN 2
        WHEN 'Miercoles' THEN 3
        WHEN 'Jueves' THEN 4
        WHEN 'Viernes' THEN 5
        WHEN 'Sabado' THEN 6
        WHEN 'Domingo' THEN 7
        ELSE 8
    END,
    h.hora_inicio;

-- ============================================================
-- CONSULTA 9: VEHICULOS VENDIDOS EN UN RANGO DE PRECIOS
-- ============================================================

SELECT
    vh.id_vehiculo,
    vh.marca,
    vh.modelo,
    vh.anio,
    vh.estado,
    v.id_venta,
    v.fecha_venta,
    v.precio_venta,
    c.nombre AS nombre_cliente,
    c.apellido AS apellido_cliente
FROM vehiculo vh
INNER JOIN venta v
    ON vh.id_vehiculo = v.id_vehiculo
INNER JOIN cliente c
    ON v.id_cliente = c.id_cliente
WHERE v.precio_venta
      BETWEEN 100000.00 AND 220000.00
ORDER BY v.precio_venta ASC;

-- ============================================================
-- CONSULTA 10: CLIENTES CON MULTIPLES COMPRAS
-- ============================================================

SELECT
    c.id_cliente,
    c.nombre,
    c.apellido,
    c.telefono,
    c.correo,
    COUNT(v.id_venta)
        AS total_compras,
    SUM(v.precio_venta)
        AS total_gastado,
    MIN(v.fecha_venta)
        AS primera_compra,
    MAX(v.fecha_venta)
        AS ultima_compra
FROM cliente c
INNER JOIN venta v
    ON c.id_cliente = v.id_cliente
GROUP BY
    c.id_cliente,
    c.nombre,
    c.apellido,
    c.telefono,
    c.correo
HAVING COUNT(v.id_venta) > 1
ORDER BY total_compras DESC, total_gastado DESC;