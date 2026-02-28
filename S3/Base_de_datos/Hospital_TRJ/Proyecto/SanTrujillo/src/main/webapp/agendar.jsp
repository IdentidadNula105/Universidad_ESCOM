<%-- 
    Document   : agendar
    Created on : 16 nov 2025, 22:23:11
    Author     : ozopo
--%>

<%@page import="java.util.Iterator"%>
<%@page import="Modelo.Especialidad"%>
<%@page import="java.util.List"%>
<%@page import="ModeloDAO.EspecialidadDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agendar Cita</title>
    <link rel="stylesheet" href="Estilos/agendar1-1.css">
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>

<body>
    <%
            HttpSession sesion = request.getSession();
            if (sesion.getAttribute("nivel") != "3") {
                response.sendRedirect("index.jsp");
                return;
            }
    %>
    <%
            if ((String)request.getAttribute("error") != null) {
            %>
                <script>
        Swal.fire({
            title: "<%= (String)request.getAttribute("error") %>",
            icon: "error",
            confirmButtonText: "Ok"
	});
    </script>
            <%
            }
            %>
    <%
        EspecialidadDAO dao = new EspecialidadDAO();
    %>
    <main class="main">
        <section class="decoration">
            <img src="IMG/doc-pc.svg" alt="Imagen decorativa">
        </section>

        <section class="container">
            <div class="up">
                <h3>Agendar Cita (1/5)</h3>
            </div>

            <form class="formcontainer" action="Controlador" method="post">
                <div>
                    <label for="nombre">Seleccionar Especialidad del doctor</label>
                    
                    <select class="text-input" name="especialidad">
                <%
                    List<Especialidad> listaesp = dao.listar();
                    Iterator<Especialidad> iterador = listaesp.iterator();
                    Especialidad esp = null;

                    while (iterador.hasNext()) {
                        esp = iterador.next();
                %>
                        <option>
                            <%= esp.getNombre() %>
                        </option>
                <% } %>
                    </select>
                </div>

                <div class="section-options">
                    <a href="indPaciente.jsp" class="btn-back">Atrás</a>
                    <button type="submit" name="accion" class="btn_login" value="agendar0">Continuar</button>
                </div>
            </form>
        </section>
    </main>
</body>

</html> 