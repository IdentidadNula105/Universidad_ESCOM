CREATE FUNCTION ConsUsuBas(@Email VARCHAR(100), @Password VARCHAR(8))
RETURNS @Basic TABLE(
	id_usu INT,
	Email VARCHAR(100),
	Password VARCHAR(8),
	id_tpu INT
)
AS 
BEGIN
INSERT INTO @Basic select US.id_usu, US.Email, US.Password, US.id_tpu from Usuario as US where US.Email=@Email and US.Password=@Password
RETURN
END
--Ejemplo
SELECT * FROM ConsUsuBas('florindamez3@gmail.com','flo67')

CREATE FUNCTION NombreIDusu(@idusu INT)
RETURNS @Nombreusu TABLE(
	Primer_nombre VARCHAR(60) ,
	Segundo_nombre VARCHAR(60),
	Apellido_paterno VARCHAR(60),
	Apellido_materno VARCHAR(60)
)
AS 
BEGIN
INSERT INTO @Nombreusu select US.Primer_nombre, US.Segundo_nombre, US.Apellido_materno, US.Apellido_paterno from Usuario as US where US.id_usu=@idusu
RETURN
END
--EJEMPLO
SELECT * FROM NombreIDusu(214)

CREATE FUNCTION Nombredocesp(@idesp INT)
RETURNS @Nombrede TABLE(
	Primer_nombre VARCHAR(60) ,
	Segundo_nombre VARCHAR(60),
	Apellido_paterno VARCHAR(60),
	Apellido_materno VARCHAR(60),
	id_doc INT
)
AS 
BEGIN
INSERT INTO @Nombrede select VND.Primer_nombre, VND.Segundo_nombre, VND.Apellido_paterno, VND.Apellido_materno, VND.id_doc from VistaNombresDoctores as VND where VND.id_esp=@idesp
RETURN
END
--EJEMPLO
SELECT * FROM Nombredocesp(0)

CREATE FUNCTION Horariodoc(@iddoc INT)
RETURNS @Horariodc TABLE(
	Dia VARCHAR(10),
	Hora_inicio TIME,
	Hora_fin TIME
)
AS 
BEGIN
INSERT INTO @Horariodc select VHD.Dia, VHD.Hora_inicio, VHD.Hora_fin from VistaHorarioDoctor as VHD where VHD.id_doc=@iddoc
RETURN
END
--EJEMPLO
SELECT * FROM Horariodoc(144)