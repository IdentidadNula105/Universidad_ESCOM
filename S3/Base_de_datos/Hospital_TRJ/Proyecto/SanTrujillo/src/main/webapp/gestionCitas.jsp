<%-- 
    Document   : gestionCitas
    Created on : 6 ene 2026, 12:44:36
    Author     : vical
--%>

<%@page import="java.util.List"%>
<%@page import="Modelo.Cita"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Citas - Recepción</title>
    <link rel="shortcut icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <style>
        /* --- ESTILOS MODERNOS PARA LA TABLA --- */
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f4f7f6; /* Fondo gris muy suave */
            margin: 0;
            padding: 20px;
        }

        .main-container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.05);
        }

        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        h3 {
            color: #2c3e50;
            font-weight: 700;
            font-size: 1.5rem;
            margin: 0;
        }

        .search {
            padding: 10px 15px;
            border: 1px solid #ddd;
            border-radius: 25px;
            width: 300px;
            outline: none;
            transition: all 0.3s;
        }

        .search:focus {
            border-color: #4CAF50;
            box-shadow: 0 0 5px rgba(76, 175, 80, 0.2);
        }

        /* TABLA ESTILIZADA */
        .styled-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.95em;
            background-color: white;
            border-radius: 10px 10px 0 0;
            overflow: hidden;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.05);
        }

        .styled-table thead tr {
            background-color: #4CAF50; /* Verde Doctor */
            color: #ffffff;
            text-align: left;
            font-weight: bold;
        }

        .styled-table th, .styled-table td {
            padding: 15px 20px;
        }

        .styled-table tbody tr {
            border-bottom: 1px solid #dddddd;
            transition: background-color 0.2s;
        }

        .styled-table tbody tr:nth-of-type(even) {
            background-color: #f9f9f9;
        }

        .styled-table tbody tr:last-of-type {
            border-bottom: 2px solid #4CAF50;
        }

        .styled-table tbody tr:hover {
            background-color: #f1f8e9; /* Verde muy clarito al pasar mouse */
            cursor: default;
        }

        /* ETIQUETAS DE ESTATUS */
        .badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            display: inline-block;
            text-align: center;
            min-width: 80px;
        }
        .pendiente { background-color: #fff3cd; color: #856404; border: 1px solid #ffeeba; }
        .confirmada { background-color: #cce5ff; color: #004085; border: 1px solid #b8daff; }
        .atendida { background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; }

        /* BOTÓN VOLVER */
        .btn-back {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 25px;
            background-color: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 25px;
            font-weight: 600;
            transition: transform 0.2s;
        }
        .btn-back:hover {
            transform: translateY(-2px);
            background-color: #5a6268;
        }
    </style>
</head>

<body>
    <%
        HttpSession sesion = request.getSession();
        if (sesion.getAttribute("nivel") == null || !sesion.getAttribute("nivel").equals("1")) {
            response.sendRedirect("index.jsp");
            return;
        }
        
        List<Cita> lista = (List<Cita>) request.getAttribute("listaCitas");
    %>

    <div class="main-container">
        <div class="header-section">
            <h3>Control General de Citas</h3>
            <input class="search" type="search" placeholder="🔍 Buscar por doctor..." onkeyup="filtrarTabla()">
        </div>

        <table class="styled-table" id="tablaCitas">
            <thead>
                <tr>
                    <th style="width: 10%; text-align: center;">ID Doc</th>
                    <th style="width: 25%;">Doctor</th>
                    <th style="width: 25%;">Paciente</th>
                    <th style="width: 20%;">Fecha / Hora</th>
                    <th style="width: 20%; text-align: center;">Estatus</th>
                </tr>
            </thead>
            <tbody>
                <%
                    if (lista != null && !lista.isEmpty()) {
                        for (Cita c : lista) {
                            String claseEstatus = "pendiente";
                            String textoEstatus = "Pendiente";
                            
                            // Estatus 1: Pagada/Confirmada
                            if(c.getEstatus() == 1) { 
                                claseEstatus = "confirmada"; 
                                textoEstatus = "Confirmada"; 
                            }
                            // Estatus 5: Atendida
                            if(c.getEstatus() == 5) { 
                                claseEstatus = "atendida"; 
                                textoEstatus = "Atendida"; 
                            }
                %>
                <tr class="fila-dato">
                    <td style="text-align: center; font-weight: bold; color: #666;">
                        <%= c.getId_doc() %>
                    </td>
                    <td class="nombreDoc" style="font-weight: 600; color: #2c3e50;">
                        <%= c.getNombreCompletoDoctor() %>
                    </td>
                    <td style="color: #555;">
                        <%= c.getNombreCompletoPaciente() %>
                    </td>
                    <td>
                        <div style="font-weight: 600; color: #333;"><%= c.getFecha_cita() %></div>
                        <div style="font-size: 0.85em; color: #888;"><%= c.getHora_cita() %></div>
                    </td>
                    <td style="text-align: center;">
                        <span class="badge <%= claseEstatus %>">
                            <%= textoEstatus %>
                        </span>
                    </td>
                </tr>
                <% 
                        }
                    } else {
                %>
                <tr>
                    <td colspan="5" style="text-align: center; padding: 40px; color: #888;">
                        No hay citas registradas en el sistema (Pendientes o Atendidas).
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
        
        <a href="indRecepcionista.jsp" class="btn-back">⬅ Volver al Menú</a>
    </div>

    <script>
        function filtrarTabla() {
            var input, filter, table, tr, td, i, txtValue;
            input = document.querySelector(".search");
            filter = input.value.toUpperCase();
            table = document.getElementById("tablaCitas");
            tr = table.getElementsByTagName("tr");

            for (i = 1; i < tr.length; i++) { // Empezamos en 1 para saltar el encabezado
                td = tr[i].getElementsByClassName("nombreDoc")[0];
                if (td) {
                    txtValue = td.textContent || td.innerText;
                    if (txtValue.toUpperCase().indexOf(filter) > -1) {
                        tr[i].style.display = "";
                    } else {
                        tr[i].style.display = "none";
                    }
                }
            }
        }
    </script>
</body>
</html>