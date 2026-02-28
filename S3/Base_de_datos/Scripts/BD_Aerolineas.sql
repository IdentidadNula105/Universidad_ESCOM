--Actividad 8
-- Código para crear la BDAEROLINEAS
CREATE DATABASE AEROLINEAS

USE AEROLINEAS

CREATE TABLE Direccion (
	direccionId INT NOT NULL PRIMARY KEY,
	calle VARCHAR(50) NOT NULL,
	numero VARCHAR(10) NOT NULL, 
	colonia VARCHAR(50) NOT NULL,
	codigoPostal VARCHAR(5) NOT NULL
)

CREATE TABLE TipoEmpleado(
	idTipoEmpleado INT NOT NULL PRIMARY KEY,
	tipoEmpleado VARCHAR(50) NOT NULL, 
	sueldoMaximo MONEY NOT NULL,
	esDeVuelo BIT NOT NULL,
)

CREATE TABLE TipoAvion(
	idTipoAvion INT NOT NULL PRIMARY KEY,
	tipoAvion VARCHAR(50) NOT NULL,
	fabricante VARCHAR(50) NOT NULL,
	numAsientos INT NOT NULL
)

CREATE TABLE TipoCliente(
	idTipoCliente INT NOT NULL PRIMARY KEY,
	tipoCliente VARCHAR(50) NOT NULL,
	descuento INT NOT NULL
)

CREATE TABLE Aerolinea(
	AerolineaId INT NOT NULL PRIMARY KEY,
	nacional BIT NOT NULL,
	Nombre VARCHAR(50) NOT NULL,
	telefono VARCHAR(50) NOT NULL,
	direccionId INT NOT NULL,
	CONSTRAINT FK_direccionId FOREIGN KEY (direccionId)
	REFERENCES Direccion(direccionId) ON UPDATE CASCADE
)

CREATE TABLE Persona(
	IdPersona INT NOT NULL PRIMARY KEY,
	nombre VARCHAR(50) NOT NULL,
	paterno VARCHAR(50) NOT NULL,
	materno VARCHAR(50) NULL,
	telefono VARCHAR(50) NOT NULL,
	nacimiento DATETIME NOT NULL,
	sexo BIT NOT NULL,
	direccionId INT NOT NULL,
	CONSTRAINT FK1_direccionId FOREIGN KEY (direccionId)
	REFERENCES Direccion(direccionId) ON UPDATE CASCADE
)

CREATE TABLE Avion(
	matricula INT NOT NULL PRIMARY KEY,
	fechaFabricacion DATETIME NOT NULL,
	UltimoMantenimiento DATETIME NOT NULL,
	mesesMantenimiento INT NOT NULL,
	aerolineaId INT NOT NULL,
	idTipoAvion INT NOT NULL,
	CONSTRAINT FK_aerolineaId FOREIGN KEY (aerolineaId)
	REFERENCES Aerolinea(AerolineaId) ON UPDATE CASCADE,
	CONSTRAINT FK_idTipoAvion FOREIGN KEY (idTipoAvion)
	REFERENCES TipoAvion(idTipoAvion) ON UPDATE CASCADE
)

CREATE TABLE Empleado(
	idEmpleado INT NOT NULL PRIMARY KEY,
	fechaingreso DATETIME NOT NULL,
	sueldo MONEY NOT NULL,
	idJefe INT NULL,
	AerolineaId INT NULL,
	idTipoEmpleado INT NOT NULL,
	idPersona INT NOT NULL,
	CONSTRAINT FK_idJefe FOREIGN KEY (idJefe) 
	REFERENCES Empleado(idEmpleado) ON UPDATE NO ACTION,
	CONSTRAINT FK1_AerolineaId FOREIGN KEY (AerolineaId)
	REFERENCES Aerolinea (AerolineaId) ON UPDATE CASCADE,
	CONSTRAINT FK_idTipoEmpleado FOREIGN KEY (idTipoEmpleado)
	REFERENCES TipoEmpleado(idTipoEmpleado) ON UPDATE CASCADE,
	CONSTRAINT FK_idPersona FOREIGN KEY (idPersona)
	REFERENCES Persona(IdPersona) ON UPDATE NO ACTION ON DELETE NO ACTION
)

CREATE TABLE Vuelo(
	idVuelo INT NOT NULL PRIMARY KEY,
	matriculaAvion INT NOT NULL,
	precioPorAsiento MONEY NOT NULL,
	fechaVuelo DATETIME NOT NULL,
	CONSTRAINT FK_matriculaAvion FOREIGN KEY (matriculaAvion)
	REFERENCES Avion(matricula) ON UPDATE CASCADE
)

CREATE TABLE VueloEmpleado(
	idVuelo_Empleado INT NOT NULL PRIMARY KEY,
	idVuelo INT NOT NULL,
	idEmpleado INT NOT NULL,
	CONSTRAINT FK_idVuelo FOREIGN KEY (idVuelo)
	REFERENCES Vuelo(idVuelo) ON UPDATE CASCADE,
	CONSTRAINT FK_idEmpleado FOREIGN KEY (idEmpleado)
	REFERENCES Empleado(idEmpleado) ON UPDATE NO ACTION
)

CREATE TABLE Vendedor(
	vendedorId INT NOT NULL PRIMARY KEY,
	personaId INT NOT NULL,
	fechaIngreso DATETIME NOT NULL,
	porcentajeComision INT NOT NULL,
	CONSTRAINT FK_personaId FOREIGN KEY (personaId)
	REFERENCES Persona(IdPersona) ON UPDATE CASCADE ON DELETE CASCADE
)

CREATE TABLE Cliente(
	clienteId INT NOT NULL PRIMARY KEY,
	fechaRegistro DATETIME NOT NULL,
	personaId INT NOT NULL,
	idTipoCliente INT NOT NULL,
	CONSTRAINT FK1_idTipoCliente FOREIGN KEY (idTipoCliente)
	REFERENCES TipoCliente(idTipoCliente) ON UPDATE CASCADE,
	CONSTRAINT FK1_personaId FOREIGN KEY (personaId)
	REFERENCES Persona(IdPersona) ON UPDATE CASCADE ON DELETE CASCADE
)

CREATE TABLE Venta(
	idVenta INT NOT NULL PRIMARY KEY,
	fechaCompra DATETIME NOT NULL,
	numAsientos INT NOT NULL,
	idCliente INT NOT NULL,
	idVuelo INT NOT NULL,
	idVendedor INT NOT NULL,
	CONSTRAINT FK_idCliente FOREIGN KEY (idCliente)
	REFERENCES Cliente(clienteId) ON UPDATE CASCADE,
	CONSTRAINT FK1_idVuelo FOREIGN KEY (idVuelo)
	REFERENCES Vuelo(idVuelo) ON UPDATE NO ACTION,
	CONSTRAINT FK_idVendedor FOREIGN KEY (idVendedor)
	REFERENCES Vendedor(vendedorId) ON UPDATE NO ACTION
)