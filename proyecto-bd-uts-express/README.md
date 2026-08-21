# UTS Express — Capa de Base de Datos
#Integrantes :
#Angelica Guadalupe Rodriguez Zazueta  
#Pablo Noé Menera López
## Proyecto Integrador — Bases de Datos

UTS Express es un sistema orientado a la gestión de productos, categorías, pedidos, usuarios, métodos de pago e inventario para una cafetería.

El proyecto tiene como objetivo implementar una capa de base de datos que permita almacenar, organizar, consultar y administrar la información generada por las diferentes operaciones del sistema.

La base de datos fue diseñada para mantener la integridad de la información mediante llaves primarias, llaves foráneas, restricciones y relaciones entre las diferentes entidades que forman parte del sistema.

---

## Descripción del proyecto

UTS Express permite gestionar la información necesaria para el funcionamiento de una cafetería escolar, incluyendo:

* Administración de usuarios.
* Administración de productos.
* Organización de productos mediante categorías y subcategorías.
* Gestión de proveedores.
* Administración de pedidos.
* Registro de detalles de cada pedido.
* Gestión de métodos de pago.
* Administración del carrito de compras.
* Control de inventario.
* Registro de reseñas y calificaciones de productos.
* Consultas para obtener información y reportes sobre las operaciones realizadas.

La base de datos utilizada por el proyecto se denomina:

**UTS_Express_DB**

---

## Objetivo

Diseñar e implementar una base de datos relacional funcional para UTS Express, aplicando los principales conceptos de diseño y administración de bases de datos.

Entre los objetivos principales se encuentran:

* Crear una estructura de base de datos organizada.
* Establecer relaciones entre las diferentes tablas.
* Garantizar la integridad de los datos.
* Insertar información de prueba para validar el funcionamiento de las consultas.
* Implementar operaciones de inserción, actualización, consulta y eliminación.
* Crear consultas de reportes mediante `INNER JOIN`.
* Utilizar funciones de agregación como `COUNT`, `SUM`, `AVG`, `MAX` y `MIN`.
* Aplicar `GROUP BY` y `HAVING` para obtener información agrupada y filtrada.
* Mantener los scripts SQL organizados y separados de acuerdo con su función.

---

## Tecnologías utilizadas

El proyecto utiliza las siguientes tecnologías:

* **SQL Server** — Sistema gestor de base de datos.
* **SQL** — Lenguaje utilizado para la creación, manipulación y consulta de la base de datos.
* **C#** — Lenguaje utilizado para el desarrollo de la aplicación.
* **Windows Forms** — Tecnología utilizada para la interfaz de la aplicación.
* **GitHub** — Plataforma utilizada para almacenar y presentar el proyecto.

---

## Estructura de la base de datos

La base de datos `UTS_Express_DB` está conformada por las siguientes tablas:

* `Usuarios`
* `Metodo_Pago`
* `Menu`
* `Categoria`
* `Producto`
* `Pedido`
* `DetallePedido`
* `Reseña`
* `Carrito`
* `Proveedor`
* `Inventario`

Las tablas se encuentran relacionadas mediante llaves primarias y llaves foráneas para mantener la integridad referencial de la información.

La tabla `Categoria` permite manejar categorías y subcategorías mediante la relación con `Id_CategoriaPadre`.

---

## Estructura del repositorio

El repositorio está organizado de la siguiente manera:


proyecto-bd-uts-express/
│
├── README.md
│
├── docs/
│   │
│   ├── etapa-1-requerimientos/
│   │   ├── historias_usuario.pdf
│   │   ├── especificaciones_tecnicas.pdf
│   │   └── modelo_dominio.png
│   │
│   └── etapa-2-modelado/
│       ├── diagrama_entidad_relacion.png
│       ├── diagrama_relacional.png
│       └── diccionario_datos.xlsx
│
├── sql/
│   ├── 01_ddl_schema.sql
│   ├── 02_seed_data.sql
│   ├── 03_dml_transaccional.sql
│   └── 04_dml_analitico_avanzado.sql
│
└── backups/
    └── backup_inicial.bak


---

# Scripts SQL

La carpeta `sql` contiene los scripts necesarios para crear, poblar, manipular y analizar la base de datos.

## 01 — DDL Schema

Archivo:


------------------sql/01_ddl_schema.sql------------------


Este script contiene la definición de la estructura de la base de datos.

Incluye:

* Creación de la base de datos.
* Creación de tablas.
* Definición de Primary Keys.
* Definición de Foreign Keys.
* Tipos de datos.
* Restricciones `NOT NULL`.
* Restricciones `UNIQUE`.
* Restricciones `CHECK`.
* Valores `DEFAULT`.
* Relaciones entre las tablas.

El orden de creación de las tablas se establece considerando las relaciones existentes entre ellas, creando primero las tablas padre y posteriormente las tablas que dependen de ellas.

---

## 02 — Seed Data

Archivo:


------------------sql/02_seed_data.sql------------------


Este script contiene los datos iniciales de prueba de la base de datos.

Los registros permiten comprobar el funcionamiento de las diferentes consultas y operaciones del sistema.

Se incluyen datos relacionados con:

* Usuarios.
* Métodos de pago.
* Categorías.
* Menús.
* Proveedores.
* Productos.
* Pedidos.
* Detalles de pedidos.
* Reseñas.
* Carritos.
* Inventario.

Los datos se encuentran relacionados de manera coherente para permitir la ejecución de consultas sin resultados vacíos.

---

## 03 — DML Transaccional

Archivo:

------------------sql/03_dml_transaccional.sql------------------

Este script contiene operaciones utilizadas para demostrar la manipulación de información de la base de datos.

Incluye ejemplos de:

* `INSERT`
* `UPDATE`
* `SELECT`
* Eliminación física o lógica mediante `DELETE`.

Estas operaciones representan acciones que pueden realizarse directamente desde la aplicación Windows Forms, como registrar productos, actualizar información, consultar registros y desactivar elementos.

---

## 04 — DML Analítico Avanzado

Archivo:


------------------sql/04_dml_analitico_avanzado.sql------------------


Este script contiene consultas orientadas a la generación de información y reportes para UTS Express.

Incluye:

* Consultas con `INNER JOIN`.
* Consultas con `COUNT()`.
* Consultas con `SUM()`.
* Consultas con `AVG()`.
* Consultas con `MAX()`.
* Consultas con `MIN()`.
* Agrupaciones mediante `GROUP BY`.
* Filtros de grupos mediante `HAVING`.

Cada consulta incluye un comentario explicando la pregunta de negocio que busca responder.

---

# Documentación

La carpeta `docs` contiene la documentación relacionada con las diferentes etapas del proyecto.

## Etapa 1 — Requerimientos

Ubicación:


------------------docs/etapa-1-requerimientos/------------------


Contiene los documentos relacionados con el análisis y definición inicial del sistema:

* Historias de usuario.
* Especificaciones técnicas.
* Modelo de dominio.

## Etapa 2 — Modelado

Ubicación:


------------------docs/etapa-2-modelado/------------------


Contiene los elementos relacionados con el modelado de la base de datos:

* Diagrama entidad-relación.
* Diagrama relacional.
* Diccionario de datos.

---

# Respaldo

La carpeta `backups` contiene un respaldo inicial de la base de datos.

Archivo:


------------------backups/backup_inicial.bak------------------


Este respaldo permite conservar una copia de la base de datos utilizada durante el desarrollo del proyecto.

---

# Orden recomendado de ejecución

Para reconstruir la base de datos desde cero, se recomienda ejecutar los scripts SQL en el siguiente orden:


                                              01_ddl_schema.sql
                                                      ↓
                                              02_seed_data.sql
                                                      ↓
                                              03_dml_transaccional.sql
                                                      ↓
                                              04_dml_analitico_avanzado.sql


### 1. Crear la estructura

Ejecutar:


------------------01_ddl_schema.sql------------------


Este script crea la base de datos y sus tablas.

### 2. Insertar los datos

Ejecutar:


------------------02_seed_data.sql----------------------


Este script agrega los registros de prueba.

### 3. Probar las operaciones

Ejecutar:


------------------03_dml_transaccional.sql----------------------


Este script permite comprobar las operaciones de manipulación de datos.

### 4. Ejecutar los reportes

Ejecutar:


-----------04_dml_analitico_avanzado.sql------------------


Este script permite comprobar las consultas de análisis y generación de información.

---

# Integridad de los datos

La base de datos utiliza diferentes mecanismos para mantener la integridad de la información.

Entre ellos se encuentran:

* Llaves primarias para identificar de forma única cada registro.
* Llaves foráneas para establecer relaciones entre tablas.
* Restricciones "NOT NULL" para evitar información obligatoria incompleta.
* Restricciones "UNIQUE" para evitar valores duplicados donde sea necesario.
* Restricciones "CHECK" para validar valores permitidos.
* Valores "DEFAULT" para establecer valores predeterminados.
* Relaciones entre tablas para mantener la integridad referencial.

---

# Modelo general de funcionamiento

El flujo principal de información del sistema puede representarse de la siguiente manera:

USUARIO
   │
   ├───────────────┐
   │               │
   ▼               ▼
CARRITO          PEDIDO
                   │
                   ▼
             DETALLE PEDIDO
                   │
                   ▼
                PRODUCTO
                │       │
                ▼       ▼
            CATEGORIA  PROVEEDOR
                │
                ▼
             INVENTARIO


Los pedidos también se relacionan con los métodos de pago y los productos pueden recibir reseñas por parte de los usuarios.

---

# Funcionalidades relacionadas con la base de datos

La capa de base de datos permite respaldar las principales operaciones del sistema UTS Express:

1. Registrar usuarios.
2. Administrar productos.
3. Organizar productos por categorías.
4. Administrar proveedores.
5. Consultar disponibilidad de productos.
6. Gestionar carritos de compra.
7. Registrar pedidos.
8. Registrar los productos incluidos en cada pedido.
9. Gestionar métodos de pago.
10. Actualizar información de productos.
11. Controlar el inventario.
12. Registrar reseñas y calificaciones.
13. Generar consultas y reportes.

---

# Conclusión

La base de datos de UTS Express proporciona una estructura organizada para administrar la información necesaria para el funcionamiento del sistema.

La separación de los scripts SQL permite diferenciar claramente la creación de la estructura, la inserción de datos de prueba, las operaciones transaccionales y las consultas analíticas.

De esta manera, el proyecto demuestra la aplicación de conceptos fundamentales de bases de datos relacionales, incluyendo diseño de tablas, relaciones, integridad de datos, manipulación de información, consultas mediante `JOIN` y análisis mediante funciones de agregación y agrupación.

---

## Repositorio

Este proyecto se encuentra disponible públicamente en GitHub como parte de la entrega del Proyecto Integrador de la asignatura de Bases de Datos.
