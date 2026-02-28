--CREATE DATABASE HTRUJILLO

USE HTRUJILLO

--Configuracion
SELECT @@LANGUAGE --Lenguaje de SQL server
SELECT @@SERVERNAME --Nombre del servidor al que estas conectado

--metadatos
SELECT DB_NAME()

--sistema
SELECT CAST(123.56 AS INT)
SELECT CONVERT(INT, 123.56)
SELECT CONVERT(DATE, GETDATE())
SELECT GETDATE()

/*matematicas*/
SELECT ROUND(123.25,0)
SELECT ROUND(123.25, 1)
SELECT RAND()

--cadena
SELECT '*' + LTRIM('            Cadena de texto             
') + '*' --te puede servir si el usuario en un formulario introduce los datos asi
SELECT '*' + RTRIM('            Cadena de texto             
') + '*'
SELECT RIGHT ('LAS PLACAS DEL VEHICULO SON 123WFC', 6) 


CREATE TABLE Usuario(
Boleta INT NOT NULL PRIMARY KEY,
Nombre NVARCHAR(40),
Edad INT, 
Direccion NVARCHAR(40)
)

SELECT * FROM Usuario

INSERT INTO Usuario (Boleta, Nombre, Edad, Direccion) VALUES (2025630206, 'Josue Ramses Diaz Amaro', 19, 'DIR2')

INSERT INTO Usuario (Boleta, Nombre, Edad, Direccion) VALUES (2025630223, 'Armando', 18, 'DIR3')

INSERT INTO Usuario (Boleta, Nombre, Edad, Direccion) VALUES (2025654206, 'Jhon', 20, 'DIR4')

INSERT INTO Usuario VALUES (2025654207, 'Jhon', 20, 'DIR4')

SELECT DATEDIFF(dd, '20060920', GETDATE()) AS 'Dias sin morir'

SELECT DATENAME(dw, '20060920') AS 'Dia de la semana'