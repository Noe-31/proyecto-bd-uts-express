-- ============================================================================
-- SCRIPT: 01_ddl_schema.sql
-- PROYECTO: UTS Express 
-- ============================================================================

CREATE DATABASE UTS_Express_DB;
GO

USE UTS_Express_DB;
GO

-- 1. ENTIDADES PADRE
CREATE TABLE Usuarios (
    Id_Usuario INT IDENTITY(1,1) PRIMARY KEY,
    Matricula VARCHAR(50) NOT NULL UNIQUE,
    Contraseña VARCHAR(100) NOT NULL,
    Rol VARCHAR(20) NOT NULL CHECK (Rol IN ('Cliente', 'Administrador'))
);

CREATE TABLE Menu (
    Id_Menu INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL
);

CREATE TABLE Metodo_Pago (
    Id_Metodo_Pago INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL -- 'Efectivo', 'Tarjeta'
);

CREATE TABLE Proveedor (
    Id_Proveedor INT IDENTITY(1,1) PRIMARY KEY,
    Nombre_Empresa VARCHAR(100) NOT NULL,
    Contacto VARCHAR(100) NULL,
    Telefono VARCHAR(20) NULL,
    Correo VARCHAR(100) NULL,
    Direccion VARCHAR(255) NULL
);

-- 2. ENTIDADES HIJAS 
CREATE TABLE Categoria (
    Id_Categoria INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Id_Menu INT NOT NULL FOREIGN KEY REFERENCES Menu(Id_Menu),
    Id_CategoriaPadre INT NULL FOREIGN KEY REFERENCES Categoria(Id_Categoria)
);

CREATE TABLE Producto (
    Id_Producto INT IDENTITY(1,1) PRIMARY KEY,
    Id_Categoria INT NOT NULL FOREIGN KEY REFERENCES Categoria(Id_Categoria),
    Nombre VARCHAR(100) NOT NULL,
    Descripción VARCHAR(255) NOT NULL,
    Precio DECIMAL(10,3) NOT NULL,
    Imagen VARCHAR(255) NOT NULL
);

CREATE TABLE Inventario (
    Id_Inventario INT IDENTITY(1,1) PRIMARY KEY,
    Id_Producto INT NOT NULL FOREIGN KEY REFERENCES Producto(Id_Producto) ON DELETE CASCADE,
    Cantidad_Disponible INT NOT NULL CHECK (Cantidad_Disponible >= 0),
    Stock_Minimo INT NOT NULL DEFAULT 5,
    Stock_Maximo INT NOT NULL DEFAULT 100,
    Ultima_Actualizacion DATETIME DEFAULT GETDATE(),
    Id_Proveedor INT NOT NULL FOREIGN KEY REFERENCES Proveedor(Id_Proveedor)
);

CREATE TABLE Pedido (
    Id_Pedido INT IDENTITY(1,1) PRIMARY KEY,
    Id_Usuario INT NOT NULL FOREIGN KEY REFERENCES Usuarios(Id_Usuario),
    Fecha_Pedido DATETIME DEFAULT GETDATE(),
    Total DECIMAL(10,3) NOT NULL,
    Estado VARCHAR(50) NOT NULL, -- 'Completado', 'Pendiente'
    Id_Metodo_Pago INT NOT NULL FOREIGN KEY REFERENCES Metodo_Pago(Id_Metodo_Pago)
);

-- 3. ENTIDADES PUENTE
CREATE TABLE DetallePedido (
    Id_Detalle INT IDENTITY(1,1) PRIMARY KEY,
    Id_Pedido INT NOT NULL FOREIGN KEY REFERENCES Pedido(Id_Pedido) ON DELETE CASCADE,
    Id_Producto INT NOT NULL FOREIGN KEY REFERENCES Producto(Id_Producto),
    Cantidad INT NOT NULL CHECK (Cantidad > 0),
    Precio_Unitario DECIMAL(10,3) NOT NULL
);

CREATE TABLE Reseña (
    Id_Reseña INT IDENTITY(1,1) PRIMARY KEY,
    Id_Producto INT NOT NULL FOREIGN KEY REFERENCES Producto(Id_Producto) ON DELETE CASCADE,
    Comentario VARCHAR(50) NOT NULL,
    Id_Usuario INT NOT NULL FOREIGN KEY REFERENCES Usuarios(Id_Usuario)
);

CREATE TABLE Carrito (
    Id_Carrito INT IDENTITY(1,1) PRIMARY KEY,
    Id_Usuario INT NOT NULL UNIQUE FOREIGN KEY REFERENCES Usuarios(Id_Usuario),
    Fecha_Creacion DATETIME DEFAULT GETDATE()
);
GO

