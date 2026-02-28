<%-- 
    Document   : registrarEmpleado5
    Created on : 12 dic 2025, 06:30:56
    Author     : ozopo
--%>

<%@page import="ModeloDAO.DoctorDAO"%>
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
                <h3>Información Básica del Empleado</h3>
                <p>Ingresa los datos del empleado para poder registrarlo</p>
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
                <div class="parte separado">
                    <div class="izq">
                        <label for="nombre">RFC</label>
                         <input type="text" class="text-input" name="rfc" placeholder="Ej. LOGJ580812RH7"  required="required" minlength="13" maxlength="13">
                    </div>
                    <div class="der">
                        <label for="nombre">Fecha de contratación</label>
                        <input type="date" class="text-input" name="fechcont" required="required">
                    </div>
                </div>

                <div class="parte separado">
                    <div class="izq">
                        <label for="nombre">Número de Seguridad Social (NSS)</label>
                        <input type="text" class="text-input" name="nss" placeholder="Ej. 64210699795"  required="required" minlength="11" maxlength="11">
                    </div>
                    <div class="der">
                        <label for="nombre">Turno</label>
                        <select class="text-input" name="turno">
                            <option value="0">
                                Vespertino
                            </option>
                            <option value="1">
                                Matutino
                            </option>
                        </select>
                    </div>
                </div>

                <div class="parte separado">
                    <div class="izq">
                    <label for="nombre">Tipo de empleado</label>
                        <select class="text-input" name="empleado">
                            <option value="0">
                                Recepcionista
                            </option>
                            <%
                            DoctorDAO docdao = new DoctorDAO();
                            if(docdao.BuscarConsDisp()){
                            %>
                            <option value="2">
                                Doctor especialista
                            </option>
                            <%}%>
                        </select>
                    </div>
                    <div class="der">
                        <label for="nombre">Tipo de contrato</label>
                        <select class="text-input" name="contrato">
                            <option value="0">
                                Planta
                            </option>
                            <option value="1">
                                Eventual
                            </option>
                            <option value="2">
                                Honorarios
                            </option>
                        </select>
                    </div>
                </div>
                <div class="section-options">
                    <a href="registrarEmpleado1.jsp" class="btn-back">Atrás</a>
                    <button type="submit" name="accion" class="btn_login" value="Registrar5">Continuar</button>
                </div>
            </form>
        </section>
    </main>
        <%if(!(docdao.BuscarConsDisp())){%>
        <script>
        Swal.fire({
            title: "Advertencia",
            text: "No hay consultorios disponibles para registrar un doctor.",
            icon: "warning",
            confirmButtonColor: '#f39c12',
            confirmButtonText: "Ok"
        });
        </script>
        <%}%>
        <script>
            document.addEventListener("DOMContentLoaded", function() {
            const formulario = document.querySelector(".formcontainer");

            formulario.addEventListener("submit", function(evento) {
                const rfc = formulario.rfc.value.trim().toUpperCase();
                const nss = formulario.nss.value.trim();
                const fechCont = new Date(formulario.fechcont.value);
                const hoy = new Date();

                // 1. RegEx para RFC (Persona Física: 4 letras, 6 números, 3 homoclave)
                const regexRFC = /^[A-ZÑ&]{4}[0-9]{6}[A-Z0-9]{3}$/;

                // 2. RegEx para NSS (11 dígitos numéricos)
                const regexNSS = /^[0-9]{11}$/;

                // Validación de RFC
                if (!regexRFC.test(rfc)) {
                    evento.preventDefault();
                    Swal.fire({
                        title: "Error",
                        text: "El RFC no es válido. Debe tener 13 caracteres (Ej. LOGJ580812RH7).",
                        icon: "error",
                        confirmButtonColor: '#d33',
                        confirmButtonText: "Ok"
                    });
                    return;
                }

                // Validación de NSS
                if (!regexNSS.test(nss)) {
                    evento.preventDefault();
                    Swal.fire({
                        title: "Error",
                        text: "El NSS debe tener exactamente 11 dígitos numéricos.",
                        icon: "error",
                        confirmButtonColor: '#d33',
                        confirmButtonText: "Ok"
                    });
                    return;
                }

                // Validación de Fecha de Contratación (No mayor a hoy)
                if (fechCont > hoy) {
                    evento.preventDefault();
                    Swal.fire({
                        title: "Error",
                        text: "La fecha de contratación no puede ser una fecha futura.",
                        icon: "error",
                        confirmButtonColor: '#d33',
                        confirmButtonText: "Ok"
                    });
                    return;
                }
            });
        });
        </script>
</body>

</html>
