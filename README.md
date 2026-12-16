# RetailPro | TechStore — Proyecto de análisis comercial con SQL

## 1. Descripción del proyecto

RetailPro es un proyecto académico de análisis comercial desarrollado en el marco del trayecto de Ingeniería de Datos de CODERHOUSE. La etapa SQL utiliza la base de datos `Ventas_Tech_DB`, implementada en Microsoft SQL Server, para organizar información de clientes, productos, categorías y ventas.

El objetivo es construir una base relacional y aplicar consultas SQL que permitan explorar la facturación, el volumen de unidades vendidas, el comportamiento de los clientes y la relación entre las entidades comerciales.

> **Alcance:** los datos del repositorio son datos de prueba. Las consultas permiten analizar facturación y cantidades; no permiten calcular rentabilidad real porque el modelo no incorpora costos de adquisición o fabricación.

## 2. Tecnologías y recursos

- Microsoft SQL Server.
- SQL: DDL y DML.
- Consultas SELECT y funciones de agregación.
- INNER JOIN, LEFT JOIN y UNION ALL.
- CTE (Common Table Expressions) y CASE WHEN.
- GitHub para versionado y publicación de los scripts.
- SQL Server Management Studio (SSMS) como entorno sugerido de ejecución.

## 3. Estructura del repositorio

| Archivo | Contenido |
|---|---|
| `ventas_tech_db.sql` | Creación de la base, definición de tablas y relaciones, carga de datos de prueba y consultas de validación. |
| `m4_consultas_negocio.sql` | Resumen mensual, ticket promedio, ranking de productos, análisis de clientes recurrentes y comparación de facturación por producto. |
| `m5_consultas_joins.sql .sql` | Consultas de integración con INNER JOIN, LEFT JOIN y UNION ALL. |

**Nota sobre el nombre del archivo M5:** se conserva aquí el nombre exacto publicado actualmente en el repositorio. Tiene un espacio antes de la segunda extensión `.sql`; se recomienda normalizarlo en una futura tarea de mantenimiento.

## 4. Modelo de datos

La base contiene cuatro tablas:

- **categorias:** identificador, nombre y descripción de cada categoría.
- **clientes:** identificador, nombre, email, ciudad y fecha de registro.
- **productos:** identificador, nombre, categoría, precio, stock y estado de actividad.
- **ventas:** identificador de venta, cliente, producto, cantidad, precio unitario y fecha de venta.

### Relaciones entre tablas

Las claves foráneas establecen las siguientes relaciones:

- `categorias.id_categoria` → `productos.id_categoria`
- `productos.id_producto` → `ventas.id_producto`
- `clientes.id_cliente` → `ventas.id_cliente`

Vista simplificada del modelo:

```text
categorias (1) ───── (N) productos (1) ───── (N) ventas (N) ───── (1) clientes
```

Cada producto puede pertenecer a una categoría y registrar ventas. Cada venta referencia un cliente y un producto.

## 5. Instalación y ejecución

### Requisitos

- Una instancia de Microsoft SQL Server.
- SQL Server Management Studio (SSMS) u otra herramienta compatible.
- Permisos para crear la base de datos.

### Orden de ejecución

1. Clonar o descargar este repositorio.
2. Abrir SSMS y conectarse a la instancia de SQL Server.
3. Abrir y ejecutar `ventas_tech_db.sql`. El script crea `Ventas_Tech_DB`, define las tablas y relaciones, carga los datos de prueba y ejecuta consultas de validación.
4. Abrir y ejecutar `m4_consultas_negocio.sql` para realizar los análisis comerciales.
5. Abrir y ejecutar `m5_consultas_joins.sql .sql` para ejecutar las consultas de integración.

**Advertencia importante:** el script de creación contiene instrucciones `DROP TABLE IF EXISTS`. Antes de recrear las tablas, elimina las tablas existentes en el orden indicado. Por lo tanto, volver a ejecutar el script reemplaza los datos actuales por los datos de prueba incluidos. No ejecutarlo en una base con información que se desee conservar.

## 6. Consultas de análisis comercial

### M4 — Consultas de negocio

El archivo `m4_consultas_negocio.sql` contiene cuatro análisis:

1. Resumen mensual de facturación y cantidad de registros/pedidos.
2. Cálculo del ticket promedio mensual.
3. Ranking de los cinco productos con mayor facturación, incluyendo unidades vendidas.
4. Comparación de la facturación de cada producto respecto del promedio de facturación por producto, mediante CTE y CASE WHEN.

#### Resultados documentados de marzo

- Facturación mensual informada: **$6.444**.
- Cantidad informada por la consulta: **10**.
- Ticket promedio calculado: **$644,40**.
- En el ranking Top 5, el producto 1 registra **$3.600** y el producto 3 **$1.350**.

La suma de facturación de los cinco productos mostrados en el ranking es **$6.084**, es decir, existe una diferencia de **$360** respecto del resumen mensual. Esta diferencia debe revisarse al interpretar los resultados; no se atribuye una causa sin verificar los criterios y el alcance de las consultas.

### M5 — Integración de tablas

El archivo M5 incluye cuatro consultas:

1. Vista base de ventas mediante INNER JOIN, integrando clientes, productos y categorías.
2. Identificación de clientes sin ventas mediante LEFT JOIN.
3. Identificación de productos sin ventas mediante LEFT JOIN.
4. Consolidación de ventas por canal mediante UNION ALL.

En la cuarta consulta, los canales `Online` y `Presencial` se asignan según una regla basada en la fecha de venta (antes o desde el 10 de marzo de 2024). No son valores leídos de una columna `canal` almacenada en la tabla `ventas`.

## 7. Resultados y aprendizajes del proyecto

Los ejercicios permiten observar que los productos pueden tener comportamientos distintos según se mida facturación o unidades vendidas. En los resultados de marzo, el producto 1 lidera la facturación del ranking, mientras que el producto 2 lidera en unidades.

Estos resultados son descriptivos y corresponden a los datos de prueba disponibles. Para transformar estos hallazgos en decisiones comerciales se requiere validar su consistencia e incorporar información complementaria, como costos, márgenes, stock y evolución histórica.

## 8. Limitaciones y próximos desarrollos

### Limitaciones actuales

- La base contiene un conjunto acotado de datos de prueba y un único período de ventas.
- No se incorporan costos de productos, por lo que no se puede calcular margen ni rentabilidad real.
- La clasificación de canal de M5 se deriva de una regla temporal y no de un atributo persistido en la tabla de ventas.
- Los resultados del ranking Top 5 no deben confundirse con la facturación mensual total.

### Evolución prevista

El proyecto se amplía en etapas posteriores del trayecto:

- **M6:** preparación y transformación de datos mediante Power Query y proceso ETL.
- **M8:** modelo de datos, dimensión calendario y medidas DAX.
- **M11:** implementación y validación del dashboard de análisis comercial en Power BI.

La incorporación de costos, mayor cobertura temporal y dimensiones comerciales adicionales permitirá profundizar el análisis de rentabilidad y apoyar decisiones de negocio.

## 9. Autor y repositorio

**Proyecto:** RetailPro / TechStore  
**Trayecto:** Ingeniería de Datos — CODERHOUSE  
**Motor de base de datos:** Microsoft SQL Server  
**Repositorio:** [checkpoint-sql-techstore](https://github.com/JulianoPeralta/checkpoint-sql-techstore)

Proyecto académico desarrollado con fines de aprendizaje y análisis de datos.
