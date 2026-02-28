USE AEROLINEAS
SELECT * FROM Aerolinea
SELECT * FROM Avion
SELECT * FROM Cliente
SELECT * FROM Direccion
SELECT * FROM Empleado
select * from TipoAvion
SELECT * FROM TipoCliente
SELECT * FROM TipoEmpleado
SELECT *FROM Persona
SELECT * FROM Vuelo
SELECT * FROM Venta
SELECT * FROM Vendedor

--1. Seleccionar la matrícula de todos los tipos de aviones con más de 200 asientos
SELECT matricula as Matricula FROM avion as AV INNER JOIN TipoAvion as TA on AV.idTipoAvion=TA.idTipoAvion where TA.numAsientos>200

--2. Seleccionar la matrícula de todos los tipos de aviones con más de 200 asientos, con la siguiente leyenda en un solo campo: "El avión" <tipo avión> "tiene una capacidad de " <num asientos> "asientos"
SELECT 'El avión ' + TA.tipoAvion + ' tiene capacidad de ' + CONVERT(VARCHAR(3), TA.numAsientos) +' asientos' FROM Avion as AV INNER JOIN TipoAvion as TA on AV.idTipoAvion = TA.idTipoAvion where TA.numAsientos > 200

--3. Seleccionar el nombre, apellido paterno y apellido materno de todos los empleados de las aerolíneas
SELECT PE.nombre, PE.paterno, PE.materno FROM Empleado as EM INNER JOIN Persona as PE on EM.idPersona=PE.IdPersona

--4. Seleccionar el nombre, apellido paterno y apellido materno de todos los pilotos que ganan más de $40,000
SELECT PE.nombre, PE.paterno, PE.materno FROM Empleado as EM INNER JOIN Persona as PE on EM.idPersona=PE.IdPersona INNER JOIN TipoEmpleado as TE on EM.idTipoEmpleado=TE.idTipoEmpleado where TE.tipoEmpleado='Piloto' and EM.sueldo>40000

--5. Seleccionar el nombre, apellido paterno y apellido materno de todos los empleados de las aerolíneas con la siguiente leyenda en un solo campo: "bienvenido, " <nombre completo de la persona> ", hoy es " <fecha actual>
SELECT 'Bienvenido, ' + PE.nombre + ' ' + PE.paterno + ' ' + ISNULL(PE.materno, '') + ', hoy es ' + CONVERT(VARCHAR(11), GETDATE(), 106) as 'Bienvenida a empleado(a)'FROM Empleado as EM INNER JOIN Persona as PE on EM.idPersona=PE.IdPersona

--6. Seleccionar el nombre completo de todas las personas en la base de datos que cumplan años de Marzo a octubre de 1980 y mostrarlo como "Felices " <edad> " años " <nombre completo> "!!!"
SELECT 'Felices ' + CONVERT(VARCHAR(20), DATEDIFF(yy, PE.nacimiento, GETDATE())) + ' años ' + PE.nombre + ' ' + PE.paterno + ' ' + ISNULL(PE.materno, '') + ' !!!' FROM Persona as PE where PE.nacimiento between '19800301' and '19801031'

--7. Mostrar la antigüedad en años de todos los aviones almacenados en la base de datos
SELECT DATEDIFF(yy, AV.fechaFabricacion, GETDATE()) as 'Años de antiguedad' FROM Avion as AV

--8. Mostrar la fecha exacta del siguiente mantenimiento de los aviones tomando como referencia la fecha del último, ordenándolos por el que esté más próximo a vencer
SELECT DATEADD(mm, AV.mesesMantenimiento, AV.UltimoMantenimiento) as 'Proximo mantenimiento' FROM Avion as AV order by AV.UltimoMantenimiento DESC

--9. Mostrar el tiempo en días que falta para el mantenimiento de los aviones tomando como referencia la fecha del último (sumar 10 años), ordenándolos por el que esté más próximo a vencer
SELECT DATEDIFF(dd, GETDATE(),DATEADD(yy, 10, AV.UltimoMantenimiento)) as 'Dias para el proximo mantenimiento' FROM Avion as AV order by 'Dias para el proximo mantenimiento'

--10. Mostrar el tiempo en días por el que se atrasó o adelantó el último mantenimiento de los aviones tomando como referencia la fecha de fabricación.
SELECT DATEDIFF(dd, DATEADD(mm, (CONVERT(INTEGER, DATEDIFF(mm, AV.fechaFabricacion, AV.UltimoMantenimiento))/AV.mesesMantenimiento)*AV.mesesMantenimiento, AV.fechaFabricacion), AV.UltimoMantenimiento) as 'Tiempo en dias que se atraso o adelanto el ultimo mantenimiento' FROM Avion as AV

--11. Mostrar todos los vuelos y ordenarlos por los que tengan estén más próximos y tengan más lugares vacíos
SELECT VU.idVuelo, VU.matriculaAvion, VU.fechaVuelo, VU.precioPorAsiento, TA.numAsientos - SUM(ISNULL(VE.numAsientos, 0)) as 'Disponible' FROM Vuelo as VU LEFT JOIN Venta as VE on VE.idVuelo =VU.idVuelo INNER JOIN Avion as AV on VU.matriculaAvion=AV.matricula INNER JOIN TipoAvion as TA on TA.idTipoAvion=AV.idTipoAvion GROUP BY VU.idVuelo, vu.matriculaAvion, vu.fechaVuelo, VU.precioPorAsiento, TA.numAsientos ORDER BY VU.fechaVuelo DESC, 'Disponible' DESC

--12. Mostrar los vuelos que tengan un precio por asiento mayor a 1000 pesos, ordenarlos de manera ascendente
SELECT * FROM Vuelo as VU where VU.precioPorAsiento > 1000 ORDER BY VU.precioPorAsiento

--13. Mostrar todos los empleados que no tengan jefe
SELECT * FROM Empleado as EM where EM.idJefe IS NULL

--14. Mostrar el día de la semana en que le toca mantenimiento a cada uno de los aviones
SELECT DATENAME(dw, DATEADD(mm, AV.mesesMantenimiento, AV.UltimoMantenimiento)) as 'Dia de mantenimiento de la semana'FROM Avion as AV

--15. Mostrar las aerolíneas extranjeras, con el texto, la aerolínea <nombre> es extranjera
SELECT 'La aerolinea ' + AR.Nombre + ' es extranjera' FROM Aerolinea as AR where AR.nacional = 0

--16. Selecciona a los clientes que vivan en Av. 20 de noviembre y ordénalos de manera descendente por fecha de nacimiento.
SELECT CL.clienteId, CL.fechaRegistro, CL.idTipoCliente, CL.personaId FROM Cliente as CL INNER JOIN Persona as PE on CL.personaId=PE.IdPersona INNER JOIN Direccion as DI on DI.direccionId=PE.direccionId where DI.calle='Av. 20 de noviembre'

--17. Selecciona al cliente tipo Oro que tenga más antigüedad de registro
SELECT TOP(1) * FROM Cliente as CL INNER JOIN TipoCliente as TC on CL.idTipoCliente=TC.idTipoCliente where TC.tipoCliente='Oro' ORDER BY CL.fechaRegistro

--18. Mostrar todas las ventas por vendedor sin importar la aerolínea y calcular en pesos el porcentaje de comisión, mostrar id_vendedor, monto, ventas, comision_pesos
SELECT VER.vendedorId, SUM(ISNULL(VEN.numAsientos, 0) * ISNULL(VU.precioPorAsiento, 0)) as 'monto', COUNT(VER.vendedorId) as 'ventas', SUM(ISNULL(VEN.numAsientos, 0) * ISNULL(VU.precioPorAsiento, 0) * VER.porcentajeComision / 100) as 'comision_pesos' FROM Vendedor as VER LEFT JOIN Venta as VEN on VER.vendedorId=VEN.idVendedor INNER JOIN Vuelo as VU on VU.idVuelo=VEN.idVuelo GROUP BY VER.vendedorId

--19. Selecciona todos los domicilios cuyo número de casa no sea numérico
SELECT * FROM Direccion as DI where DI.numero like '[^1-9]%[^1-9]%[^1-9]'

--20. Selecciona el sueldo diario de los empleados considerando que todos los meses son de 30 días, agregar el alias "sueldo diario" y ordenarlo de manera descendente
SELECT EM.sueldo/30 as 'sueldo diario' FROM Empleado as EM ORDER BY 'sueldo diario' DESC

--21. Realiza una consulta a los tipos de clientes que muestre el siguiente texto "al ser cliente " <tipo cliente> " tienes un descuento de " <porcentaje descuento>"
SELECT 'al ser cliente ' + TC.tipoCliente + ' tienes un descuento de ' + CONVERT(VARCHAR(3), TC.descuento) + '%' as 'Descuento por tipo de cliente'FROM TipoCliente as TC

--22. Selecciona los vuelos del mes de diciembre de 2014 que cuesten menos de 4000 pesos y ordénalos de forma ascendente en costo
SELECT * FROM Vuelo as VU where VU.precioPorAsiento > 4000 and YEAR(VU.fechaVuelo) = 2014 and MONTH(VU.fechaVuelo) = 12 ORDER BY VU.precioPorAsiento

--23. Selecciona los clientes tipo oro que tengan menos de 5 años de antigüedad
SELECT * FROM Cliente as CL INNER JOIN TipoCliente as TC on CL.idTipoCliente=TC.idTipoCliente where TC.tipoCliente='Oro' and DATEDIFF(yy, CL.fechaRegistro, GETDATE())<=5 ORDER BY CL.fechaRegistro

--24. Muestra una lista de todos los tipos de aviones ordenándolos de manera ascendente por el nombre del fabricante y descendente por la cantidad de asientos
SELECT * FROM TipoAvion as TA ORDER BY TA.fabricante ASC, TA.numAsientos DESC
--NOTA: En este caso, ORDER BY al tener dos campos como paametros, lo que hace es ordenar por el primero y si hay resultados iguales, toma como parametro el segundo para ordenar las coincidencias

--25. Selecciona los tipos de empleado de vuelo con la siguiente leyenda "el tipo de empleado " + <nombre del tipo> + " requiere estar en vuelo"
SELECT 'El tipo de empleado ' + TE.tipoEmpleado + ' requiere estar en vuelo' as 'EMpleados de vuelo' FROM TipoEmpleado as TE where TE.esDeVuelo=1

--26. Selecciona los vuelos que se realizaron esta última semana
SELECT * FROM Vuelo as VU where DATEPART(wk, VU.fechaVuelo) = DATEPART(wk, GETDATE())

--27. Selecciona los vuelos que se compraron durante el último mes
SELECT * FROM Vuelo as VU where DATEPART(mm, VU.fechaVuelo) = DATEPART(mm, GETDATE())

--28. Selecciona a las personas cuya longitud del telefono no sea exactamente igual a 8
SELECT PE.telefono FROM Persona as PE where PE.telefono not like '[1-9][1-9][1-9][1-9][1-9][1-9][1-9][1-9]'

--29. Seleccionar el nombre de todos los clientes Plata, que su fecha de registro sea del 2010 en adelante.
SELECT PE.nombre FROM Persona as PE INNER JOIN Cliente as CL on PE.IdPersona=cl.personaId INNER JOIN TipoCliente as TC on CL.idTipoCliente=TC.idTipoCliente where TC.tipoCliente='Plata' and CL.fechaRegistro BETWEEN CONVERT(DATE, '20100101') AND CONVERT(DATE, GETDATE())

--30. Selecciona el día de la semana en que saldrán todos los vuelos.
SELECT DATENAME(dw, VU.fechaVuelo) as 'Dia de salida del vuelo' FROM Vuelo as VU 

--31. Calcular el sueldo promedio de los empleados por Aerolinea y mostrar la Aerolinea que más gana
SELECT TOP(1) AE.Nombre as 'Aerolinea con mayor sueldo en promedio de empleados' FROM Empleado as EM INNER JOIN Aerolinea as AE on EM.AerolineaId=AE.AerolineaId GROUP BY AE.Nombre ORDER BY AVG(EM.sueldo) DESC