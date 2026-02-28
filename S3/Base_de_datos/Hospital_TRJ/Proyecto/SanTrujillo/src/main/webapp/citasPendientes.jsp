<%-- 
    Document   : citasPendientes
    Created on : 13 nov 2025, 20:32:39
    Author     : ozopo
--%>

<%@page import="java.util.Iterator"%>
<%@page import="java.util.List"%>
<%@page import="Modelo.Cita"%>
<%@page import="Modelo.Cita"%>
<%@page import="ModeloDAO.UsuarioDAO"%>
<%@page import="Modelo.Usuario"%>
<%@page import="ModeloDAO.CitaDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Citas Pendientes</title>
    <link rel="stylesheet" href="Estilos/citasPendientes.css">
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@100..900&family=Lato:ital,wght@0,100;0,300;0,400;0,700;0,900;1,100;1,300;1,400;1,700;1,900&display=swap"
        rel="stylesheet">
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
        UsuarioDAO usudao = new UsuarioDAO();
        
        dao.actualizarTodasCitas();
        dao.actualizarTodasCitasNoAtendidas();
    %>
    <header>
        <a href="indPaciente.jsp">
            <img src="TrujilloHospital/icono-atras.svg" alt="Volver">
        </a>
        <h3>Citas Pendientes</h3>
    </header>

        <%
            Usuario usupac = usudao.idPaciente((int)sesion.getAttribute("id"));
                int id_pac = usupac.getId_pac();
                
                    List<Cita> listacita = dao.consultarCitasPendientes(id_pac);
                    Iterator<Cita> iterador = listacita.iterator();
                    Cita cita = null;

                    while (iterador.hasNext()) {
                        cita = iterador.next();
                %>
                <a href="pagar.jsp"></a>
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
            </div>
            <div class="der">
                <form action="Controlador" method="post">
                    <input type="hidden" name="folio" value="<%= cita.getFolio_cita() %>">
                    <input type="hidden" name="estatus" value="<%= cita.getEstatus()%>">
                    <button type="submit" name="accion" class="btn btn_cancelar" value="CancelarCitaPendiente">Cancelar cita</button>
                </form>
                <% if(cita.getEstatus() == 0){ %>
                <form action="Controlador" method="post">
                    <input type="hidden" name="folio" value="<%= cita.getFolio_cita() %>">
                    <button type="submit" name="accion" class="btn btn_pagar" value="irPagar">Pagar</button>
                </form>
                <% } else {%>
                <button class="btn btn_pagado" disabled>Pagado</button>
                <% } %>
            </div>
        </section>
        <% } %>
</body>

</html>
