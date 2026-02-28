/*
CREATE DATABASE HospitalTrujillo

DROP HospitalTrujillo

SELECT * FROM SYS.OBJECTS where type='U'

USE MASTER

USE HospitalTrujillo

*/

CREATE TABLE TipoUsuario(
	id_tpu INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Tipo_usuario VARCHAR(60) NOT NULL
)

CREATE TABLE Domicilio(
	id_dom INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Pais VARCHAR(30) NOT NULL,
	Estado VARCHAR(30) NOT NULL,
	Municipio VARCHAR(30) NOT NULL,
	Colonia VARCHAR(30) NOT NULL,
	CP NVARCHAR(30) NOT NULL,
	Calle VARCHAR(60) NOT NULL,
	No_int VARCHAR(4) NOT NULL,
	No_ext VARCHAR(4) NOT NULL
)

CREATE TABLE Usuario(
	id_usu INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Email VARCHAR(100) NOT NULL,
	CURP VARCHAR(18) NULL,
	Password VARCHAR(8) NOT NULL,
	Estado_civil VARCHAR(20) NULL,
	Fecha_nacimiento DATE NOT NULL,
	Sexo BIT NOT NULL,
	Primer_nombre VARCHAR(60) NOT NULL,
	Segundo_nombre VARCHAR(60) NOT NULL,
	Apellido_paterno VARCHAR(60) NOT NULL,
	Apellido_materno VARCHAR(60) NOT NULL,
	id_dom INT NOT NULL,
	id_tpu INT NOT NULL,
	CONSTRAINT FK_IDDOM FOREIGN KEY(id_dom)
	REFERENCES Domicilio(id_dom) on update cascade ,
	CONSTRAINT FK_IDTPU FOREIGN KEY(id_tpu)
	REFERENCES TipoUsuario(id_tpu) on update cascade
)

CREATE TABLE Telefono(
	id_tel INT NOT NULL PRIMARY KEY IDENTITY(0, 1),
	Num_telefono VARCHAR(20) NOT NULL,
	id_usu INT NOT NULL,
	CONSTRAINT FK1_IDUSU FOREIGN KEY(id_usu)
	REFERENCES Usuario(id_usu) on update cascade on delete cascade
)

CREATE TABLE Alergia(
	id_ale INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Nombre_ale VARCHAR(60) NOT NULL,
)

CREATE TABLE Paciente(
	id_pac INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Peso DECIMAL(3,3) NOT NULL,
	Tipo_sangre VARCHAR(3) NOT NULL,
	Estatura DECIMAL(3,2) NOT NULL,
	id_usu INT NOT NULL,
	CONSTRAINT FK2_IDUSU FOREIGN KEY(id_usu)
	REFERENCES Usuario(id_usu) on update cascade on delete cascade
)

CREATE TABLE Ale_Pac(
	id_alepac INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	id_pac INT NOT NULL,
	id_ale INT NOT NULL,
	CONSTRAINT FK1_IDPAC FOREIGN KEY(id_pac)
	REFERENCES Paciente(id_pac) on update cascade on delete cascade,
	CONSTRAINT FK_IDALE FOREIGN KEY(id_ale)
	REFERENCES Alergia(id_ale) on update cascade
)

CREATE TABLE HistorialMedico(
	id_htm INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Fecha_reg DATE NOT NULL,
	id_pac INT NOT NULL,
	CONSTRAINT FK2_IDPAC FOREIGN KEY(id_pac)
	REFERENCES Paciente(id_pac) on update cascade on delete cascade
)

CREATE TABLE Padecimiento(
	id_pad INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Nombre_pad VARCHAR(60) NOT NULL,
)

CREATE TABLE Vacuna(
	id_vac INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Nombre_vac VARCHAR(60) NOT NULL,
)

Create table Pad_Htm(
	id_padhtm INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	id_pad INT NOT NULL,
	id_htm INT NOT NULL,
	CONSTRAINT FK1_IDHTM FOREIGN KEY(id_htm)
	REFERENCES HistorialMedico(id_htm) on update cascade on delete cascade,
	CONSTRAINT FK_IDPAD FOREIGN KEY(id_pad)
	REFERENCES Padecimiento(id_pad) on update cascade on delete cascade
)

Create table Vac_Htm(
	id_vachtm INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	id_vac INT NOT NULL,
	id_htm INT NOT NULL,
	CONSTRAINT FK2_IDHTM FOREIGN KEY(id_htm)
	REFERENCES HistorialMedico(id_htm) on update cascade on delete cascade,
	CONSTRAINT FK_IDVAC FOREIGN KEY(id_vac)
	REFERENCES Vacuna(id_vac) on update cascade
)

CREATE TABLE TipoContrato(
	id_tpc INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Tipo_contrato VARCHAR (40) NOT NULL,
)

CREATE TABLE Puesto(
	id_pue INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Nombrepue VARCHAR(40) NOT NULL
)

CREATE TABLE Empleado(
	id_emp INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Estatus_emp BIT NOT NULL,
	Fecha_contratacion DATE NOT NULL,
	Turno BIT NOT NULL,
	NSS INT NOT NULL,
	RFC VARCHAR(13) NOT NULL,
	id_usu INT NOT NULL,
	id_tpc INT NOT NULL,
	id_pue INT NOT NULL,
	CONSTRAINT FK3_IDUSU FOREIGN KEY(id_usu)
	REFERENCES Usuario(id_usu) on update cascade on delete cascade,
	CONSTRAINT FK_IDTPC FOREIGN KEY(id_tpc)
	REFERENCES TipoContrato(id_tpc) on update cascade,
	CONSTRAINT FK_IDPUE FOREIGN KEY(id_pue)
	REFERENCES Puesto(id_pue)on update cascade
)

CREATE TABLE Horario(
	id_hor INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Dia VARCHAR(10) NOT NULL,
	Hora_inicio TIME NOT NULL,
	Hora_fin TIME NOT NULL
)

CREATE TABLE Emp_Hor(
	id_emphor INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	id_emp INT NOT NULL,
	id_hor INT NOT NULL,
	CONSTRAINT FK1_IDEMP FOREIGN KEY(id_emp)
	REFERENCES Empleado(id_emp) on update cascade on delete cascade,
	CONSTRAINT FK_IDHOR FOREIGN KEY(id_hor)
	REFERENCES Horario(id_hor) on update cascade

)

CREATE TABLE Recepcionista(
	id_rec INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	No_recepcion TINYINT NOT NULL,
	id_emp INT NOT NULL,
	CONSTRAINT FK2_IDEMP FOREIGN KEY(id_emp)
	REFERENCES Empleado(id_emp) on update cascade on delete cascade
)

CREATE TABLE Especialidad(
	id_esp INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Nombre_esp VARCHAR(60) NOT NULL,
	Descripcion_esp VARCHAR(300) NULL,
	Costo_esp MONEY NOT NULL
)

CREATE TABLE Consultorio(
	id_cons INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	No_piso TINYINT NOT NULL,
	No_consultorio TINYINT NOT NULL,
	No_edificio TINYINT NOT NULL,
	Disponibilidad_cons BIT NOT NULL
)

CREATE TABLE Doctor(
	id_doc INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Cedula INT NOT NULL,
	Institucion VARCHAR(60) NOT NULL,
	id_cons INT NOT NULL,
	id_esp INT NOT NULL,
	id_emp INT NOT NULL,
	CONSTRAINT FK_IDCONS FOREIGN KEY(id_cons)
	REFERENCES Consultorio(id_cons) on update cascade,
	CONSTRAINT FK_IDESP FOREIGN KEY(id_esp)
	REFERENCES Especialidad(id_esp) on update cascade,
	CONSTRAINT FK3_IDEMP FOREIGN KEY(id_emp)
	REFERENCES Empleado(id_emp) on update cascade on delete cascade
)--NOTA:AL DOCTOR SE LE ASIGNARA UN CONSULTORIO QUE ESTE DISPONIBLE

CREATE TABLE Cita(
	Folio_cita VARCHAR(300) NOT NULL PRIMARY KEY,
	Fecha_reg DATE NOT NULL,
	Estatus_cita VARCHAR(30) NOT NULL,
	Fecha_cita DATE NOT NULL,
	Motivo VARCHAR(150) NULL,
	id_pac INT NOT NULL,
	id_doc INT NOT NULL,
	CONSTRAINT FK3_IDPAC FOREIGN KEY(id_pac)
	REFERENCES Paciente(id_pac) on update cascade on delete cascade,
	CONSTRAINT FK2_IDDOC FOREIGN KEY(id_doc)
	REFERENCES Doctor(id_doc)on update cascade
)

CREATE TABLE Pago(
	id_pag INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Fecha_reg DATE NOT NULL,
	Lineapago VARCHAR(30) NOT NULL,
	Estatus_pago VARCHAR(30) NOT NULL,
	Monto_pago MONEY NOT NULL,
	Folio_cita VARCHAR(300) NOT NULL,
	CONSTRAINT FK1_IDCITA FOREIGN KEY(Folio_cita)
	REFERENCES Cita(Folio_cita) on update cascade on delete cascade
)

CREATE TABLE Receta(
	Folio_receta VARCHAR(300) NOT NULL PRIMARY KEY,
	Fecha_redaccion DATE NOT NULL,
	Diagnostico	VARCHAR(1500) NULL,
	Folio_cita VARCHAR(300) NOT NULL,
	CONSTRAINT FK2_IDCITA FOREIGN KEY(Folio_cita)
	REFERENCES Cita(Folio_cita) on update cascade on delete cascade
)

CREATE TABLE Tratamiento(
	id_tto INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Medicamento VARCHAR(60) NOT NULL,
	Frecuencia VARCHAR(30) NOT NULL,
	Indicacion VARCHAR(300) NULL,
	Via_administracion VARCHAR(20) NOT NULL,
	Folio_receta VARCHAR(300) NOT NULL,
	CONSTRAINT FK_IDREC FOREIGN KEY(Folio_receta)
	REFERENCES Receta(Folio_receta) on update cascade on delete cascade
)

CREATE TABLE Servicio(
	id_ser INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Nombre_ser VARCHAR(60) NOT NULL,
	Descripcion_ser VARCHAR(300) NULL,
	Costo_ser MONEY NOT NULL,
)

CREATE TABLE Enfermero(
	id_enf INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	No_cubiculo TINYINT NOT NULL,
	id_emp INT NOT NULL,
	id_ser INT NOT NULL
	CONSTRAINT FK4_IDEMP FOREIGN KEY(id_emp)
	REFERENCES Empleado(id_emp) on update cascade on delete cascade,
	CONSTRAINT FK1_IDSER FOREIGN KEY(id_ser)
	REFERENCES Servicio(id_ser) on update cascade
)

CREATE TABLE Cajero(
	id_caj INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	No_caja TINYINT NOT NULL,
	id_emp INT NOT NULL,
	CONSTRAINT FK5_IDEMP FOREIGN KEY(id_emp)
	REFERENCES Empleado(id_emp) on update cascade on delete cascade
)

CREATE TABLE Cliente(
	id_cte INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Primer_nombre VARCHAR(60) NOT NULL,
	Segundo_nombre VARCHAR(60) NULL,
	Apellido_paterno VARCHAR(60) NULL,
	Apellido_materno VARCHAR(60) NULL,
)

CREATE TABLE TipoMedicamento(
	id_tpm INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Tipo_med VARCHAR(60) NOT NULL,
	Descripcion VARCHAR(300) NOT NULL
)

CREATE TABLE Medicamento(
	id_med INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Lote INT NOT NULL,
	Nombre_comercial VARCHAR(60),
	Presentacion VARCHAR(30) NOT NULL,
	Laboratorio VARCHAR(60) NOT NULL,
	Fecha_caducidad DATE NOT NULL,
	Costo_med MONEY NOT NULL,
	No_existencia INT NOT NULL,
	Total_contenido TINYINT NOT NULL,
	id_tpm INT NOT NULL,
	CONSTRAINT FK_IDTPM FOREIGN KEY(id_tpm)
	REFERENCES TipoMedicamento(id_tpm) on update cascade
)

CREATE TABLE TicketCompra(
	id_tkc INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Fecha_tkc DATE NOT NULL,
	Monto_total MONEY NOT NULL,
	Pago MONEY NOT NULL,
	Cambio MONEY NOT NULL,
	Metodo_pago VARCHAR(30) NOT NULL,
	id_caj INT NOT NULL,
	id_cte INT NOT NULL,
	CONSTRAINT FK_IDCAJ FOREIGN KEY(id_caj)
	REFERENCES Cajero(id_caj) on update cascade,
	CONSTRAINT FK_IDCTE FOREIGN KEY(id_cte)
	REFERENCES Cliente(id_cte) on update cascade
)

CREATE TABLE TicketDescripcion(
	id_tkd INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	Cantidad_med TINYINT NOT NULL,
	id_med INT NULL,
	Cantidad_ser TINYINT NOT NULL,
	id_ser INT NULL,
	Fecha_tkd DATE NOT NULL,
	Submonto MONEY NOT NULL,
	CONSTRAINT FK_IDMED FOREIGN KEY(id_med)
	REFERENCES Medicamento(id_med) on update cascade,
	CONSTRAINT FK2_IDSER FOREIGN KEY(id_ser)
	REFERENCES Servicio(id_ser) on update cascade
)--REVISAR SU COMPORTAMIENTO

CREATE TABLE Tk_Com_Desc(
	id_tkcd INT NOT NULL PRIMARY KEY IDENTITY(0,1),
	id_tkc INT NOT NULL,
	id_tkd INT NOT NULL,
	CONSTRAINT FK_IDTKC FOREIGN KEY(id_tkc)
	REFERENCES TicketCompra(id_tkc) on update cascade on delete cascade,
	CONSTRAINT FK_IDTKD FOREIGN KEY(id_tkd)
	REFERENCES TicketDescripcion(id_tkd) on update cascade on delete cascade,
)