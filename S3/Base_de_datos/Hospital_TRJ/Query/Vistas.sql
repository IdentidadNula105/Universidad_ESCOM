CREATE VIEW VistaNombresDoctores
AS
select id_doc, Usuario.id_usu, Primer_nombre, Segundo_nombre, Apellido_paterno, Apellido_materno, id_esp from Usuario INNER JOIN
(select id_doc, id_usu, id_esp, Estatus_emp from Doctor INNER JOIN Empleado ON Doctor.id_emp = Empleado.id_emp)
as a
ON Usuario.id_usu = a.id_usu AND a.Estatus_emp=1

SELECT * FROM VistaNombresDoctores

DROP VIEW VistaNombresDoctores

CREATE VIEW VistaHorarioDoctor as
select Empleado.id_emp, Emp_Hor.id_hor, LOWER(Dia) as Dia, Hora_inicio, Hora_fin, id_doc, Primer_nombre, Segundo_nombre, Apellido_paterno, Apellido_materno from
Emp_Hor INNER JOIN Empleado ON Emp_Hor.id_emp = Empleado.id_emp
INNER JOIN Horario ON Emp_Hor.id_hor = Horario.id_hor
INNER JOIN Usuario ON Empleado.id_usu = Usuario.id_usu
INNER JOIN TipoUsuario ON Usuario.id_tpu = TipoUsuario.id_tpu
INNER JOIN Doctor ON Empleado.id_emp = Doctor.id_emp
where TipoUsuario.id_tpu = '2'

CREATE VIEW VistaDetalleVentas AS
SELECT 
    TC.id_tkc AS Folio_Ticket,
    TC.Fecha_tkc AS Fecha_Venta,
    TC.Metodo_pago,
    CASE 
        WHEN TD.id_med IS NOT NULL THEN M.Nombre_comercial
        ELSE S.Nombre_ser
    END AS Concepto_Vendido,
    (TD.Cantidad_med + TD.Cantidad_ser) AS Cantidad,
    
    TD.Submonto AS Importe_Linea,
    TC.Monto_total AS Total_Ticket_Global

FROM TicketCompra TC
INNER JOIN Tk_Com_Desc TCD ON TC.id_tkc = TCD.id_tkc
INNER JOIN TicketDescripcion TD ON TCD.id_tkd = TD.id_tkd
LEFT JOIN Medicamento M ON TD.id_med = M.id_med
LEFT JOIN Servicio S ON TD.id_ser = S.id_ser;


CREATE VIEW VistaRecetasPaciente AS
SELECT 
    R.Folio_receta,
    R.Fecha_redaccion,
    R.Diagnostico,
    (U_Doc.Primer_nombre + ' ' + ISNULL(U_Doc.Segundo_nombre,'') + ' ' + U_Doc.Apellido_paterno + ' ' + ISNULL(U_Doc.Apellido_materno,'')) AS Doctor_Emisor,
    C.id_pac,
    T.Medicamento,
    T.Frecuencia,
    T.Indicacion,
    T.Via_administracion
FROM Receta R
INNER JOIN Tratamiento T ON R.Folio_receta = T.Folio_receta 
INNER JOIN Cita C ON R.Folio_cita = C.Folio_cita
INNER JOIN Doctor D ON C.id_doc = D.id_doc
INNER JOIN Empleado Emp ON D.id_emp = Emp.id_emp
INNER JOIN Usuario U_Doc ON Emp.id_usu = U_Doc.id_usu;

ALTER VIEW VistaInfoCita AS
SELECT 
    C.Folio_cita,
    ES.id_utc,
    (U.Primer_nombre + ' ' + ISNULL(U.Segundo_nombre, '') + ' ' + U.Apellido_paterno + ' ' + ISNULL(U.Apellido_materno, '')) AS Doctor,
    E.Nombre_esp AS Especialidad,
    --CITA
    CAST(C.Fecha_cita AS DATE) AS Fecha_Cita,
    CAST(C.Fecha_cita AS TIME(0)) AS Hora_Cita, 
    
    Cons.No_consultorio AS Consultorio,
    C.Motivo,
    --RESERVACIÓN
    CAST(C.Fecha_reg AS DATE) AS Fecha_Reservacion,
    CAST(C.Fecha_reg AS TIME(0)) AS Hora_Reservacion,
    C.id_pac

FROM Cita C
INNER JOIN Doctor D ON C.id_doc = D.id_doc
INNER JOIN Empleado Emp ON D.id_emp = Emp.id_emp
INNER JOIN Usuario U ON Emp.id_usu = U.id_usu
INNER JOIN Especialidad E ON D.id_esp = E.id_esp
INNER JOIN Consultorio Cons ON D.id_cons = Cons.id_cons
INNER JOIN EstatusCita as ES on ES.id_utc = C.id_utc

CREATE VIEW VistaDetalleVentas AS
SELECT 
    TC.id_tkc AS Folio_Ticket,
    TC.Fecha_tkc AS Fecha_Venta,
    TC.Metodo_pago,
    CASE 
        WHEN TD.id_med IS NOT NULL THEN M.Nombre_comercial
        ELSE S.Nombre_ser
    END AS Concepto_Vendido,
    (TD.Cantidad_med + TD.Cantidad_ser) AS Cantidad,
    
    TD.Submonto AS Importe_Linea,
    TC.Monto_total AS Total_Ticket_Global

FROM TicketCompra TC
INNER JOIN Tk_Com_Desc TCD ON TC.id_tkc = TCD.id_tkc
INNER JOIN TicketDescripcion TD ON TCD.id_tkd = TD.id_tkd
LEFT JOIN Medicamento M ON TD.id_med = M.id_med
LEFT JOIN Servicio S ON TD.id_ser = S.id_ser;

ALTER VIEW VistaInfoPagar AS
SELECT C.Folio_cita, E.Costo_esp, E.Costo_esp * 0.16 AS IVA, E.Costo_esp * 1.16 AS Total, ES.id_utc, U.Primer_nombre + ' ' + ISNULL(U.Segundo_nombre, '') + ' ' + U.Apellido_paterno + ' ' + ISNULL(U.Apellido_materno, '') AS Doctor, 
                  E.Nombre_esp AS Especialidad, CAST(C.Fecha_cita AS DATE) AS Fecha_Cita, CAST(C.Fecha_cita AS TIME(0)) AS Hora_Cita, Cons.No_consultorio AS Consultorio, C.Motivo, CAST(C.Fecha_reg AS DATE) AS Fecha_Reservacion, 
                  CAST(C.Fecha_reg AS TIME(0)) AS Hora_Reservacion, C.id_pac
FROM     dbo.Cita AS C INNER JOIN
                  dbo.Doctor AS D ON C.id_doc = D.id_doc INNER JOIN
                  dbo.Empleado AS Emp ON D.id_emp = Emp.id_emp INNER JOIN
                  dbo.Usuario AS U ON Emp.id_usu = U.id_usu INNER JOIN
                  dbo.Especialidad AS E ON D.id_esp = E.id_esp INNER JOIN
                  dbo.Consultorio AS Cons ON D.id_cons = Cons.id_cons INNER JOIN
                  dbo.EstatusCita AS ES ON C.id_utc = ES.id_utc