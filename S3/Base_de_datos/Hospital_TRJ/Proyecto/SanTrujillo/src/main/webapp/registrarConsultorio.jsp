<%-- 
    Document   : registrarConsultorio
    Created on : 26 dic 2025, 02:10:10
    Author     : ozopo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrar Consultorio</title>
    <link rel="stylesheet" href="Estilos/registrarEspecialidad.css">
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
</head>

<body>
    <main class="main">
        <section class="decoration">
            <img src="IMG/doc-pc.svg" alt="Imagen decorativa">
        </section>

        <section class="container">
            <div class="up">
                <h3>Nuevo Consultorio</h3>
                <p>Ingresa el los datos del consultorio para registrarlo</p>
            </div>

            <form class="formcontainer">
                <div>
                    <label for="nombre">No. del consultorio</label>
                    <input type="number" class="text-input" name="consultorio">
                </div>
                <div>
                    <label for="nombre">No. de piso</label>
                    <input type="number" class="text-input" name="piso">
                </div>
                <div>
                    <label for="nombre">No. de edificio</label>
                    <input type="number" class="text-input" name="edificio">
                </div>

                <div class="section-options">
                    <a href="agendar.html" class="btn-back">Atrás</a>
                    <a href="agendar2.html" class="btn_login">
                        <!-- <input type="submit" name="accion" class="btn_login" value="Registrar"> -->
                        Registrar
                    </a>
                </div>
            </form>
        </section>
    </main>
</body>

</html>
