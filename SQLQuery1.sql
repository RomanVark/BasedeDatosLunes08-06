/* ============================================================
   FUNCIÓN: Crear la base de datos
   CUMPLE: Crea EmpresaSQL si no existe.
============================================================ */
USE MASTER;
GO

IF DB_ID('EmpresaSQL') IS NOT NULL
BEGIN
    ALTER DATABASE EmpresaSQL SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE EmpresaSQL;
END;
GO

CREATE DATABASE EmpresaSQL;
GO

USE EmpresaSQL;
GO

/* ============================================================
   PARTE I - CREACIÓN DE TABLAS
   FUNCIÓN: CREATE TABLE
   CUMPLE: Crea tablas con columnas, PK, UNIQUE, CHECK, DEFAULT y FK.
============================================================ */

CREATE TABLE TDepartamento(
   nDepartamento INT IDENTITY (1, 1) PRIMARY KEY,
   cNombreDepartamento NVARCHAR (80) NOT NULL,
   bActivo BIT NOT NULL DEFAULT 1,
   Created_at DATETIME NOT NULL DEFAULT GETDATE(),
   Updated_at DATETIME NULL,
   Deleted_at DATETIME NULL,
   CONSTRAINT UQ_TDepartamento_Nombre UNIQUE (cNombreDepartamento)
   );
GO

CREATE TABLE TCargo (
  nCargoID INT IDENTITY (1, 1) PRIMARY KEY,
  cNombreCargo NVARCHAR (80) NOT NULL,
  bActivo BIT NOT NULL DEFAULT 1,
  Created_at DATETIME NOT NULL DEFAULT GETDATE(),
  Updated_at DATETIME NULL,
  Deleted_at DATETIME NULL,
  CONSTRAINT UQ_TCargo_Nombre UNIQUE (cNombreCargo)
  );
GO

CREATE TABLE TSucursal (
  nSucursalID INT IDENTITY (1, 1) PRIMARY KEY,
  cNombreSucursal NVARCHAR (100) NOT NULL,
  cDireccion NVARCHAR (200) NULL,
  cTelefono NVARCHAR (25) NOT NULL,
  bActivo BIT NOT NULL DEFAULT 1,
  Created_at DATETIME NOT NULL DEFAULT GETDATE(),
  Updated_at DATETIME NULL,
  Deleted_at DATETIME NULL,
  CONSTRAINT UQ_TSucursal_Nombre UNIQUE (cNombreSucursal)
  );
  GO

CREATE TABLE TEmpleado (
  nEmpleadoID INT IDENTITY (1 ,1) PRIMARY KEY,
  cNIF NVARCHAR (25) NOT NULL UNIQUE,
  cNombre NVARCHAR (100) NOT NULL, 
  cApellido NVARCHAR (100) NOT NULL,
  nDepartamento INT NOT NULL, 
  nCargo INT NOT NULL,
  dFechaContratacion DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
  nSalario DECIMAL (10, 2) NOT NULL,
  cEmail NVARCHAR (25) NOT NULL UNIQUE,
  cTelefono NVARCHAR (25) NOT NULL,
  nEdad INT NOT NULL, 
  cGenero CHAR (1) NULL,
  cFechaNacimiento DATE NOT NULL,
  bActivo BIT NOT NULL,     
  created_at DATETIME NOT NULL DEFAULT GETDATE(),
  Updated_at DATETIME NULL,
  Deleted_at DATETIME NULL,
  CONSTRAINT UQ_TEmpleado_NIF UNIQUE (Cnif),
  CONSTRAINT CK_TEmpleado_Salario CHECK (nSalario > 300),
  CONSTRAINT CK_Templeado_Edad CHECK (nEdad IS NULL OR nEdad BETWEEN 18 AND 65),
  CONSTRAINT CK_Templeado_Genero CHECK (cGenero IS NULL OR cGenero IN ('M', 'F')),
  CONSTRAINT 