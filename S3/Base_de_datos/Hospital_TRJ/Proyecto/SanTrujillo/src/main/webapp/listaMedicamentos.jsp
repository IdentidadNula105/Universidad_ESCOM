<%@page import="java.util.List"%>
<%@page import="Modelo.Medicamento"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Farmacia - Medicamentos</title>
    <link rel="stylesheet" href="Estilos/listaEspecialidades.css">
    <link rel="shortcut icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
</head>

<body>
    <a href="registrarMedicamento.jsp" class="nuevo" style="text-decoration: none;">+</a>

    <header>
        <a href="indRecepcionista.jsp">
            <img src="TrujilloHospital/icono-atras.svg" alt="Volver">
        </a>
        <h3>Inventario de Farmacia</h3>
    </header>

    <%
        List<Medicamento> lista = (List<Medicamento>) request.getAttribute("lista");
        
        if (lista == null || lista.isEmpty()) {
    %>
        <div style="text-align: center; margin-top: 50px; color: #666;">
            <p>No se encontraron medicamentos registrados.</p>
        </div>
    <%
        } else {
            for (Medicamento m : lista) {
    %>
        <section class="container">
            <div class="izq">
                <div class="p1">
                    <p><strong><%= m.getNombre_comercial() %></strong> <small>(<%= m.getPresentacion() %>)</small></p>
                </div>
                
                <div class="p6">
                    <p style="font-size: 0.9rem; color: #555;">
                        Lab: <%= m.getLaboratorio() %> | Lote: <%= m.getLote() %> <br>
                        Caduca: <%= m.getFecha_caducidad() %>
                    </p>
                </div>
                
                <div class="p3">
                    <p><strong>Stock: </strong><%= m.getNo_existencia() %></p>
                    <p><strong>$ <%= m.getCosto_med() %></strong></p>
                </div>
            </div>
        </section>
    <%
            }
        }
    %>
</body>
</html>