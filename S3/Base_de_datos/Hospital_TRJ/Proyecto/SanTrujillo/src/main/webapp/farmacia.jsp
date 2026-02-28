<%-- 
    Document   : farmacia
    Created on : 1 ene 2026, 02:33:03
    Author     : ozopo & yemasql (Fusionado)
--%>

<%@page import="java.util.List"%>
<%@page import="Modelo.Medicamento"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Farmacia</title>
    <link rel="stylesheet" href="Estilos/farmacia.css">
    <link rel="shortcut icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@100..900&family=Lato:ital,wght@0,100;0,300;0,400;0,700;0,900;1,100;1,300;1,400;1,700;1,900&display=swap" rel="stylesheet">
</head>

<body>
    <%
            HttpSession sesion = request.getSession();
            if (sesion.getAttribute("nivel") == null || !sesion.getAttribute("nivel").equals("1")) {
                response.sendRedirect("index.jsp");
                return;
            }
    %>

    <a href="registrarMedicamento.jsp" class="nuevo">
        +
    </a>

    <header>
        <a href="indRecepcionista.jsp">
            <img src="TrujilloHospital/icono-atras.svg" alt="Volver">
        </a>
        <h3>Farmacia</h3>
    </header>

    <%
        // RECUPERAMOS LA LISTA QUE MANDA EL CONTROLADOR
        List<Medicamento> lista = (List<Medicamento>) request.getAttribute("lista");
        
        // Si la lista está vacía o nula, mostramos un aviso
        if (lista == null || lista.isEmpty()) {
    %>
        <div style="text-align: center; margin-top: 50px; color: #555;">
            <p>No hay medicamentos registrados en el sistema.</p>
        </div>
    <%
        } else {
            // SI HAY DATOS, REPETIMOS LA TARJETA POR CADA MEDICAMENTO
            for (Medicamento m : lista) {
    %>

    <section class="container">
        <div class="izq">
            <div class="p1">
                <p><strong>Lote: </strong><%= m.getLote() %></p>
                <p><strong>Nombre comercial: </strong><%= m.getNombre_comercial() %></p>
                <p><strong>Presentación: </strong><%= m.getPresentacion() %></p>
            </div>
            <div class="p1">
                <p><strong>Laboratorio: </strong><%= m.getLaboratorio() %></p>
            </div>
            <div class="p1">
                <p><strong>Fecha de caducidad: </strong><%= m.getFecha_caducidad() %></p>
                <p><strong>Costo: </strong>$ <%= m.getCosto_med() %></p>
            </div>
            <div class="p3">
                <p><strong>No. existencia: </strong><%= m.getNo_existencia() %></p>
                <p><strong>Total de contenido: </strong><%= m.getTotal_contenido() %></p>
                <p><strong>Tipo de medicamento (ID): </strong><%= m.getId_tpm() %></p>
            </div>
        </div>
        <div class="der">
            </div>
    </section>

    <%
            } // Cierre del for
        } // Cierre del else
    %>
    
</body>
</html>
