--1
CREATE PROCEDURE GenerarCita @Fechacita DATETIME, @Motivo VARCHAR(30), @Idpac INT, @Iddoc INT
AS BEGIN SET NOCOUNT ON
DECLARE @id_cita INT,@Fechareg DATETIME, @Costocita INT
BEGIN TRY

BEGIN TRANSACTION
INSERT INTO Cita (Fecha_reg, Fecha_cita, Motivo, id_pac, id_doc) values (GETDATE(), @Fechacita, @Motivo, @Idpac, @Iddoc)
SELECT @id_cita = SCOPE_IDENTITY()
SELECT @Costocita = E.Costo_esp FROM Cita as C INNER JOIN Doctor as D on C.id_doc = D.id_doc INNER JOIN Especialidad as E on E.id_esp = D.id_esp where C.Folio_cita = @id_cita
INSERT INTO Pago(Linea_pago, Estatus_pago, Monto_pago, Fecha_pago, Folio_cita) VALUES(CONVERT(VARCHAR, @Idpac)+CONVERT(VARCHAR, @Iddoc)+CONVERT(VARCHAR, @Fechacita, 112)+CONVERT(VARCHAR, @Costocita), 0, @Costocita, DATEADD(hh, 8, @Fechareg), @id_cita)
COMMIT TRANSACTION

END TRY
BEGIN CATCH
ROLLBACK TRANSACTION
END CATCH

END
GRANT EXECUTE ON GenerarCita TO SQLTRUJILLO
DROP PROCEDURE GenerarCita

GRANT EXECUTE ON GenerarCita TO SQLTRUJILLO
DROP PROCEDURE GenerarCita


--2
CREATE PROCEDURE RegistrarEmpleado
@email varchar(100),
@contra varchar(8),
@tpu int,
@n1 VARCHAR(60),
@n2 VARCHAR(60),
@ap1 varchar(60),
@ap2 varchar(60),
@curp varchar(18),
@etc int,
@fchnaci date,
@tele varchar(12),
@sex int,
@pais varchar(30),
@est varchar(30),
@mun varchar(30),
@col varchar(30),
@cp varchar(30),
@call varchar(30),
@ne varchar(30),
@ni varchar(30),
@rfc varchar(13),
@fchcont date,
@nss varchar(11),
@turno int,
@empl int,
@contrato int
AS BEGIN SET NOCOUNT ON
DECLARE @id_dom int, @id_usu int, @id_emp int
BEGIN TRY
BEGIN TRANSACTION

INSERT INTO Domicilio(Pais, Estado, Municipio, Colonia, CP, Calle, No_int, No_ext) 
VALUES (@pais, @est, @mun, @col, @cp, @call, @ni, @ne)

SELECT @id_dom = SCOPE_IDENTITY()

INSERT INTO Usuario(Email, Password, CURP, Fecha_nacimiento, Sexo, Telefono, Primer_nombre, Segundo_nombre, Apellido_paterno, Apellido_materno, id_etc, id_dom, id_tpu) 
VALUES (@email, @contra, @curp, @fchnaci, @sex, @tele, @n1, @n2, @ap1, @ap2, @etc, @id_dom, @tpu)

SELECT @id_usu = SCOPE_IDENTITY()

INSERT INTO Empleado(Estatus_emp, Fecha_contratacion, Turno, NSS, RFC, id_usu, id_tpc, id_pue)
VALUES (1, @fchcont, @turno, @nss, @rfc, @id_usu, @contrato, @empl)

SELECT @id_emp = SCOPE_IDENTITY()

SELECT @id_emp as idemp

COMMIT TRANSACTION
END TRY
BEGIN CATCH
ROLLBACK TRANSACTION
END CATCH
END

GRANT EXECUTE ON RegistrarEmpleado TO SQLTRUJILLO
DROP PROCEDURE RegistrarEmpleado


--3
CREATE PROCEDURE RegistrarHorario
@idemp int,
@idhor int
AS BEGIN SET NOCOUNT ON
BEGIN TRY
BEGIN TRANSACTION

INSERT INTO Emp_Hor(id_emp, id_hor) 
VALUES (@idemp, @idhor)

COMMIT TRANSACTION
END TRY
BEGIN CATCH
ROLLBACK TRANSACTION
END CATCH
END

GRANT EXECUTE ON RegistrarHorario TO SQLTRUJILLO
DROP PROCEDURE RegistrarHorario

--4
CREATE PROCEDURE RegistrarDoctor
@idemp int,
@ced varchar(8),
@inst varchar(60),
@esp int,
@cons int
AS BEGIN SET NOCOUNT ON
DECLARE @id_doc INT
BEGIN TRY
BEGIN TRANSACTION

INSERT INTO Doctor(Cedula, Institucion, id_cons, id_esp, id_emp) 
VALUES (@ced, @inst, @cons, @esp, @idemp)

SELECT @id_doc = SCOPE_IDENTITY()

UPDATE CONSULTORIO SET Disponibilidad_cons=0 where id_cons=@cons
COMMIT TRANSACTION

SELECT @id_doc as iddoc

END TRY
BEGIN CATCH
ROLLBACK TRANSACTION
END CATCH
END

GRANT EXECUTE ON RegistrarDoctor TO SQLTRUJILLO
DROP PROCEDURE RegistrarDoctor


--5
CREATE PROCEDURE RegistrarRecepcionista
@idemp int
AS BEGIN SET NOCOUNT ON
DECLARE @no_rece int, @id_rec int
BEGIN TRY
BEGIN TRANSACTION

SELECT  TOP(1) @no_rece= No_recepcion FROM Recepcionista ORDER BY No_recepcion DESC
INSERT INTO Recepcionista(No_recepcion, id_emp) 
VALUES (@no_rece+1, @idemp)

SELECT @id_rec = SCOPE_IDENTITY()

SELECT @id_rec as idrec

COMMIT TRANSACTION
END TRY
BEGIN CATCH
ROLLBACK TRANSACTION
END CATCH
END

GRANT EXECUTE ON RegistrarRecepcionista TO SQLTRUJILLO
DROP PROCEDURE RegistrarRecepcionista

--6
CREATE PROCEDURE sp_GenerarRecetaEncabezado
    @diagnostico VARCHAR(1500),
    @folio_cita INT,
    @id_receta_generada INT OUTPUT
AS
BEGIN
    BEGIN TRANSACTION;
    BEGIN TRY
        INSERT INTO Receta (Fecha_redaccion, Diagnostico, Folio_cita)
        VALUES (GETDATE(), @diagnostico, @folio_cita);
        SET @id_receta_generada = SCOPE_IDENTITY();

        UPDATE Cita 
        SET id_utc = 5 --Atendida
        WHERE Folio_cita = @folio_cita;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        DECLARE @ErrorMessage NVARCHAR(4000);
        SET @ErrorMessage = ERROR_MESSAGE();
        RAISERROR(@ErrorMessage, 16, 1);
    END CATCH
END
GRANT EXECUTE ON sp_GenerarRecetaEncabezado TO SQLTRUJILLO


--7
CREATE PROCEDURE sp_InsertarDetalleTratamiento
    @medicamento VARCHAR(60),
    @frecuencia VARCHAR(30),
    @indicacion VARCHAR(300),
    @via_admin VARCHAR(20),
    @folio_receta INT
AS
BEGIN
    INSERT INTO Tratamiento (Medicamento, Frecuencia, Indicacion, Via_administracion, Folio_receta)
    VALUES (@medicamento, @frecuencia, @indicacion, @via_admin, @folio_receta);
END
GRANT EXECUTE ON sp_InsertarDetalleTratamiento TO SQLTRUJILLO