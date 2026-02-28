<%-- 
    Document   : cobrarMedicamento
    Created on : 2 ene 2026, 01:57:23
    Author     : ozopo
--%>

<%@page import="Modelo.Servicio"%>
<%@page import="ModeloDAO.ServicioDAO"%>
<%@page import="java.util.Iterator"%>
<%@page import="java.util.List"%>
<%@page import="ModeloDAO.MedicamentoDAO"%>
<%@page import="Modelo.Medicamento"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
    
<head>
    <meta charset="UTF-8">
    <title>Cobrar Medicamento / Servicio</title>
    <link rel="stylesheet" href="Estilos/cobrarMedicamento.css">
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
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
        MedicamentoDAO dao = new MedicamentoDAO();
        ServicioDAO serdao = new ServicioDAO();
    %>
    <%
            if ((String)request.getAttribute("error_con_mensaje") != null) {
            %>
             <script>
            Swal.fire({
                title: "<%= (String)request.getAttribute("error_con_mensaje") %>",
                text: "<%= (String)request.getAttribute("mensaje") %>",
                icon: "error",
                confirmButtonText: "Ok"
            });
            </script>
            <%
            }
            %>
    <main class="main">
        <section class="container">

            <h3>Cobrar Medicamento / Servicio</h3>

            <form class="formcontainer" method="POST" action="Controlador">

                <label>Primer nombre del cliente</label>
                <input type="text" name="nombre1" required>
                
                <label>Segundo nombre</label>
                <input type="text" name="nombre2">
                
                <label>Apellido paterno</label>
                <input type="text" name="appat">
                
                <label>Apellido materno</label>
                <input type="text" name="apmat">

                <!-- ================= MEDICAMENTOS ================= -->
                <br>
                <h4>Medicamentos</h4>
                
                <div id="medicamentos">

                    <div class="item medicamento">
                        <label>Medicamento</label>
                        <select name="idMedicamento[]" required>
                            <%
                    List<Medicamento> listamed = dao.listar();
                    Iterator<Medicamento> iterador = listamed.iterator();
                    Medicamento med = null;

                    while (iterador.hasNext()) {
                        med = iterador.next();
                %>
                        <option value="<%= med.getId_med() %>"><%= med.getNombre_comercial()%> (<%= med.getPresentacion()%>)</option>
                <% } %>
                        </select>

                        <label>Cantidad</label>
                        <input type="number" value="1" name="cantidadMedicamento[]" min="1" max="255" required>

                        <button class="eliminar" type="button" onclick="eliminar(this)">Eliminar</button>
                    </div>

                </div>

                <button class="agregar" type="button" onclick="agregarMedicamento()">+ Agregar medicamento</button>

                <hr><br>

                <!-- ================= SERVICIOS ================= -->
                <h4>Servicios</h4>

                <div id="servicios"></div>

                <button class="agregar" type="button" onclick="agregarServicio()">+ Agregar servicio</button>

                <hr><br>

                <!-- ================= TOTAL ================= -->
                
                <button class="btn_login" name="accion" value="irPreticket" type="submit">Generar Preticket</button>  <!-- Mandar a preticket -->

            </form>

        </section>
    </main>

    <script>
        function agregarMedicamento() {
            document.getElementById("medicamentos").insertAdjacentHTML("beforeend", `
        <div class="item medicamento">
            <label>Medicamento</label>
            <select name="idMedicamento[]" required>
                <%
                    listamed = dao.listar();
                    iterador = listamed.iterator();
                    med = null;

                    while (iterador.hasNext()) {
                        med = iterador.next();
                %>
                        <option value="<%= med.getId_med() %>"><%= med.getNombre_comercial()%> (<%= med.getPresentacion()%>)</option>
                <% } %>
            </select>

            <label>Cantidad</label>
            <input type="number" name="cantidadMedicamento[]" min="1" max="255" value="1" required>

            <button class="eliminar" type="button" onclick="eliminar(this)">Eliminar</button>
        </div>
    `);
        }

        function agregarServicio() {
            document.getElementById("servicios").insertAdjacentHTML("beforeend", `
        <div class="item servicio">
            <label>Servicio</label>
            <select name="idServicio[]" required>
                <%
                    List<Servicio> listaser = serdao.listar();
                    Iterator<Servicio> iteradorser = listaser.iterator();
                    Servicio ser = null;

                    while (iteradorser.hasNext()) {
                        ser = iteradorser.next();
                %>
                        <option value="<%= ser.getId() %>"><%= ser.getNombre()%></option>
                <% } %>
            </select>

            <label>Cantidad</label>
            <input type="number" name="cantidadServicio[]" min="1" max="255" value="1" required>

            <button class="eliminar" type="button" onclick="eliminar(this)">Eliminar</button>
        </div>
    `);
        }

        function eliminar(btn) {
            btn.parentElement.remove();
            calcularTotal();
        }
    </script>

</body>

</html>
