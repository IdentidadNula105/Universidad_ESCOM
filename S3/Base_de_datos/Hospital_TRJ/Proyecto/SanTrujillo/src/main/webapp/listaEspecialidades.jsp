<%@page import="java.util.List"%>
<%@page import="Modelo.Especialidad"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Especialidades</title>
    <link rel="stylesheet" href="Estilos/listaEspecialidades.css">
    <link rel="shortcut icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
</head>

<body>

    <a href="registrarEspecialidad.jsp" class="nuevo">
        +
    </a>

    <header>
        <a href="indRecepcionista.jsp">
            <img src="TrujilloHospital/icono-atras.svg" alt="Volver">
        </a>
        <h3>Especialidades</h3>
    </header>

    <%
        // RECUPERAMOS LA LISTA EN JAVA PURO (Sin librerías extrañas)
        List<Especialidad> lista = (List<Especialidad>) request.getAttribute("lista");
        
        if (lista == null || lista.isEmpty()) {
    %>
        <div style="text-align: center; margin-top: 50px; color: #666;">
            <p>No se encontraron especialidades registradas.</p>
        </div>
    <%
        } else {
            // CICLO FOR EN JAVA
            for (Especialidad e : lista) {
    %>
        <section class="container">
            <div class="izq">
                <div class="p1">
                    <p><strong><%= e.getNombre() %></strong></p>
                </div>
                
                <div class="p6">
                    <p style="font-size: 0.9rem; color: #555;"><%= e.getDescripcion() %></p>
                </div>
                
                <div class="p3">
                    <p><strong>Costo: </strong>$ <%= e.getCosto() %></p>
                </div>
            </div>
        </section>
    <%
            } // Fin del for
        } // Fin del else
    %>

</body>
</html>