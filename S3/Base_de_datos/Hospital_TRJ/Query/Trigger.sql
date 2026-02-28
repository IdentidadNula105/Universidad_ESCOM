--TRIGGERS
CREATE TRIGGER trg_BitacoraCitas
ON Cita
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF UPDATE(id_utc)
    BEGIN
        INSERT INTO BitacoraCita (Detalle_mov, Fecha_mov, IP_origen, Folio_cita, id_usu, id_utc)
        SELECT 'Cambio de Estatus', GETDATE(), 'LOCALHOST', i.Folio_cita,
            (SELECT u.id_usu FROM Paciente p INNER JOIN Usuario u ON p.id_usu = u.id_usu WHERE p.id_pac = i.id_pac),
            i.id_utc 
        FROM inserted i;
    END
END;

CREATE TRIGGER trg_BajaEmpleado
ON Empleado
AFTER UPDATE
AS 
BEGIN
    SET NOCOUNT ON;
    IF UPDATE(Estatus_emp)
    BEGIN
        UPDATE C
        SET C.Disponibilidad_cons = 1
        FROM Consultorio AS C
        INNER JOIN Doctor AS D ON C.id_cons = D.id_cons
        INNER JOIN INSERTED AS I ON D.id_emp = I.id_emp
        WHERE I.Estatus_emp = 0;
    END;
END;


