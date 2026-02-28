<%-- 
    Document   : agendar1
    Created on : 13 nov 2025, 20:31:23
    Author     : ozopo
--%>

<%@page import="java.util.Iterator"%>
<%@page import="Modelo.Usuario"%>
<%@page import="java.util.List"%>
<%@page import="ModeloDAO.UsuarioDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agendar Cita</title>
    <link rel="stylesheet" href="Estilos/agendar1-1.css">
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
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
        UsuarioDAO dao = new UsuarioDAO();
    %>
    <main class="main">
        <section class="decoration">
            <img src="IMG/doc-pc.svg" alt="Imagen decorativa">
        </section>

        <section class="container">
            <div class="up">
                <h3>Agendar Cita (2/5)</h3>
            </div>

            <form class="formcontainer" action="Controlador" method="post">
                <div>
                    <input type="hidden" name="id_esp" value="<%=(int)request.getAttribute("id_esp")%>">
                    <label for="nombre">Doctor</label>
                    <select class="text-input" name="doctor">
                    <%
                    List<Usuario> listausu = dao.DoctorPorEspecialidad((int)request.getAttribute("id_esp"));
                    Iterator<Usuario> iterador = listausu.iterator();
                    Usuario usu = null;

                    while (iterador.hasNext()) {
                        usu = iterador.next();
                %>
                <option value="<%= usu.getId_doc() %>">
                            <%= usu.getNombre1() %> <% if (usu.getNombre2() != null) {%>
                    <%= usu.getNombre2() %>
                    <%}%>
                    <%= usu.getAppat()%> <% if (usu.getApmat()!= null) {%> <%= usu.getApmat() %><%}%>
                        </option>
                <% } %>
                    </select>
                </div>

                <div class="section-options">
                    <a href="agendar.jsp" class="btn-back">Atrás</a>
                    <button type="submit" name="accion" class="btn_login" value="agendar1">Continuar</button>
                </div>
            </form>
        </section>
    </main>
</body>

</html>
