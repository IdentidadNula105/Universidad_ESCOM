<%-- 
    Document   : citasAgendadasDoctor
    Created on : 30 dic 2025, 06:08:51
    Author     : ozopo
--%>

<%@page import="java.sql.Date"%>
<%@page import="java.util.Iterator"%>
<%@page import="java.util.List"%>
<%@page import="Modelo.Cita"%>
<%@page import="ModeloDAO.CitaDAO"%>
<%@page import="ModeloDAO.UsuarioDAO"%>
<%@page import="Modelo.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestionar Citas</title>
    <link rel="stylesheet" href="Estilos/citasAgendadasDoctor.css">
    <link rel="shortcut icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@100..900&family=Lato:ital,wght@0,100;0,300;0,400;0,700;0,900;1,100;1,300;1,400;1,700;1,900&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>

<body>

    <%
        HttpSession sesion = request.getSession();
        if (sesion.getAttribute("nivel") == null || !sesion.getAttribute("nivel").equals("2")) {
            response.sendRedirect("index.jsp");
            return;
        }
    %>

    <%
        String msg = (String) request.getAttribute("msgDoctor");
        if(msg != null){
    %>
        <script>
            Swal.fire({
                title: '¡Solicitud Enviada!',
                text: '<%= msg %>',
                icon: 'success',
                confirmButtonText: 'Excelente',
                confirmButtonColor: '#28a745'
            });
        </script>
    <%
        }
    %>

    <header>
        <a href="indDoctor.jsp">
            <img src="TrujilloHospital/icono-atras.svg" alt="Volver">
        </a>
        <h3>Gestionar Citas del Día</h3>
    </header>

    <%
        CitaDAO dao = new CitaDAO();
        UsuarioDAO usudao = new UsuarioDAO();
        
        if(sesion.getAttribute("id") == null){
            response.sendRedirect("index.jsp");
            return;
        }

        int idUsuarioSesion = (int) sesion.getAttribute("id");
        Usuario doc = usudao.idDoctor(idUsuarioSesion);
        
        if (doc == null) {
    %>
    <div style="text-align: center; color: red; margin-top: 50px;">
        <h2>Error: Usuario no registrado como Doctor.</h2>
    </div>
    <%
        return;
    }

        int id_doc = doc.getId_doc();
        List<Cita> listacita = dao.listarCitasDelDoctor(id_doc);
        Iterator<Cita> iterador = listacita.iterator();
        Cita cita = null;

        Date fechaHoy = new Date(System.currentTimeMillis());

        if (listacita.isEmpty()) {
    %>
        <div style="text-align: center; margin-top: 50px; color: #555;">
            <h2>No tienes citas pendientes por atender.</h2>
        </div>
    <%
        }
        while (iterador.hasNext()) {
            cita = iterador.next();
            // Creamos un ID único para cada formulario usando el folio
            String formId = "form-cancelar-" + cita.getFolio_cita();
    %>

    <section class="container">
        <div class="izq">
            <div class="p1">
                <p><strong>Folio de cita: </strong><%= cita.getFolio_cita() %></p>
            </div>
            <div class="p1">
                <p><strong>Paciente: </strong><%= cita.getNombreCompletoPaciente() %></p> 
            </div>
            <div class="p1">
                <p><strong>Fecha de la cita: </strong><%= cita.getFecha_cita() %></p>
                <p><strong>Hora de la cita: </strong><%= cita.getHora_cita() %></p>
            </div>
            <div class="p1">
                <p><strong>Consultorio: </strong><%= cita.getConsultorio() %></p>
                <p><strong>Motivo: </strong>
                    <% if(cita.getMotivo() != null) { %> 
                        <%= cita.getMotivo() %> 
                    <% } else { %> 
                        Sin motivo especificado 
                    <% } %>
                </p>
            </div>
        </div>
        
        <div class="der">
            <form id="<%= formId %>" action="Controlador" method="POST">
                <input type="hidden" name="accion" value="SolicitarCancelacionDoctor">
                <input type="hidden" name="folio" value="<%= cita.getFolio_cita() %>">
                <button class="btn btn_cancelar" type="button" style="cursor: pointer;" onclick="confirmarCancelacion('<%= cita.getFolio_cita() %>')">
                    Cancelar cita
                </button>
            </form>
            
            <a href="datosPaciente.jsp?idPac=<%= cita.getId_pac() %>" class="btn btn_pagar btn_consultar">Ver Paciente</a>

            <% 
                if (cita.getFecha_cita().toString().equals(fechaHoy.toString())) { 
            %>
                <a href="Controlador?accion=AtenderPaciente&folio=<%= cita.getFolio_cita() %>" class="btn btn_pagar">
                    Crear Receta / Atender
                </a>

            <% } else { %>
                <button class="btn btn_pagado" disabled style="background-color: gray; cursor: not-allowed;">
                    Disponible el día de la cita
                </button>
            <% } %>
        </div>
    </section>
    <% 
        }
    %>

    <script>
        function confirmarCancelacion(folio) {
            Swal.fire({
                title: '¿Estás seguro?',
                text: "Se enviará una solicitud para cancelar la cita Folio: " + folio,
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#d33', // Rojo para confirmar cancelar
                cancelButtonColor: '#3085d6', // Azul para volver
                confirmButtonText: 'Sí, solicitar cancelación',
                cancelButtonText: 'Volver'
            }).then((result) => {
                if (result.isConfirmed) {
                    // Si dice que sí, buscamos el formulario por su ID y lo enviamos
                    document.getElementById('form-cancelar-' + folio).submit();
                }
            })
        }
    </script>

</body>
</html>