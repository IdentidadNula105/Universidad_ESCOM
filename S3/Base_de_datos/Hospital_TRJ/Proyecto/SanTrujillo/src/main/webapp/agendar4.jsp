<%-- 
    Document   : agendar3
    Created on : 13 nov 2025, 20:31:39
    Author     : ozopo
--%>

<%@page import="java.sql.Time"%>
<%@page import="java.sql.Date"%>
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
    <script src="js/alerta.js"></script>
</head>

<body>
    <%
        HttpSession sesion = request.getSession();
        if (sesion.getAttribute("nivel") != "3") {
            response.sendRedirect("index.jsp");
            return;
        }
    %>
    <main class="main">
        <section class="decoration">
            <img src="IMG/doc-pc.svg" alt="Imagen decorativa">
        </section>

        <section class="container4">
            <div class="up">
                <h3>Agendar Cita (5/5)</h3>
            </div>

            <form class="formcontainer" action="Controlador" method="post">
                <div>
                    <input type="hidden" name="id_doc2" value="<%=(int)request.getAttribute("id_doc1")%>">
                    <input type="hidden" name="fecha_cita2" value="<%=(Date)request.getAttribute("fecha_cita1")%>">
                    <input type="hidden" name="hora_cita2" value="<%=(Time)request.getAttribute("hora_cita1")%>">
                    <label for="nombre">Motivo (opcional)<i class="fa-regular fa-calendar"></i></label>
                    <textarea type="date" name="motivo" class="text-input" maxlength="150"></textarea>
                </div>

                <div class="section-options">
                    <a href="agendar.jsp" class="btn-back">Atrás</a>
                    <button type="submit" name="accion" class="btn_login" value="agendar4">Confirmar</button>
                </div>
            </form>
        </section>
    </main>

</body>

</html>