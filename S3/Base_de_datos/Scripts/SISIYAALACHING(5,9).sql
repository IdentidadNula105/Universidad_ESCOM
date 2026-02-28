SELECT * FROM Vuelo
-- .5
CREATE FUNCTION PersonRFC (@idPersona INT)
RETURNS @RFC TABLE (
RFC VARCHAR(100)
)
AS
BEGIN
INSERT INTO @RFC SELECT UPPER(CONVERT(VARCHAR(2), PE.paterno)) + UPPER(CONVERT(VARCHAR(1), ISNULL(PE.materno, 'X'))) + UPPER(CONVERT(VARCHAR(1), PE.nombre)) + RIGHT(DATENAME(yy, PE.nacimiento), 2) + CONVERT(VARCHAR(2), DATEPART(mm, PE.nacimiento)) + CONVERT(VARCHAR(2),DATEPART(dd, PE.nacimiento)) + 'B9A' FROM Persona as PE where (@idPersona IS NULL OR IdPersona=@idPersona)
RETURN
END

-- Ejemplos:
SELECT * FROM PersonRFC(NULL)
SELECT * FROM PersonRFc(3)


-- .9
CREATE FUNCTION PrecioAsientoVuelo (@TempAlta BIT)
RETURNS @PrecioAsV TABLE( 
	PrecioPorAsientoVuelo MONEY
)
AS
BEGIN
INSERT INTO @PrecioAsV SELECT IIF(@TempAlta IS NULL,  VU.precioPorAsiento, (VU.precioPorAsiento * 6)/5) FROM Vuelo as VU
RETURN
END

--Ejemplos:
SELECT * FROM PrecioAsientoVuelo(NULL)
SELECT * FROM PrecioAsientoVuelo(1)
