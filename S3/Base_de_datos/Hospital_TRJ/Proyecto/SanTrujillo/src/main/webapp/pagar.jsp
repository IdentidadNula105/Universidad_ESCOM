<%-- 
    Document   : pagar
    Created on : 13 nov 2025, 20:34:28
    Author     : ozopo
--%>

<%@page import="java.text.DecimalFormat"%>
<%@page import="java.util.Iterator"%>
<%@page import="java.util.List"%>
<%@page import="Modelo.Cita"%>
<%@page import="ModeloDAO.CitaDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pagar</title>
    <link rel="stylesheet" href="Estilos/pagar.css">
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@100..900&family=Lato:ital,wght@0,100;0,300;0,400;0,700;0,900;1,100;1,300;1,400;1,700;1,900&display=swap"
        rel="stylesheet">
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
    <%
        CitaDAO dao = new CitaDAO();
    %>
    <header>
        <a href="citasPendientes.jsp">
            <img src="TrujilloHospital/icono-atras.svg" alt="Volver">
        </a>
        <h3>Pagar</h3>
    </header>

    <main>
        <div class="ilustracion">
            <img class="bg" src="IMG/Background3.webp" alt="">
            <img class="img-login" src="IMG/log2.webp" alt="">
        </div>
        <%
            DecimalFormat df = new DecimalFormat("#.00");
            int folio = (int)request.getAttribute("folio");
            
                    List<Cita> listacita = dao.consultarDatosPago(folio);
                    Iterator<Cita> iterador = listacita.iterator();
                    Cita cita = null;

                    if (iterador.hasNext()) {
                        cita = iterador.next();
                %>
        <section class="container">
            <div class="izq">
                <div class="p1">
                    <p><strong>Doctor: </strong><%= cita.getNombreCompletoDoctor() %></p>
                    <p><strong>Especialidad: </strong><%= cita.getNombreEspecialidad()%></p>
                </div>
                <div class="p1">
                    <p><strong>Fecha de la cita: </strong><%= cita.getFecha_cita()%></p>
                    <p><strong>Hora de la cita: </strong><%= cita.getHora_cita()%></p>
                </div>
                <div class="p1">
                    <p><strong>Consultorio: </strong><%= cita.getConsultorio()%></p>
                    <p><strong>Motivo: </strong><% if(cita.getMotivo() != null){ %><%= cita.getMotivo() %><% } else {%>Sin motivo<% } %></p>
                </div>
                <div class="p3">
                    <p><strong>Fecha de reservación: </strong><%= cita.getFecha_reg()%></p>
                    <p><strong>Hora de reservación: </strong><%= cita.getHora_reg()%></p>
                </div>
                <hr class="linea">
            </div>
            <div class="der">
    
                <p class="st"><strong>Subtotal </strong>MXN <%= df.format(cita.getCosto())%></p>
                <p class="st"><strong>IVA (16%) </strong>MXN <%= df.format(cita.getIVA()) %></p>
                <p class="t"><strong>Total </strong>MXN <%= df.format(cita.getTotal()) %></p>
                <form action="Controlador" method="post">
                    <input type="hidden" name="folio" value="<%= folio %>">
                    <button type="sumbit" name="accion" value="Pagar" class="btn btn_pagar">Pagar</button>
                </form>
            </div>
        </section>
        <% } %>
    </main>
    
</body>

</html>