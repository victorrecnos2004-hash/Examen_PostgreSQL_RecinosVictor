# 🚘 SISTEMA DE GESTIÓN DE CONCESIONARIO DE VEHÍCULOS
### 🗄️ Examen Final de Bases de Datos | PostgreSQL
**Diseño, implementación, normalización y consultas de una base de datos relacional para la administración de un concesionario de vehículos.**
---
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-17-336791?style=for-the-badge&logo=postgresql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Container-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Database-4479A1?style=for-the-badge)
![DBeaver](https://img.shields.io/badge/DBeaver-ERD-382923?style=for-the-badge)
![GitHub](https://img.shields.io/badge/GitHub-Repository-181717?style=for-the-badge&logo=github&logoColor=white)
### 👨‍💻 Información del proyecto
| Información | Descripción |
|:---|:---|
| **Estudiante** | Víctor Manuel Recinos Gómez |
| **Proyecto** | Examen Final PostgreSQL |
| **Repositorio** | Examen_PostgreSQL_RecinosVictor |
| **Base de datos** | concesionario_db |
| **Motor** | PostgreSQL 17 |
| **Entorno** | Docker |
| **Editor** | Visual Studio Code |
| **Herramienta de modelado** | DBeaver |
| **Lenguaje** | SQL |
| **Normalización** | Hasta cuarta forma normal (4FN) |
---
## 📑 ÍNDICE
1. [Descripción del proyecto](#-descripción-del-proyecto)
2. [Objetivos](#-objetivos)
3. [Tecnologías utilizadas](#-tecnologías-utilizadas)
4. [Arquitectura de la base de datos](#-arquitectura-de-la-base-de-datos)
5. [Modelo entidad-relación](#-modelo-entidad-relación)
6. [Normalización](#-normalización)
7. [Estructura del repositorio](#-estructura-del-repositorio)
8. [Instalación y configuración](#-instalación-y-configuración)
9. [Ejecución de scripts SQL](#-ejecución-de-scripts-sql)
10. [Consultas implementadas](#-consultas-implementadas)
11. [Pruebas y validación](#-pruebas-y-validación)
12. [Conclusiones](#-conclusiones)
13. [Autor](#-autor)
---
# 📖 DESCRIPCIÓN DEL PROYECTO
El presente proyecto consiste en el diseño y desarrollo de una base de datos relacional para un concesionario de vehículos.
Su finalidad es mejorar la administración de información mediante la implementación de un sistema estructurado que permita registrar y consultar datos relacionados con las operaciones del establecimiento.
La base de datos permite gestionar:
- 🚗 Inventario de vehículos nuevos y usados.
- 👥 Información de clientes.
- 💰 Transacciones de ventas.
- 👨‍💼 Empleados y departamentos.
- 🔧 Historial de mantenimientos.
- 🛠️ Piezas utilizadas en servicios.
- 🚚 Proveedores de repuestos.
- 📅 Horarios laborales.
- 📊 Rendimiento del personal de ventas.
- 🎯 Clientes potenciales.
El proyecto utiliza **PostgreSQL 17** como sistema gestor de bases de datos y **Docker** para ejecutar el servidor de manera aislada.
La estructura fue diseñada mediante principios de normalización relacional, considerando hasta la cuarta forma normal.
---
# 🎯 OBJETIVOS
## Objetivo general
Diseñar e implementar una base de datos relacional en PostgreSQL que permita administrar eficientemente la información de un concesionario de vehículos, utilizando estructuras normalizadas y consultas SQL para mejorar la gestión de sus operaciones.
## Objetivos específicos
- Diseñar el modelo conceptual, lógico y físico de la base de datos.
- Implementar las tablas necesarias para representar las entidades.
- Establecer relaciones mediante claves primarias y foráneas.
- Aplicar restricciones para mejorar la integridad de los datos.
- Registrar información de prueba.
- Desarrollar las diez consultas solicitadas.
- Aplicar principios de normalización hasta 4FN.
- Representar gráficamente las relaciones.
- Ejecutar PostgreSQL mediante Docker.
- Documentar la implementación del proyecto.
---
# 🛠️ TECNOLOGÍAS UTILIZADAS
| Tecnología | Función |
|:---|:---|
| 🐘 PostgreSQL 17 | Sistema gestor de bases de datos |
| 🐳 Docker | Ejecución del servidor PostgreSQL |
| 💻 Visual Studio Code | Desarrollo de scripts SQL |
| 🦫 DBeaver | Administración y generación del diagrama E-R |
| 🗃️ SQL | Creación, inserción y consultas |
| 📝 Markdown | Documentación del proyecto |
| 🔄 Git | Control de versiones |
| ☁️ GitHub | Almacenamiento del repositorio |
---
# 🏗️ ARQUITECTURA DE LA BASE DE DATOS
La base de datos está organizada en **13 tablas relacionadas**.
Estas tablas permiten representar las diferentes entidades y operaciones del concesionario.
## 📋 Diccionario general de tablas
| N.º | Tabla | Descripción |
|:---:|:---|:---|
| 01 | `departamento` | Departamentos del concesionario |
| 02 | `empleado` | Información del personal |
| 03 | `cliente` | Registro de clientes |
| 04 | `vehiculo` | Inventario de vehículos |
| 05 | `venta` | Transacciones de ventas |
| 06 | `servicio` | Mantenimientos y reparaciones |
| 07 | `empleado_servicio` | Empleados asignados a servicios |
| 08 | `proveedor` | Proveedores de repuestos |
| 09 | `pieza` | Catálogo de piezas |
| 10 | `detalle_servicio` | Piezas utilizadas en servicios |
| 11 | `horario_empleado` | Horarios laborales |
| 12 | `cliente_potencial` | Personas interesadas en comprar |
| 13 | `interes_vehiculo` | Vehículos de interés |
## 🔗 Relaciones principales
La estructura incorpora relaciones de diferentes cardinalidades.
### Relaciones uno a muchos (1:N)
- Departamento → Empleados
- Cliente → Ventas
- Empleado → Ventas
- Vehículo → Servicios
- Proveedor → Piezas
- Empleado → Horarios
### Relaciones muchos a muchos (N:M)
- Empleados ↔ Servicios
- Servicios ↔ Piezas
- Clientes potenciales ↔ Vehículos
Estas relaciones se implementaron mediante tablas asociativas.
### Relación vehículo y venta
Un vehículo puede tener como máximo una venta registrada en este modelo.
La restricción `UNIQUE` aplicada a `venta.id_vehiculo` evita registrar dos ventas del mismo vehículo.
---
# 🖼️ MODELO ENTIDAD-RELACIÓN
Para representar visualmente la estructura de la base de datos se utilizó DBeaver.
El diagrama muestra las tablas, claves primarias, claves foráneas y relaciones existentes.
## Diagrama E-R
![Diagrama Entidad-Relación del Concesionario](dconcesionario_db - public.png)
> **Nota:** La imagen debe guardarse en `diagramas/diagrama_ER.png` para visualizarse correctamente en GitHub.
El modelo permite identificar las relaciones entre las diferentes entidades y comprender la organización general de la información.
---
# 📚 NORMALIZACIÓN
La base de datos fue diseñada considerando los principios de normalización relacional hasta la **cuarta forma normal (4FN)**.
Su objetivo es reducir redundancias y prevenir anomalías relacionadas con la administración de los datos.
| Forma normal | Principio aplicado |
|:---|:---|
| **1FN** | Valores atómicos y eliminación de grupos repetitivos |
| **2FN** | Eliminación de dependencias parciales |
| **3FN** | Eliminación de dependencias transitivas |
| **FNBC** | Revisión de determinantes y superclaves |
| **4FN** | Separación de dependencias multivaluadas independientes |
### Aplicación en el proyecto
Se implementaron tablas especializadas para separar los diferentes conjuntos de información.
Por ejemplo:
- `empleado_servicio` registra participaciones en servicios.
- `horario_empleado` almacena horarios laborales.
- `detalle_servicio` registra piezas utilizadas.
- `interes_vehiculo` administra los intereses comerciales.
Estas separaciones permiten evitar combinaciones innecesarias entre hechos independientes.
La justificación de 4FN se basa en las dependencias identificadas en los requerimientos del concesionario.
📘 **Documentación completa:**
[Consultar el proceso de normalización](04_documentacion.md)
---
# 📂 ESTRUCTURA DEL REPOSITORIO
El proyecto está organizado de la siguiente manera:
```text
Examen_PostgreSQL_RecinosVictor/
│
├── 📄 README.md
│
├── 🗄️ 01_Estructura.sql
│
├── 📝 02_inserciones.sql
│
├── 🔎 03_consultas.sql
│
├── 📚 04_documentacion.md
│
└── 📁 diagramas/
    │
    └── 🖼️ diagrama_ER.png
```
## Descripción de los archivos
| Archivo | Contenido |
|:---|:---|
| `01_Estructura.sql` | Creación de las 13 tablas, claves y restricciones |
| `02_inserciones.sql` | Inserción de datos ficticios de prueba |
| `03_consultas.sql` | Implementación de las diez consultas |
| `04_documentacion.md` | Modelos y normalización hasta 4FN |
| `diagrama_ER.png` | Representación gráfica de la base de datos |
| `README.md` | Presentación e instrucciones del proyecto |
---
# 🐳 INSTALACIÓN Y CONFIGURACIÓN
## 1. Requisitos previos
Para ejecutar el proyecto se necesita:
- Docker instalado y funcionando.
- Acceso a una terminal.
- Los archivos SQL del repositorio.
- DBeaver, opcionalmente, para visualizar la base de datos.
No es necesario instalar PostgreSQL directamente en el sistema operativo.
## 2. Descargar la imagen de PostgreSQL
Ejecutar:
```bash
docker pull postgres:17
```
Este comando descarga la imagen oficial de PostgreSQL 17.
## 3. Crear el contenedor
Desde la terminal ejecutar:
```bash
docker run \
  --name postgres_examen \
  -e POSTGRES_USER=postgres \
  -e POSTGRES_PASSWORD=admin123 \
  -e POSTGRES_DB=concesionario_db \
  -p 127.0.0.1:5433:5432 \
  -v concesionario_datos:/var/lib/postgresql/data \
  -d postgres:17
```
**Nota de seguridad:** `admin123` es una contraseña de ejemplo utilizada únicamente para pruebas locales. En otros entornos debe sustituirse por una contraseña segura.
El contenedor se configura con:
| Parámetro | Valor |
|:---|:---|
| Contenedor | `postgres_examen` |
| Imagen | `postgres:17` |
| Usuario | `postgres` |
| Base de datos | `concesionario_db` |
| Puerto externo | `5433` |
| Puerto interno | `5432` |
| Volumen | `concesionario_datos` |
> **Importante:** Ejecutar la creación del contenedor únicamente si no existe previamente otro contenedor con ese nombre. El puerto 5433 también debe estar disponible.
## 4. Verificar el contenedor
```bash
docker ps
```
El contenedor debe mostrar el estado:
```text
Up
```
## 5. Conectarse a PostgreSQL
```bash
docker exec -it postgres_examen \
psql -U postgres -d concesionario_db
```
Una vez conectado debe aparecer:
```text
concesionario_db=#
```
Para salir de PostgreSQL:
```text
\q
```
---
# 🗄️ EJECUCIÓN DE SCRIPTS SQL
Los archivos deben ejecutarse en el orden correcto para respetar las dependencias entre tablas.
**Los comandos siguientes se ejecutan desde la terminal del sistema, en la carpeta raíz del proyecto. No deben escribirse dentro de `psql`.**
## PASO 1. Crear la estructura
```bash
docker exec -i postgres_examen \
psql -v ON_ERROR_STOP=1 -U postgres -d concesionario_db \
< 01_Estructura.sql
```
Este archivo crea:
- 13 tablas.
- Claves primarias.
- Claves foráneas.
- Restricciones.
- Índices.
**Ejecutar solo sobre una base de datos que todavía no tenga las tablas creadas.**
## PASO 2. Insertar los datos
```bash
docker exec -i postgres_examen \
psql -v ON_ERROR_STOP=1 -U postgres -d concesionario_db \
< 02_inserciones.sql
```
Se registran datos ficticios para comprobar las operaciones del concesionario.
Los datos incluyen:
- Departamentos.
- Empleados.
- Clientes.
- Vehículos.
- Ventas.
- Servicios.
- Proveedores.
- Piezas.
- Horarios.
- Clientes potenciales.
**Las inserciones deben ejecutarse una sola vez sobre las tablas vacías.**
## PASO 3. Ejecutar las consultas
```bash
docker exec -i postgres_examen \
psql -v ON_ERROR_STOP=1 -U postgres -d concesionario_db \
< 03_consultas.sql
```
El archivo ejecuta las diez consultas solicitadas.
Estas consultas son de lectura y no modifican los registros de la base de datos.
---
# 🔎 CONSULTAS IMPLEMENTADAS
Se desarrollaron diez consultas utilizando instrucciones SQL para consultar y analizar la información almacenada.
| N.º | Consulta | Objetivo |
|:---:|:---|:---|
| 01 | Vehículos disponibles | Identificar vehículos en inventario |
| 02 | Compras recientes | Consultar transacciones recientes |
| 03 | Historial por vehículo | Obtener mantenimientos realizados |
| 04 | Proveedores utilizados | Identificar proveedores de piezas usadas |
| 05 | Rendimiento de ventas | Calcular ventas y comisiones |
| 06 | Servicios por empleado | Consultar trabajos realizados |
| 07 | Clientes potenciales | Identificar oportunidades comerciales |
| 08 | Empleados de servicio | Consultar trabajadores y horarios |
| 09 | Ventas por rango de precios | Analizar ventas según su importe |
| 10 | Clientes recurrentes | Identificar clientes con múltiples compras |
## Operaciones SQL utilizadas
Durante el desarrollo se utilizaron:
- `SELECT`
- `INNER JOIN`
- `LEFT JOIN`
- `WHERE`
- `BETWEEN`
- `GROUP BY`
- `HAVING`
- `ORDER BY`
- `COUNT`
- `SUM`
- `MIN`
- `MAX`
- `COALESCE`
- `STRING_AGG`
Estas instrucciones permiten relacionar tablas, filtrar información y generar resultados útiles para el análisis.
---
# 🧪 PRUEBAS Y VALIDACIÓN
Se realizaron diferentes pruebas para verificar el funcionamiento de la base de datos.
## Verificación de tablas
```bash
docker exec -it postgres_examen \
psql -U postgres -d concesionario_db -c "\dt"
```
**Resultado esperado:**
13 tablas en el esquema público.
## Verificación del inventario
```bash
docker exec -it postgres_examen \
psql -U postgres -d concesionario_db \
-c "SELECT id_vehiculo, marca, modelo, precio, disponible FROM vehiculo;"
```
**Resultado esperado con los datos iniciales:**
9 vehículos registrados.
## Verificación de vehículos disponibles
```sql
SELECT marca, modelo, precio
FROM vehiculo
WHERE disponible = TRUE;
```
**Resultado esperado con los datos iniciales:**
3 vehículos disponibles.
## Verificación de ventas
```sql
SELECT COUNT(*) AS total_ventas
FROM venta;
```
***Resultado*esperado con los datos iniciales:**
6 ventas.
## Verificación de cl*entes recurrentes
*``sql
SELECT id_cliente,*COUNT(*) AS compras
FROM venta
GROUP BY id_cliente
HAVING COUNT(*) > 1;
```
**Resultado esperado c*n los datos iniciales:**
2 client*s con múltiples compras.
> Los re*ultados están basados en los datos*ón.
- ✅ Documentar el proceso de normalización hasta 4FN.
El sistema constituye una base relacional para la administración de operaciones del concesionario.
---
# 📝 CONCLUSIONES
La implementación de esta base de datos permitió aplicar conceptos fundamentales del diseño y administración de sistemas relacionales.
PostgreSQL proporcionó el entorno necesario para almacenar información y ejecutar consultas relacionadas con los procesos del concesionario.
El uso de claves primarias, foráneas y restricciones permitió definir relaciones explícitas entre las entidades.
La normalización facilitó la separación de información y la reducción de redundancias innecesarias.
Asimismo, las consultas desarrolladas permiten obtener información relevante sobre inventario, ventas, empleados, mantenimientos y clientes potenciales.
Finalmente, la utilización de Docker, DBeaver, Visual Studio Code y GitHub permitió organizar el desarrollo y documentar los resultados del examen.
---
# 👨‍💻 AUTOR
## Víctor Manuel Recinos Gómez
**Estudiante de Ingeniería en Ciencias y Sistemas**
**Universidad de San Carlos de Guatemala**
### Tecnologías aplicadas
`PostgreSQL` · `SQL` · `Docker` · `DBeaver` · `Git` · `GitHub`
---
## 📚 REFERENCIAS
- [Documentación oficial de PostgreSQL 17](https://www.postgresql.org/docs/17/)
- https://docs.docker.com/
- [Documentación de DBeaver](https://dbeaver.com/docs/dbeaver/)
- https://docs.github.com/
---
### 🚘 SISTEMA DE GESTIÓN DE CONCESIONARIO DE VEHÍCULOS
**Proyecto académico desarrollado con PostgreSQL 17.**
Diseñado para aplicar conocimientos de modelado relacional, normalización, integridad referencial y consultas SQL.
**© 2026 | Víctor Manuel Recinos Gómez**
