<%-- 
    Document   : registrarEmpleado8
    Created on : 12 dic 2025, 06:33:39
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

        <section class="container c2">

            <img class="trujifoto" src="TrujilloHospital/TrujiCara-removebg-preview.png" alt="">
            <div class="up">
                <h3>Un último paso...</h3>
                <p>Ingresa los datos de usuario del empleado para ingresar al sistema. (NO OLVIDES COMPARTIRLE LA CONTRASEÑA)</p>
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
                <input type="hidden" name="pais" value="<%=request.getAttribute("pais")%>">
                <input type="hidden" name="est" value="<%=request.getAttribute("est")%>">
                <input type="hidden" name="mun" value="<%=request.getAttribute("mun")%>">
                <input type="hidden" name="col" value="<%=request.getAttribute("col")%>">
                <input type="hidden" name="cp" value="<%=request.getAttribute("cp")%>">
                <input type="hidden" name="calle" value="<%=request.getAttribute("calle")%>">
                <input type="hidden" name="ni" value="<%=request.getAttribute("ni")%>">
                <input type="hidden" name="ne" value="<%=request.getAttribute("ne")%>">
                <%
                for(String d: (String [])request.getAttribute("dia")){
                %>
                <input type="hidden" name="dia" value="<%=d%>">
                <%}%>
                <input type="hidden" name="rfc" value="<%=request.getAttribute("rfc")%>">
                <input type="hidden" name="fechcont" value="<%=(Date)request.getAttribute("fechcont")%>">
                <input type="hidden" name="nss" value="<%=request.getAttribute("nss")%>">
                <input type="hidden" name="turno" value="<%=(int)request.getAttribute("turno")%>">
                <input type="hidden" name="empleado" value="<%=(int)request.getAttribute("empleado")%>">
                <input type="hidden" name="contrato" value="<%=(int)request.getAttribute("contrato")%>">
                <%
                if((int)request.getAttribute("empleado") != 0){
                %>
                <input type="hidden" name="ced" value="<%=request.getAttribute("ced")%>">
                <input type="hidden" name="inst" value="<%=request.getAttribute("inst")%>">
                <input type="hidden" name="esp" value="<%=(int)request.getAttribute("esp")%>">
                <input type="hidden" name="cons" value="<%=(int)request.getAttribute("cons")%>">
                <%
                }
                %>
                <div class="parte">
                    <div>
                        <label for="nombre">Correo del Empleado</label>
                        <input type="email" class="text-input" name="correo" placeholder="Ej. juan@gmail.com"  required="required" minlength="11" maxlength="100">
                    </div>
                </div>

                <div class="parte">
                    <label for="contra1">Contraseña del Empleado</label>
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
                <a href="registrarEmpleado1.jsp" class="btn-back">Atrás</a>
                <button type="submit" name="accion" class="btn_login" value="Registrar7">Continuar</button>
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