<%-- 
    Document   : registrarse4
    Created on : 15 nov 2025, 23:59:24
    Author     : ozopo
--%>

<%@page import="java.sql.Date"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrarse</title>
    <link rel="stylesheet" href="Estilos/registrarse.css">
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script src="js/alerta.js"></script>
</head>

<body>
    <main class="main">

        <section class="container c2">

            <img class="trujifoto" src="TrujilloHospital/TrujiCara-removebg-preview.png" alt="">
            <div class="up">
                <h3>Un último paso...</h3>
                <p>Ingresa tus datos de usuario para agendar tu cita. (NO OLVIDES TU CONTRASEÑA)</p>
            </div>

            <form class="formcontainer" action="Controlador" method="post">
                <input type="hidden" name="pnom" value="<%=request.getAttribute("pnom")%>">
                <input type="hidden" name="snom" value="<%=request.getAttribute("snom")%>">
                <input type="hidden" name="pape" value="<%=request.getAttribute("pape")%>">
                <input type="hidden" name="sape" value="<%=request.getAttribute("sape")%>">
                <input type="hidden" name="curp" value="<%=request.getAttribute("curp")%>">
                <input type="hidden" name="etc" value="<%=request.getAttribute("etc")%>">
                <input type="hidden" name="fchn" value="<%=(Date)request.getAttribute("fchn")%>">
                <input type="hidden" name="tel" value="<%=request.getAttribute("tel")%>">
                <input type="hidden" name="sex" value="<%=(int)request.getAttribute("sex")%>">
                <input type="hidden" name="pais" value="<%=request.getAttribute("pais")%>">
                <input type="hidden" name="est" value="<%=request.getAttribute("est")%>">
                <input type="hidden" name="mun" value="<%=request.getAttribute("mun")%>">
                <input type="hidden" name="col" value="<%=request.getAttribute("col")%>">
                <input type="hidden" name="cp" value="<%=request.getAttribute("cp")%>">
                <input type="hidden" name="calle" value="<%=request.getAttribute("calle")%>">
                <input type="hidden" name="ni" value="<%=request.getAttribute("ni")%>">
                <input type="hidden" name="ne" value="<%=request.getAttribute("ne")%>">
                <div class="parte">
                    <div>
                        <label for="nombre">Correo</label>
                        <input type="email" class="text-input" name="correo" placeholder="Ej. juan@gmail.com"  required="required" minlength="11" maxlength="100">
                    </div>
                </div>

                <div class="parte">
                    <label for="contra1">Contraseña</label>
                    <div style="position: relative;">
                        <input type="password" id="contra1" class="text-input" name="contra1" placeholder="Ej. Juan123!" required="required" minlength="5" maxlength="8">
                        <span class="toggle-password" onclick="toggleVisibility('contra1')" style="position: absolute; right: 10px; top: 10px; cursor: pointer;">👁️</span>
                    </div>
                </div>

                <div class="parte">
                    <label for="contra2">Confirmar Contraseña</label>
                    <div style="position: relative;">
                        <input type="password" id="contra2" class="text-input" name="contra2" placeholder="Ej. Juan123!" required="required" minlength="5" maxlength="8">
                        <span class="toggle-password" onclick="toggleVisibility('contra2')" style="position: absolute; right: 10px; top: 10px; cursor: pointer;">👁️</span>
                    </div>
                </div>

                <div class="section-options">
                    <a href="registrarse1.jsp" class="btn-back">Atrás</a>
                    <button type="submit" name="accion" class="btn_login" value="Registrar4">Finalizar Registro</button>
                </div>
            </form>
        </section>
    </main>
                <script>
                    function toggleVisibility(idCampo) {
                        const input = document.getElementById(idCampo);
                        // Cambiamos el tipo de input
                        if (input.type === "password") {
                            input.type = "text";
                        } else {
                            input.type = "password";
                        }
                    }
                    document.addEventListener("DOMContentLoaded", function() {
                    const formulario = document.querySelector(".formcontainer");

                    formulario.addEventListener("submit", function(evento) {
                        const contra1 = formulario.contra1.value;
                        const contra2 = formulario.contra2.value;

                        // Expresión regular: 2 letras, 2 números, 1 carácter especial
                        const regexComplejidad = /^(?=(.*[a-zA-Z]){2,})(?=(.*[0-9]){2,})(?=(.*[!@#$%^&*()_+\-=\[\]{};':"\\|,.<>\/?]){1,}).*$/;

                        if (!regexComplejidad.test(contra1)) {
                            evento.preventDefault();
                            Swal.fire({
                                title: "Seguridad Insuficiente",
                                text: "La contraseña requiere 2 letras, 2 números y 1 símbolo.",
                                icon: "error",
                                confirmButtonText: "Ok"
                            });
                            return;
                        }

                        if (contra1 !== contra2) {
                            evento.preventDefault();
                            Swal.fire({
                                title: "Error",
                                text: "Las contraseñas no coinciden.",
                                icon: "error",
                                confirmButtonText: "Ok"
                            });
                            return;
                        }
                    });
                });
                </script>
</body>

</html>