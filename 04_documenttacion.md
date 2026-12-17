# DOCUMENTACIÓN DEL DISEÑO Y NORMALIZACIÓN DE BASE DE DATOS
## Sistema de Gestión de Concesionario de Vehículos
**Estudiante:** Víctor Manuel Recinos Gómez 
**Proyecto:** Examen Final PostgreSQL 
**Base de datos:** concesionario_db 
**Gestor de base de datos:** PostgreSQL 17 
**Entorno:** Docker 
**Herramientas:** Visual Studio Code, DBeaver y GitHub 
---
# 1. INTRODUCCIÓN
El presente proyecto consiste en el diseño e implementación de una base de datos relacional para un concesionario de vehículos, utilizando PostgreSQL como sistema gestor de bases de datos.
El propósito principal es mejorar la administración de la información relacionada con el inventario de vehículos, clientes, ventas, empleados, departamentos, servicios de mantenimiento, proveedores de piezas y clientes potenciales.
El sistema permite almacenar información organizada mediante tablas relacionadas, utilizando claves primarias y foráneas para garantizar la integridad referencial.
Además, se implementaron diez consultas SQL que permiten obtener información relevante para la administración del concesionario y apoyar la toma de decisiones.
Durante el desarrollo se aplicaron principios de diseño relacional y normalización de bases de datos, considerando la primera, segunda, tercera y cuarta forma normal.
---
# 2. OBJETIVOS
## 2.1 Objetivo general
Diseñar e implementar una base de datos relacional en PostgreSQL que permita administrar eficientemente la información de un concesionario de vehículos, garantizando una estructura organizada y facilitando consultas relacionadas con ventas, inventario y servicios.
## 2.2 Objetivos específicos
1. Diseñar una estructura relacional para almacenar información del concesionario.
2. Implementar tablas con claves primarias y foráneas.
3. Registrar vehículos nuevos y usados disponibles para la venta.
4. Administrar información de clientes y sus transacciones.
5. Mantener un historial de servicios de mantenimiento.
6. Registrar empleados y departamentos.
7. Gestionar información sobre proveedores y piezas.
8. Llevar un seguimiento de clientes potenciales.
9. Implementar las diez consultas SQL solicitadas.
10. Aplicar los principios de normalización hasta la cuarta forma normal.
---
# 3. DESCRIPCIÓN GENERAL DEL SISTEMA
La base de datos permite representar los principales procesos del concesionario.
Entre ellos se encuentran:
- Administración del inventario.
- Registro de clientes.
- Administración de ventas.
- Cálculo de comisiones.
- Registro de mantenimientos.
- Asignación de empleados a servicios.
- Registro de proveedores.
- Administración de piezas.
- Gestión de horarios laborales.
- Seguimiento de clientes potenciales.
La información se organiza mediante 13 tablas relacionadas.
---
# 4. MODELO CONCEPTUAL
## 4.1 Descripción
El modelo conceptual representa las principales entidades del concesionario y las relaciones existentes entre ellas, sin centrarse todavía en los tipos de datos específicos de PostgreSQL.
Su finalidad es identificar qué información necesita almacenar el sistema y cómo se relacionan los diferentes elementos.
## 4.2 Entidades identificadas
Las principales entidades son:
1. Departamento
2. Empleado
3. Cliente
4. Vehículo
5. Venta
6. Servicio
7. Proveedor
8. Pieza
9. Cliente potencial
También se identificaron relaciones que requieren entidades asociativas:
10. Empleado servicio
11. Detalle servicio
12. Horario empleado
13. Interés vehículo
## 4.3 Relaciones principales
### Departamento y empleado
Un departamento puede tener varios empleados.
Cada empleado pertenece a un departamento.
**Cardinalidad: 1:N**
### Cliente y venta
Un cliente puede realizar varias compras.
Cada venta pertenece a un cliente.
**Cardinalidad: 1:N**
### Vehículo y venta
Un vehículo puede estar sin vender o contar con una venta registrada.
En este diseño, cada vehículo puede venderse una sola vez.
**Cardinalidad: 1:0..1**
### Empleado y venta
Un empleado del departamento comercial puede realizar varias ventas.
Cada venta registra un vendedor responsable.
**Cardinalidad: 1:N**
### Vehículo y servicio
Un vehículo puede recibir diferentes mantenimientos durante su vida útil.
Cada servicio está asociado a un vehículo.
**Cardinalidad: 1:N**
### Empleado y servicio
Un empleado puede participar en varios servicios.
Un servicio puede involucrar a varios empleados.
**Cardinalidad: N:M**
Esta relación se implementa mediante la tabla `empleado_servicio`.
### Proveedor y pieza
Un proveedor puede suministrar diferentes piezas.
En el modelo implementado, cada pieza se asocia con un proveedor principal.
**Cardinalidad: 1:N**
### Servicio y pieza
Un servicio puede utilizar varias piezas.
Una pieza puede utilizarse en diferentes servicios.
**Cardinalidad: N:M**
Esta relación se implementa mediante `detalle_servicio`.
### Empleado y horario
Un empleado puede tener varios horarios laborales registrados.
Cada horario pertenece a un empleado.
**Cardinalidad: 1:N**
### Cliente potencial y vehículo
Un cliente potencial puede interesarse por varios vehículos.
Un vehículo puede interesar a diferentes clientes potenciales.
**Cardinalidad: N:M**
Esta relación se implementa mediante `interes_vehiculo`.
---
# 5. MODELO LÓGICO
## 5.1 Descripción
El modelo lógico transforma las entidades identificadas en el modelo conceptual en tablas relacionadas.
Cada tabla contiene atributos, claves primarias y, cuando corresponde, claves foráneas.
Las relaciones se representan mediante identificadores que permiten vincular la información entre tablas.
## 5.2 Tablas implementadas
### 1. Departamento
Almacena información de los departamentos del concesionario.
**Clave primaria:**
- id_departamento
**Atributos principales:**
- nombre
- descripcion
### 2. Empleado
Almacena la información personal y laboral de los empleados.
**Clave primaria:**
- id_empleado
**Clave foránea:**
- id_departamento
**Atributos principales:**
- nombre
- apellido
- dpi
- telefono
- correo
- direccion
- rol
- fecha_contratacion
- salario
### 3. Cliente
Registra los datos personales de los compradores.
**Clave primaria:**
- id_cliente
**Atributos principales:**
- nombre
- apellido
- dpi
- telefono
- correo
- direccion
- fecha_registro
### 4. Vehículo
Almacena el inventario de vehículos.
**Clave primaria:**
- id_vehiculo
**Atributos principales:**
- vin
- marca
- modelo
- anio
- color
- kilometraje
- precio
- estado
- disponible
- fecha_ingreso
### 5. Venta
Registra las transacciones realizadas.
**Clave primaria:**
- id_venta
**Claves foráneas:**
- id_cliente
- id_vehiculo
- id_empleado
**Atributos principales:**
- fecha_venta
- precio_venta
- porcentaje_comision
- comision
- metodo_pago
### 6. Servicio
Almacena los mantenimientos y reparaciones.
**Clave primaria:**
- id_servicio
**Clave foránea:**
- id_vehiculo
**Atributos principales:**
- tipo_servicio
- descripcion
- fecha_servicio
- fecha_finalizacion
- costo
- estado_servicio
### 7. Empleado_servicio
Relaciona empleados con servicios realizados.
**Clave primaria:**
- id_empleado_servicio
**Claves foráneas:**
- id_empleado
- id_servicio
**Atributos principales:**
- horas_trabajadas
- actividad_realizada
### 8. Proveedor
Almacena información de las empresas proveedoras.
**Clave primaria:**
- id_proveedor
**Atributos principales:**
- nombre
- nombre_contacto
- telefono
- correo
- direccion
### 9. Pieza
Almacena información de repuestos.
**Clave primaria:**
- id_pieza
**Clave foránea:**
- id_proveedor
**Atributos principales:**
- codigo_pieza
- nombre
- descripcion
- precio
- stock
### 10. Detalle_servicio
Registra las piezas utilizadas en cada mantenimiento.
**Clave primaria:**
- id_detalle
**Claves foráneas:**
- id_servicio
- id_pieza
**Atributos principales:**
- cantidad
- precio_unitario
### 11. Horario_empleado
Registra los horarios de trabajo.
**Clave primaria:**
- id_horario
**Clave foránea:**
- id_empleado
**Atributos principales:**
- dia_semana
- hora_inicio
- hora_fin
### 12. Cliente_potencial
Almacena información de personas interesadas en adquirir vehículos.
**Clave primaria:**
- id_potencial
**Atributos principales:**
- nombre
- apellido
- telefono
- correo
- fecha_registro
- estado_seguimiento
- observaciones
### 13. Interes_vehiculo
Relaciona clientes potenciales con los vehículos que les interesan.
**Clave primaria:**
- id_interes
**Claves foráneas:**
- id_potencial
- id_vehiculo
**Atributos principales:**
- fecha_interes
- nivel_interes
- comentarios
---
# 6. MODELO FÍSICO
## 6.1 Descripción
El modelo físico representa la implementación real de la base de datos en PostgreSQL 17.
En esta etapa se definen los tipos de datos, claves, restricciones e índices necesarios para almacenar información de forma estructurada.
## 6.2 Tipos de datos utilizados
| Tipo de dato | Utilización |
|---|---|
| SERIAL | Identificadores autoincrementales |
| INTEGER | Valores numéricos enteros |
| VARCHAR | Textos con longitud máxima |
| TEXT | Descripciones y observaciones |
| NUMERIC | Importes monetarios y cantidades decimales |
| DATE | Fechas |
| TIME | Horarios |
| BOOLEAN | Valores verdaderos o falsos |
## 6.3 Restricciones utilizadas
### PRIMARY KEY
Identifica de forma única cada registro.
Ejemplo:
```sql
id_cliente SERIAL PRIMARY KEY
```
### FOREIGN KEY
Relaciona una tabla con otra y garantiza la integridad referencial.
Ejemplo:
```sql
FOREIGN KEY (id_cliente)
REFERENCES cliente(id_cliente)
```
### NOT NULL
Impide almacenar valores nulos en campos obligatorios.
Ejemplo:
```sql
nombre VARCHAR(50) NOT NULL
```
### UNIQUE
Evita duplicaciones en columnas que deben contener valores únicos.
Ejemplo:
```sql
vin VARCHAR(17) NOT NULL UNIQUE
```
### CHECK
Valida ciertas condiciones antes de almacenar información.
Ejemplo:
```sql
CHECK (precio > 0)
```
## 6.4 Implementación
La estructura física se encuentra definida en:
`01_Estructura.sql`
El archivo contiene:
- Las 13 tablas.
- Claves primarias.
- Claves foráneas.
- Restricciones.
- Índices.
---
# 7. PROCESO DE NORMALIZACIÓN
## 7.1 Introducción a la normalización
La normalización es un proceso utilizado en el diseño de bases de datos relacionales para organizar la información y reducir problemas relacionados con duplicación, inconsistencias y dependencias incorrectas.
Su aplicación permite mejorar la integridad de los datos y facilitar el mantenimiento del sistema.
En este proyecto se analizó el diseño hasta la cuarta forma normal.
---
# 8. PRIMERA FORMA NORMAL (1FN)
## 8.1 Definición
Una tabla cumple la primera forma normal cuando sus atributos contienen valores atómicos, no existen grupos repetitivos y cada registro puede identificarse de manera única.
## 8.2 Problema identificado
Inicialmente, se podría considerar almacenar toda la información de mantenimiento en una única tabla.
Ejemplo de estructura incorrecta:
| Servicio | Vehículo | Empleados | Piezas |
|---|---|---|---|
| 1 | Toyota Corolla | José, Luis | Aceite, Filtro |
| 2 | Honda Civic | José | Pastillas, Líquido |
Esta estructura presenta problemas porque algunas columnas contienen varios valores.
## 8.3 Solución aplicada
Se separó la información en diferentes tablas:
- servicio
- empleado_servicio
- empleado
- detalle_servicio
- pieza
De esta manera, cada registro almacena información específica.
## 8.4 Resultado
Las tablas poseen identificadores individuales y sus atributos contienen valores atómicos.
**Por tanto, el diseño cumple los criterios de la primera forma normal.**
---
# 9. SEGUNDA FORMA NORMAL (2FN)
## 9.1 Definición
Una tabla cumple la segunda forma normal cuando:
1. Cumple la primera forma normal.
2. Los atributos no clave no presentan dependencias parciales respecto de una clave candidata compuesta.
## 9.2 Problema identificado
Supongamos una tabla que almacena:
| id_servicio | id_pieza | nombre_pieza | cantidad |
|---|---|---|---|
| 1 | 1 | Filtro de aceite | 1 |
| 1 | 2 | Aceite de motor | 1 |
| 2 | 1 | Filtro de aceite | 2 |
En este ejemplo, `nombre_pieza` depende únicamente de `id_pieza`, no de la combinación entre servicio y pieza.
Esto genera duplicación de información.
## 9.3 Solución aplicada
Se separaron los atributos propios de las piezas.
### Tabla pieza
Almacena:
- id_pieza
- nombre
- descripcion
- precio
- stock
- id_proveedor
### Tabla detalle_servicio
Almacena:
- id_detalle
- id_servicio
- id_pieza
- cantidad
- precio_unitario
Así, el nombre de la pieza se almacena en su propia tabla.
La tabla `detalle_servicio` conserva únicamente la información de su utilización en un servicio.
## 9.4 Resultado
Los datos de las entidades se encuentran separados de los atributos correspondientes a sus relaciones.
**Por tanto, se eliminan las dependencias parciales identificadas y se cumple la segunda forma normal para las dependencias consideradas.**
---
# 10. TERCERA FORMA NORMAL (3FN)
## 10.1 Definición
Una tabla cumple la tercera forma normal cuando:
1. Cumple la segunda forma normal.
2. No presenta dependencias transitivas inapropiadas entre atributos no clave.
## 10.2 Problema identificado
Podría existir una tabla empleado diseñada de esta forma:
| id_empleado | nombre | id_departamento | nombre_departamento |
|---|---|---|---|
| 1 | Carlos | 1 | Ventas |
| 2 | Andrea | 1 | Ventas |
| 3 | José | 2 | Servicio |
El nombre del departamento se encontraría repetido.
Además:
- id_empleado determina id_departamento.
- id_departamento determina nombre_departamento.
Por lo tanto, existe una dependencia transitiva.
## 10.3 Solución aplicada
Se creó una tabla independiente para los departamentos.
### Tabla departamento
Contiene:
- id_departamento
- nombre
- descripcion
### Tabla empleado
Contiene:
- id_empleado
- id_departamento
- nombre
- apellido
- rol
- fecha_contratacion
- salario
La relación se establece utilizando una clave foránea.
## 10.4 Aplicación en otras entidades
También se separó la información de:
- Clientes y ventas.
- Vehículos y ventas.
- Proveedores y piezas.
- Vehículos y servicios.
Las tablas relacionadas almacenan identificadores en lugar de repetir todos los datos descriptivos.
## 10.5 Resultado
Se redujeron las dependencias transitivas identificadas.
La información correspondiente a cada entidad se administra desde su propia tabla.
**Por tanto, el diseño responde a los criterios de tercera forma normal para las dependencias descritas.**
---
# 11. FORMA NORMAL DE BOYCE-CODD (FNBC)
## 11.1 Definición
La forma normal de Boyce-Codd es una condición más estricta que la tercera forma normal.
Establece que, para cada dependencia funcional no trivial, el atributo o conjunto de atributos que determina otro valor debe ser una superclave.
## 11.2 Aplicación
En el diseño del concesionario se utilizan identificadores únicos para representar entidades.
Ejemplos:
- id_cliente identifica un cliente.
- id_empleado identifica un empleado.
- id_vehiculo identifica un vehículo.
- id_proveedor identifica un proveedor.
- id_pieza identifica una pieza.
Además, determinadas columnas poseen restricciones UNIQUE, como:
- vin
- codigo_pieza
- dpi
Estas restricciones ayudan a mantener identificadores alternativos únicos.
## 11.3 Resultado
Las principales dependencias funcionales definidas mediante los identificadores del sistema son compatibles con FNBC.
Una comprobación formal completa requeriría identificar todas las claves candidatas y dependencias funcionales impuestas por las reglas de negocio.
Esta revisión constituye el paso previo al análisis de cuarta forma normal.
---
# 12. CUARTA FORMA NORMAL (4FN)
## 12.1 Definición
La cuarta forma normal busca eliminar redundancias provocadas por dependencias multivaluadas independientes.
Una relación cumple 4FN si, para toda dependencia multivaluada no trivial, el determinante es una superclave.
Esta forma normal es especialmente importante cuando una entidad mantiene varios conjuntos independientes de valores.
## 12.2 Problema identificado
En el concesionario, los empleados pueden:
- Participar en distintos servicios.
- Tener varios horarios de trabajo.
Si se almacenara toda la información en una misma tabla, podría existir la siguiente estructura:
| id_empleado | id_servicio | dia_semana |
|---|---|---|
| 4 | 1 | Lunes |
| 4 | 1 | Martes |
| 4 | 3 | Lunes |
| 4 | 3 | Martes |
En este ejemplo se supone que la participación en servicios y los horarios son conjuntos independientes.
El empleado 4 tiene dos servicios y dos días laborales registrados.
Al mezclarlos, aparecen todas las combinaciones posibles.
Esto provoca redundancia y puede ocasionar anomalías de actualización.
## 12.3 Solución aplicada
Se separaron los dos conjuntos de información.
### Tabla empleado_servicio
Registra las participaciones de los empleados.
Atributos principales:
- id_empleado_servicio
- id_empleado
- id_servicio
- horas_trabajadas
- actividad_realizada
### Tabla horario_empleado
Registra los horarios laborales.
Atributos principales:
- id_horario
- id_empleado
- dia_semana
- hora_inicio
- hora_fin
De esta manera, los servicios realizados por un empleado no necesitan repetirse por cada día de su horario de trabajo.
## 12.4 Aplicación en otras relaciones
El mismo principio se utilizó para separar otros conjuntos de información.
### Servicios y piezas
Se implementó `detalle_servicio` para registrar los componentes utilizados en cada mantenimiento.
### Clientes potenciales y vehículos
Se implementó `interes_vehiculo` para registrar los vehículos que interesan a cada cliente potencial.
### Empleados y servicios
Se implementó `empleado_servicio`, permitiendo registrar múltiples participaciones sin mezclar esa información con los horarios laborales.
## 12.5 Resultado
Las relaciones multivaluadas independientes identificadas en los requerimientos se almacenan mediante tablas separadas.
Esto evita producir combinaciones innecesarias entre información que representa hechos diferentes.
**Con las dependencias de negocio consideradas, el diseño es compatible con los principios de 4FN.**
No obstante, una demostración formal completa de 4FN requiere comprobar todas las dependencias multivaluadas y las superclaves de cada relación.
---
# 13. RESUMEN DEL PROCESO DE NORMALIZACIÓN
| Forma normal | Problema que resuelve | Aplicación en el proyecto |
|---|---|---|
| 1FN | Valores no atómicos | Separación de listas y grupos repetitivos |
| 2FN | Dependencias parciales | Separación de piezas y detalles de servicios |
| 3FN | Dependencias transitivas | Separación de empleados y departamentos |
| FNBC | Determinantes que no son superclaves | Revisión de identificadores y dependencias |
| 4FN | Dependencias multivaluadas independientes | Separación de horarios y servicios de empleados |
## Beneficios obtenidos
La estructura diseñada permite:
1. Reducir la redundancia de datos.
2. Facilitar modificaciones.
3. Mejorar la integridad referencial.
4. Organizar correctamente las entidades.
5. Reducir anomalías de inserción y eliminación.
6. Facilitar las consultas SQL.
7. Permitir futuras ampliaciones del sistema.
---
# 14. CONSULTAS IMPLEMENTADAS
Se desarrollaron diez consultas SQL para responder a los requerimientos del concesionario.
## Consulta 1. Vehículos disponibles
Obtiene la información de los vehículos disponibles para la venta.
Permite conocer precios, marcas, modelos y características.
## Consulta 2. Clientes con compras recientes
Identifica las compras realizadas durante los últimos 30 días.
Relaciona clientes, ventas y vehículos.
## Consulta 3. Historial de servicios por vehículo
Muestra los mantenimientos realizados a un vehículo específico.
Incluye fechas, empleados participantes y detalles del servicio.
## Consulta 4. Proveedores de piezas utilizados
Identifica los proveedores de componentes utilizados en los mantenimientos.
Permite analizar las piezas suministradas y sus importes.
## Consulta 5. Rendimiento del personal de ventas
Calcula las ventas y comisiones de los empleados comerciales durante un período determinado.
## Consulta 6. Servicios realizados por un empleado
Identifica los mantenimientos realizados por un empleado específico.
Incluye vehículos atendidos y actividades realizadas.
## Consulta 7. Clientes potenciales y vehículos de interés
Relaciona las personas interesadas en comprar con los vehículos que desean adquirir.
Ayuda a identificar oportunidades comerciales.
## Consulta 8. Empleados del departamento de servicio
Muestra los empleados pertenecientes al departamento de servicio y sus horarios laborales.
## Consulta 9. Vehículos vendidos en un rango de precios
Identifica ventas realizadas dentro de un intervalo de precios.
Permite analizar las preferencias de compra según los importes.
## Consulta 10. Clientes con múltiples compras
Identifica clientes que realizaron más de una compra.
Permite conocer a los compradores recurrentes.
Todas las consultas se encuentran implementadas en el archivo:
`03_consultas.sql`
---
# 15. PRUEBAS REALIZADAS
Para comprobar el funcionamiento de la base de datos se realizaron las siguientes actividades:
1. Creación del contenedor PostgreSQL mediante Docker.
2. Creación de la base de datos `concesionario_db`.
3. Ejecución del archivo de estructura.
4. Verificación de las 13 tablas.
5. Ejecución del archivo de inserciones.
6. Verificación de los datos almacenados.
7. Ejecución de las diez consultas SQL.
8. Comprobación de los resultados.
9. Conexión de DBeaver con PostgreSQL.
10. Generación del diagrama entidad-relación.
## Resultado
Las tablas se crearon correctamente y las inserciones fueron comprobadas.
También se ejecutaron las diez consultas SQL, obteniendo resultados con los datos de prueba registrados.
---
# 16. CONCLUSIONES
Mediante el desarrollo del proyecto se implementó una base de datos relacional para administrar la información de un concesionario de vehículos.
La estructura permite organizar los registros de inventario, clientes, ventas, empleados, servicios, proveedores y clientes potenciales.
La utilización de claves primarias, claves foráneas y restricciones contribuye a mantener la integridad de los datos.
Además, las diez consultas implementadas permiten obtener información relevante para evaluar las ventas, los servicios realizados y las oportunidades comerciales.
El análisis de normalización desde 1FN hasta 4FN permitió justificar la separación de entidades, dependencias y relaciones multivaluadas independientes.
Finalmente, PostgreSQL, Docker y DBeaver facilitaron la implementación, ejecución y representación visual de la base de datos.
---

# FIN DE LA DOCUMENTACIÓN