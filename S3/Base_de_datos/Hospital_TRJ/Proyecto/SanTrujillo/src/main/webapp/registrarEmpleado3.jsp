<%-- 
    Document   : registrarEmpleado3
    Created on : 12 dic 2025, 06:29:30
    Author     : ozopo
--%>

<%@page import="java.sql.Date"%>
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
    <main class="main">

        <section class="container c3">

            <img class="trujifoto" src="TrujilloHospital/TrujiCara-removebg-preview.png" alt="">
            <div class="up">
                <h3>Domicilio</h3>
                <p>Ingresa los datos de domicilio del empleado para poder registrarlo</p>
            </div>

           <form class="formcontainer" action="Controlador" method="post">
                <input type="hidden" name="pnom" value="<%=request.getAttribute("pnom")%>">
                <input type="hidden" name="snom" value="<%=request.getAttribute("snom")%>">
                <input type="hidden" name="pape" value="<%=request.getAttribute("pape")%>">
                <input type="hidden" name="sape" value="<%=request.getAttribute("sape")%>">
                <input type="hidden" name="curp" value="<%=request.getAttribute("curp")%>">
                <input type="hidden" name="etc" value="<%=(int)request.getAttribute("etc")%>">
                <input type="hidden" name="fchn" value="<%=(Date)request.getAttribute("fchn")%>">
                <input type="hidden" name="tel" value="<%=request.getAttribute("tel")%>">
                <input type="hidden" name="sex" value="<%=(int)request.getAttribute("sex")%>">
                <div class="parte separado">
                    <div class="izq">
                        <label for="nombre">País</label>
                        <input type="text" class="text-input" name="pais" placeholder="Ej. México"  required="required" minlength="3" maxlength="30">
                    </div>
                    <div class="der">
                        <label for="nombre">Estado</label>
                        <input type="text" class="text-input" name="estado" placeholder="Ej. Chiapas"  required="required" minlength="3" maxlength="30">
                    </div>
                </div>

                <div class="parte separado">
                    <div class="izq">
                        <label for="nombre">Municipio</label>
                        <input type="text" class="text-input" name="municipio" placeholder="Ej. Tuxtla Gutiérrez"  required="required" minlength="3" maxlength="30">
                    </div>
                    <div class="der">
                        <label for="nombre">Colonia</label>
                        <input type="text" class="text-input" name="colonia" placeholder="Ej. Linda Vista"  required="required" minlength="3" maxlength="30">
                    </div>
                </div>

                <div class="parte separado">
                    <div class="izq">
                        <label for="nombre">Código Postal</label>
                        <input type="text" class="text-input" name="cp" placeholder="Ej. 09100"  required="required" minlength="5" maxlength="5">
                    </div>
                    <div class="der">
                        <label for="nombre">Calle</label>
                        <input type="text" class="text-input" name="calle" placeholder="Ej. Ignacio"  required="required" minlength="3" maxlength="30">
                    </div>
                </div>

                <div class="parte separado">
                    <div class="izq">
                        <label for="nombre">Número Exterior</label>
                        <input type="text" class="text-input" name="n_ext" placeholder="Ej. #23"  required="required" minlength="1" maxlength="10">
                    </div>
                    <div class="der">
                        <label for="nombre">Número Interior (Opcional)</label>
                        <input type="text" class="text-input" name="n_int" placeholder="Ej. 1" minlength="1" maxlength="10">
                    </div>
                </div>

                <div class="section-options">
                    <a href="registrarEmpleado1.jsp" class="btn-back">Atrás</a>
                    <button type="submit" name="accion" class="btn_login" value="Registrar3">Continuar</button>
                </div>
            </form>
        </section>
    </main>
                                <script>
        document.addEventListener("DOMContentLoaded", function() {
    const formulario = document.querySelector(".formcontainer");

    formulario.addEventListener("submit", function(evento) {
        // 1. Obtención de valores
        const pais = formulario.pais.value.trim();
        const estado = formulario.estado.value.trim();
        const municipio = formulario.municipio.value.trim();
        const cp = formulario.cp.value.trim();
        const n_ext = formulario.n_ext.value.trim();

        // Expresión regular para solo letras y espacios (País, Estado, Municipio)
        const regexLetras = /^[a-zA-ZñÑáéíóúÁÉÍÓÚ\s]+$/;
        // Expresión regular para Código Postal (5 dígitos exactos en México)
        const regexCP = /^[0-9]{5}$/;

        // 2. Validaciones lógicas
        
        if (!regexLetras.test(pais)) {
            Swal.fire({
                    title: "Error",
                    text: "El nombre del país no es válido.",
                    icon: "error",
                    confirmButtonColor: '#d33',
                    confirmButtonText: "Ok"
                });

            //alert("El nombre del país no es válido.");
            evento.preventDefault();
            return;
        }

        if (!regexLetras.test(estado)) {
            Swal.fire({
                    title: "Error",
                    text: "El nombre del estado no es válido.",
                    icon: "error",
                    confirmButtonColor: '#d33',
                    confirmButtonText: "Ok"
                });

            //alert("El nombre del estado no es válido.");
            evento.preventDefault();
            return;
        }

        if (!regexCP.test(cp)) {
            Swal.fire({
                    title: "Error",
                    text: "El Código Postal debe tener exactamente 5 números.",
                    icon: "error",
                    confirmButtonColor: '#d33',
                    confirmButtonText: "Ok"
                });
            //alert("El Código Postal debe tener exactamente 5 números.");
            evento.preventDefault();
            return;
        }

        if (n_ext === "") {
            Swal.fire({
                    title: "Error",
                    text: "El número exterior es obligatorio.",
                    icon: "error",
                    confirmButtonText: "Ok"
                });
            //alert("El número exterior es obligatorio.");
            evento.preventDefault();
            return;
        }

        // Si todo está bien, el formulario se envía al Controlador
    });
});
    </script>
</body>

</html>