1. --Instrucción para crear una nueva base de datos llamada PRUEBA 
CREATE DATABASE PRUEBA
2. --Instrucción para borrar una base de datos 
DROP DATABASE PRUEBA
3. --Instrucción para posicionarse en una bd especifica 
USE PRUEBA
4. --Instrucción para crear una nueva tabla 
CREATE TABLE nombre_tabla

-- En este ejemplo se crea la primary key desde el inicio y es la manera más recomendable de hacerlo, para evitar inconsistencias futuras.
--Crea la tabla en un schema especifico, por default dbo
CREATE TABLE dbo.Customers (
 CustomerId INT NOT NULL PRIMARY KEY, -- primary key
 Name NVARCHAR(50) NOT NULL,
 Location NVARCHAR(50) NOT NULL,
 Email NVARCHAR(50) NOT NULL
); -- El ; es opcional, si no se coloca de igual forma funciona.

-- Para verificar la creación usar SP_HELP ‘nombre_objeto’
SP_HELP Customers

CREATE TABLE dbo.Customers (
 CustomerId INT NOT NULL,-- se declara el campo normalmente
 Name NVARCHAR(50) NOT NULL,
 Location NVARCHAR(50) NOT NULL,
 Email NVARCHAR(50) NOT NULL,
 CONSTRAINT PK_Customers PRIMARY KEY CLUSTERED (CustomerId)
) -- El ; es opcional, si no se coloca de igual forma funciona.

-- Para verificar la creación usar SP_HELP ‘nombre_objeto’
SP_HELP Customers

5. --Instrucción para agregar llave primaria a una tabla previamente creada 
ALTER TABLE dbo.Customers ADD PRIMARY KEY(CustomerId)

6. --Insertar un registro en una tabla llamada Customers INSERT INTO nombre_tabla (campo1, campo2, campo3) VALUES ('1','hola23','descripcion')
INSERT INTO Customers
 (CustomerId,Name,Location,Email)
VALUES
 (1, 'Orlando', 'Australia', ''),
 (2, 'Keith', 'India', 'keith0@hotmail.com'),
 (3, 'Donna', 'Alemania', 'donna0@outlook.es'),
 (4, 'Janet', 'México', 'janet1@gmail.com')
GO

 --Para confirmar los registros insertados
SELECT * FROM Customers

 --Insertar el siguiente registro, comentar qué sucedió
 INSERT INTO Customers
 (CustomerId,Name,Location,Email)
 VALUES (2, 'Leonardo', 'México', 'escom@ipn.mx')
 
 --Insertar el siguiente registro, por qué este no marca error
 INSERT INTO Customers
 (CustomerId,Name,Location,Email)
 VALUES (5, 'Mariana', 'México', 'escom@ipn.mx')

--Inserta 10 registros más, 2 más de india, 1 de Alemania, 4 de Colombia, 1 España, y 1 de Francia, después listar los registros completos.
INSERT INTO Customers
 (CustomerId,Name,Location,Email)
 VALUES (6, 'Julieta', 'India', 'protocole@gmail.com')
INSERT INTO Customers
 (CustomerId,Name,Location,Email)
 VALUES (7, 'Pedro', 'India', 'PnesEW@ipn.mx')
INSERT INTO Customers
 (CustomerId,Name,Location,Email)
 VALUES (8, 'Victor', 'Alemania', 'trulul34@gmail.com')
INSERT INTO Customers
 (CustomerId,Name,Location,Email)
 VALUES (9, 'Julian', 'Colombia', 'cum34ias@gmail.com')
INSERT INTO Customers
 (CustomerId,Name,Location,Email)
 VALUES (10, 'Isaac', 'Colombia', 'tralalero21@gmail.com')
INSERT INTO Customers
 (CustomerId,Name,Location,Email)
 VALUES (11, 'Armando', 'Colombia', 'TRdina2mita@outlook.es')
INSERT INTO Customers
 (CustomerId,Name,Location,Email)
 VALUES (12, 'Luis', 'Colombia', 'UPITA45ZZ@ipn.mx')
INSERT INTO Customers
 (CustomerId,Name,Location,Email)
 VALUES (13, 'Jan', 'España', 'derivalo@outlook.es')
INSERT INTO Customers
 (CustomerId,Name,Location,Email)
 VALUES (14, 'Diego', 'Francia', 'nvidiaGOD@gmail.com')
INSERT INTO Customers
 (CustomerId,Name,Location,Email)
 VALUES (15, 'ESOTILIN', 'Francia', 'prodpunto@gmail.com')

7. --Instrucción para declarar llave foránea en la construcción de una tabla
CREATE TABLE Aerolinea(
AerolineaId INT IDENTITY(1,1) NOT NULL PRIMARY KEY, -- Primary key
Nacional bit NOT NULL,
Nombre VARCHAR(50) NOT NULL,
DireccionId INT NOT NULL,
Telefono VARCHAR(50),
CONSTRAINT FK_Direccion FOREIGN KEY(DireccionId) --foreign key
REFERENCES Direccion (DireccionId)
ON DELETE CASCADE -- Si deseo borrado en cascada, de lo contrario omitirlo
ON UPDATE CASCADE -- Si deseo actualización en cascada
) --previamente analizar si me conviene llevar a cabo actualizar/borrar en cascada.

8. --Instrucción para agregar llave foránea a una tabla que previamente ha sido creada
ALTER TABLE Customers
ADD FOREIGN KEY (campo_tabla_origen) REFERENCES TABLA_REFERENCIADA
(campo_tabla_referenciada)

9. --Instrucción para borrar una tabla, es decir la definición de toda la tabla 
DROP TABLE Customers

10. --Instrucción que sirve para agregar, eliminar o modificar columnas en una tabla existente
ALTER TABLE Customers
ADD Age int;

11. --Lista el conjunto de atributos del objeto indicado (ejemplo nombre de una tabla, SP,view, función) 
SP_HELP 'Customers'

12. --Lista las tablas existentes en la base de datos 
SELECT * FROM SYS.OBJECTS WHERE TYPE='U'

--Ejecutar SELECT * FROM SYS.OBJECTS describa cuál es la diferencia
SELECT * FROM SYS.OBJECTS

--Ejecutar SELECT DISTINCT TYPE, TYPE_DESC FROM SYS.OBJECTSdecriba cuál es la diferencia de utilizar DISTINCT
SELECT DISTINCT TYPE, TYPE_DESC FROM SYS.OBJECTS 

13. --Muestra la versión de SQL Server instalada
Select @@version

14. --Muestra el nombre del servidor
Select @@SERVERNAME

15. --Muestra la fecha del día de hoy
Select getdate()

16. --Lista las bases de datos existentes 
SELECT name, database_id, create_date FROM sys.databases;

17. --Eliminar filas con TRUNCATE TABLE es similar a la instrucción DELETE sin una cláusula WHERE; no obstante, TRUNCATE TABLE es más rápida y utiliza menos recursos de registros de transacciones y de sistema. 
TRUNCATE TABLE Customers

18. --Lista los distintos valores que han sido tomados por un campo especifico 
SELECT DISTINCT NAME FROM Customers

19. --Cuenta los registros existentes de una tabla
SELECT COUNT(*) FROM Customers

20. -- Actualiza el(los) registros mencionados de acuerdo a la condición indicada, la ausencia de la sentencia WHERE provocaría que todos los registros sean iguales
UPDATE Customers SET name='Leonardo' WHERE CustomerId='5'

21. --Recuperar registros de una tabla llamada Customers
SELECT * FROM nombre_tabla

22. --Recuperar registros de una tabla llamada Customers, trayendo únicamente los campos CustomerId y Name 
SELECT CustomerId, Name FROM Customers

23. --Recuperar los primeros 10 registros de una tabla
SELECT TOP 10 * FROM Customers

24.--Recupera los registros que cumplan la condición 
SELECT * FROM Customers WHERE Name='Janet' AND Location='México'

25. -- Renombra(temporalmente) un atributo de la tabla Customers con la palabra reservada AS
SELECT CustomerId, Name, Location, Email AS 'Correo personal' FROM Customers

26. --Borra los registros de una tabla, especificando alguna condición, de omitir el WHERE funciona similar a TRUNCATE TABLE, es decir borra todo el contenido de la tabla. 

DELETE FROM Customers WHERE CustomerId='15'

27. --Inserta la consulta resultante de una tabla existente, en una tabla recién creada.
SELECT CAMPOSNUEVATABLA INTO NUEVATABLA FROM TABLA WHERE CONDICION;

--Para ello primero debemos crear una tabla con idénticas características a la que le haremos la consulta.
CREATE TABLE Clientes(
 CustomerId INT PRIMARY KEY NOT NULL,-- PRIMARY KEY
 Name NVARCHAR(50) NOT NULL,
 Location NVARCHAR(50) NOT NULL,
 Email NVARCHAR(50) NOT NULL)

--Procedemos a realizar la consulta a la tabla Customers, para insertar el resultado en Clientes.
SELECT CustomerId,Name,Location,Email INTO Clientes FROM Customers

--Para verificar las inserciones en la tabla Clientes
SELECT * FROM Clientes

DROP TABLE Clientes