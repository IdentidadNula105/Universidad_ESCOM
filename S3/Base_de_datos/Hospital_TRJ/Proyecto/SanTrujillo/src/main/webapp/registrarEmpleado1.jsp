<%-- 
    Document   : registrarEmpleado1
    Created on : 12 dic 2025, 06:27:25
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
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script src="js/alerta.js"></script>
</head>

<body>
    <%
    HttpSession sesion = request.getSession();
    if (sesion.getAttribute("nivel") != "1") {
        response.sendRedirect("index.jsp");
        return;
    }
    %>
    <%
    String errormsg = (String)request.getAttribute("error");
    if (errormsg != null) {
    %>
    <script>
        Swal.fire({
            title: "Error en el registro",
	    text: "<%=errormsg%>",
            icon: "error",
            confirmButtonColor: '#d33',
            confirmButtonText: "Ok"
	});
    </script>
    <% } %>

    <main class="main">

        <section class="container">
            
            <img class="trujifoto" src="TrujilloHospital/TrujiCara-removebg-preview.png" alt="">
            <div class="up">
                <h3>Información básica</h3>
                <p>Ingresa tu nombre(s) y apellidos(s) dell del empleado</p>
            </div>  

            <form class="formcontainer" action="Controlador" method="post">

                <div class="parte separado">
                    <div class="izq">
                        <label for="nombre">Primer Nombre</label>
                        <input type="text" class="text-input" name="primernombre" placeholder="Ej. Fernando"  required="required" minlength="3" maxlength="60" onkeypress="return /^[a-zA-ZÁ-ÿ\s]*$/.test(event.key)">
                    </div>
                    <div class="der">
                        <label for="nombre">Segundo Nombre (opcional)</label>
                        <input type="text" class="text-input" name="segundonombre" placeholder="Ej. Juárez" minlength="3" maxlength="60" onkeypress="return /^[a-zA-ZÁ-ÿ\s]*$/.test(event.key)">
                    </div>
                </div>

                <div class="parte separado">
                    <div class="izq">
                        <label for="nombre">Apellido Paterno</label>
                        <input type="text" class="text-input" name="primerapellido" placeholder="Ej. Escobedo"  required="required" minlength="3" maxlength="60" onkeypress="return /^[a-zA-ZÁ-ÿ\s]*$/.test(event.key)">
                    </div>
                    <div class="der">
                        <label for="nombre">Apellido Materno(opcional)</label>
                        <input type="text" class="text-input" name="segundoapellido" placeholder="Ej. Pilar" minlength="3" maxlength="60" onkeypress="return /^[a-zA-ZÁ-ÿ\s]*$/.test(event.key)">
                    </div>
                </div>

                <div class="section-options">
                    <a href="listaEmpleados.jsp" class="btn-back">Atrás</a>
                    <button type="submit" name="accion" class="btn_login" value="Registrar1">Continuar</button>
                    </a>
                </div>
            </form>
        </section>
    </main>
</body>

</html>
