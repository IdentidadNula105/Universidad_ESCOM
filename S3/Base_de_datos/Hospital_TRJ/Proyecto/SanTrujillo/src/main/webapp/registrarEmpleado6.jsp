<%-- 
    Document   : registrarEmpleado6
    Created on : 12 dic 2025, 06:31:24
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
<!-- Mandar al formulario 7 del doctor o del recepcionista dependiendo del valor que el usuario ponga en el select -->
<body>
    <main class="main">

        <section class="container">
            
            <img class="trujifoto" src="TrujilloHospital/TrujiCara-removebg-preview.png" alt="">
            <div class="up">
                <h3>Tipo de empleado</h3>
                <p>Selecciona el tipo de empleado para poder registrarlo</p>
            </div>  

            <form class="formcontainer">

                <div class="parte parte-solo">
                    <div>
                        <label for="nombre">Tipo de empleado</label>
                        <select class="text-input" name="empleado">
                            <option>
                                Tipos de empleados
                            </option>
                            <option>
                                Tipos de empleados
                            </option>
                            <option>
                                Tipos de empleados
                            </option>
                        </select>
                    </div>
                </div>

                <div class="section-options">
                    <a href="registrarEmpleado1.jsp" class="btn-back">Atrás</a>
                    <a href="registrarEmpleado8.jsp" class="btn_login">
                        <!-- <input type="submit" name="accion" class="btn_login" value="Continuar"> -->
                        Continuar
                    </a>
                </div>
            </form>
        </section>
    </main>
</body>

</html>