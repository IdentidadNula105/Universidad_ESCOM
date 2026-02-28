<%-- 
    Document   : registrarEmpleado7Doctor
    Created on : 12 dic 2025, 06:31:58
    Author     : ozopo
--%>

<%@page import="Modelo.Consultorio"%>
<%@page import="ModeloDAO.ConsultorioDAO"%>
<%@page import="java.util.ArrayList"%>
<%@page import="Modelo.Especialidad"%>
<%@page import="Modelo.Especialidad"%>
<%@page import="ModeloDAO.EspecialidadDAO"%>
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
    <main class="main">

        <section class="container c2">

            <img class="trujifoto" src="TrujilloHospital/TrujiCara-removebg-preview.png" alt="">
            <div class="up">
                <h3>Nuevo doctor</h3>
                <p>Ingresa los datos del doctor para poder registrarlo</p>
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
                <div class="parte">
                    <div>
                        <label for="nombre">Cédula Profesional</label>
                        <input type="text" class="text-input" name="ced" required="required" placeholder="Ej. 010665" minlength="7" maxlength="8">
                    </div>
                </div>

                <div class="parte">
                    <div>
                        <label for="nombre">Institución</label>
                        <input type="text" class="text-input" name="inst" required="required" placeholder=" Ej. Intituto Politécnico Nacional" minlength="2" maxlength="60">
                    </div>
                </div>

                <div class="parte separado">
                    <div class="izq">
                        <label for="nombre">Especialidad</label>
                        <select class="text-input" name="esp" required="required">
                        <%
                        EspecialidadDAO espdao = new EspecialidadDAO();
                        ArrayList<Especialidad> listesp = espdao.listarNombreEspecialidad();
                        for(Especialidad espe: listesp){
                        %>
                            <option value="<%= espe.getId()%>">
                                <%= espe.getNombre() %>
                            </option>
                        <%
                        }
                        %>
                        </select>
                    </div>
                    <div class="der">
                        <label for="nombre">Consultorio</label>
                        <select class="text-input" name="cons" required="required">
                            <%
                            ConsultorioDAO condao = new ConsultorioDAO();
                            ArrayList<Consultorio> listcon = condao.listarConsDisp();
                            for(Consultorio con: listcon){
                            %>
                                <option value="<%= con.getId_cons() %>">
                                    <%= con.getNo_consultorio() %>
                                </option>
                            <%
                            }
                            %>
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
    <script>
        document.addEventListener("DOMContentLoaded", function() {
    const formulario = document.querySelector(".formcontainer");

    formulario.addEventListener("submit", function(evento) {
        // Obtención de valores
        const cedula = formulario.ced.value.trim();
        const institucion = formulario.inst.value.trim();
        const especialidad = formulario.esp.value;
        const consultorio = formulario.cons.value;

        // 1. Validación de Cédula Profesional (Exactamente 8 números)
        const regexCedula = /^[0-9]{7,8}$/; 
        if (!regexCedula.test(cedula)) {
            evento.preventDefault();
            Swal.fire({
                title: "Error",
                text: "La Cédula Profesional debe tener entre 7 y 8 dígitos numéricos.",
                icon: "error",
                confirmButtonText: "Ok"
            });
            return;
        }

        // 2. Validación de Institución (Mínimo 5 caracteres, sin símbolos extraños)
        const regexTexto = /^[a-zA-ZñÑáéíóúÁÉÍÓÚ.\s]+$/;
        if (institucion.length < 2 || !regexTexto.test(institucion)) {
            evento.preventDefault();
            Swal.fire({
                title: "Error",
                text: "Ingrese un nombre de institución válido (solo letras y puntos).",
                icon: "error",
                confirmButtonText: "Ok"
            });
            return;
        }

        // 3. Validación de Selects (Asegurar que haya una opción seleccionada)
        if (especialidad === "" || consultorio === "") {
            evento.preventDefault();
            Swal.fire({
                title: "Error",
                text: "Por favor, seleccione una especialidad y un consultorio.",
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
