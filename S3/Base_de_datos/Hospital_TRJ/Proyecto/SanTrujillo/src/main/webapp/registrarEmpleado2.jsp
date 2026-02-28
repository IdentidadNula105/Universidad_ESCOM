<%-- 
    Document   : registrarEmpleado2
    Created on : 12 dic 2025, 06:28:39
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
    <main class="main">

        <section class="container c2">

            <img class="trujifoto" src="TrujilloHospital/TrujiCara-removebg-preview.png" alt="">
            <div class="up">
                <h3>Información básica</h3>
                <p>Ingresa los datos del empleado para poder registrarlo</p>
            </div>

            <form class="formcontainer" action="Controlador" method="post">
                <div class="parte separado">
                    <input type="hidden" name="pnom" value="<%=request.getAttribute("pnom")%>">
                    <input type="hidden" name="snom" value="<%=request.getAttribute("snom")%>">
                    <input type="hidden" name="pape" value="<%=request.getAttribute("pape")%>">
                    <input type="hidden" name="sape" value="<%=request.getAttribute("sape")%>">
                    <div class="izq">
                        <label for="nombre">CURP</label>
                        <input type="text" class="text-input" name="CURP" placeholder="Ej. AAAA770101MMCMMN01" required="required" minlength="18" maxlength="18">
                    </div>
                    <div class="der">
                        <label for="nombre">Estado Cívil</label>
                        <select class="text-input" name="estado_civil">
                            <option value="0">
                                Soltero(a)
                            </option>
                            <option value="1">
                                Casado(a)
                            </option>
                            <option value="2">
                                Divorciado(a)
                            </option>
                            <option value="3">
                                Viudo(a)
                            </option>
                        </select>
                    </div>
                </div>

                <div class="parte">
                    <div>
                        <label for="nombre">Fecha de nacimiento</label>
                        <input type="date" class="text-input" name="fecha_nacimiento"  required="required">
                    </div>
                </div>

                <div class="parte separado">
                    <div class="izq">
                        <label for="nombre">Telefono</label>
                        <input type="tel" class="text-input" name="telefono" placeholder="Ej. 5555555555" required="required" minlength="10" maxlength="10">
                    </div>
                    <div class="der">
                        <label for="nombre">Sexo</label>
                        <select class="text-input" name="sexo">
                            <option value="1">
                                Masculino
                            </option>
                            <option value="0">
                                Femenino
                            </option>
                        </select>
                    </div>
                </div>

                <div class="section-options">
                    <a href="registrarEmpleado1.jsp" class="btn-back">Atrás</a>
                    <button type="submit" name="accion" class="btn_login" value="Registrar2">Continuar</button>
                </div>
            </form>
        </section>
    </main>
        <script>
        document.addEventListener("DOMContentLoaded", function() {
        const formulario = document.querySelector(".formcontainer");

        formulario.addEventListener("submit", function(evento) {
            // Obtenemos los valores de los campos
            const curp = formulario.CURP.value.trim().toUpperCase();
            const telefono = formulario.telefono.value.trim();
            const fechaNac = new Date(formulario.fecha_nacimiento.value);
            const hoy = new Date();

            // 1. Validación de CURP (Formato oficial de México)
            const regexCurp = /^[A-Z]{4}[0-9]{6}[HM][A-Z]{5}[0-9A-Z]{2}$/;
            if (!regexCurp.test(curp)) {
                Swal.fire({
                    title: "Error",
                    text: "La CURP no tiene un formato válido. Ejemplo: AAAA770101MMCMMN01",
                    icon: "error",
                    confirmButtonColor: '#d33',
                    confirmButtonText: "Ok"
                });
                //alert("La CURP no tiene un formato válido. Ejemplo: AAAA770101MMCMMN01");
                evento.preventDefault(); // Detiene el envío
                return;
            }

            // 2. Validación de Teléfono (Solo números y longitud)
            const regexTel = /^[0-9]{10,10}$/;
            if (!regexTel.test(telefono)) {
                Swal.fire({
                    title: "Error",
                    text: "El teléfono debe contener solo números (10 dígitos).",
                    icon: "error",
                    confirmButtonColor: '#d33',
                    confirmButtonText: "Ok"
                });
                //alert("El teléfono debe contener solo números (10 a 12 dígitos).");
                evento.preventDefault();
                return;
            }

            // 3. Validación de Fecha de Nacimiento (No futura)
            if (fechaNac > hoy) {
                Swal.fire({
                    title: "Error",
                    text: "La fecha de nacimiento no puede ser mayor ni igual a la fecha actual.",
                    icon: "error",
                    confirmButtonColor: '#d33',
                    confirmButtonText: "Ok"
                });

                //alert("La fecha de nacimiento no puede ser mayor a la fecha actual.");
                evento.preventDefault();
                return;
            }

            // Si llega aquí, el formulario es válido y se envía al Controlador
        });
    });
    </script>
</body>

</html>