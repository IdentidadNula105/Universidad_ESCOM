<%-- 
    Document   : registrarEmpleado7Recepcionista
    Created on : 12 dic 2025, 06:32:55
    Author     : ozopo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrar Empleado</title>
    <link rel="stylesheet" href="Estilos/registrarEmpleado.css">
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
</head>

<body>
    <main class="main">

        <section class="container">

            <img class="trujifoto" src="TrujilloHospital/TrujiCara-removebg-preview.png" alt="">
            <div class="up">
                <h3>Nueva recepcionista</h3>
                <p>Ingresa los datos de la recepcionista para poder registrarla</p>
            </div>

            <form class="formcontainer">

                <div class="parte parte-solo">
                    <div>
                        <label for="nombre">Número de recepción</label>
                        <select class="text-input" name="numrecepcion">
                            <option>
                                no se
                            </option>
                        </select>
                    </div>
                </div>

                <div class="section-options">
                    <a href="registrarEmpleado1.jsp" class="btn-back">Atrás</a>
                    <button type="submit" name="accion" class="btn_login" value="Registrar6">Continuar</button>
                </div>
            </form>
        </section>
    </main>
</body>

</html>
