<%-- 
    Document   : datosPaciente
    Created on : 5 ene 2026, 21:53:30
    Author     : vical
--%>
<%@page import="Modelo.Usuario"%>
<%@page import="ModeloDAO.UsuarioDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Datos del Paciente</title>
    <link rel="shortcut icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;700&display=swap" rel="stylesheet">
    
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #d4fc79 0%, #96e6a1 100%);
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .card {
            background: white;
            width: 90%;
            max-width: 600px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            overflow: hidden;
            position: relative;
        }

        header {
            background-color: #4CAF50;
            padding: 15px;
            display: flex;
            align-items: center;
        }

        header a img {
            width: 30px;
            filter: brightness(0) invert(1);
            cursor: pointer;
            transition: transform 0.2s;
        }
        
        header a img:hover {
            transform: scale(1.1);
        }

        h3 {
            color: white;
            margin: 0 0 0 15px;
            font-size: 1.2rem;
        }

        .profile-header {
            text-align: center;
            padding: 30px 20px;
            background-color: #f8f9fa;
            border-bottom: 1px solid #eee;
        }

        .avatar {
            width: 100px;
            height: 100px;
            background-color: #e8f5e9;
            border-radius: 50%;
            display: inline-flex;
            justify-content: center;
            align-items: center;
            font-size: 3rem;
            color: #4CAF50;
            margin-bottom: 10px;
        }

        .nombre-paciente {
            font-size: 1.5rem;
            color: #333;
            margin: 10px 0 5px 0;
            font-weight: 700;
        }

        .subtitulo {
            color: #777;
            margin: 0;
        }

        .info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            padding: 30px;
        }

        .dato-box {
            background-color: #f9f9f9;
            padding: 15px;
            border-radius: 10px;
            border-left: 4px solid #4CAF50;
        }

        .dato-box label {
            display: block;
            font-size: 0.85rem;
            color: #888;
            margin-bottom: 5px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .dato-box p {
            margin: 0;
            font-size: 1.1rem;
            color: #333;
            font-weight: 500;
        }
    </style>
</head>
<body>

    <%
        String idStr = request.getParameter("idPac");
        
        if(idStr == null || idStr.isEmpty()){
            response.sendRedirect("citasAgendadasDoctor.jsp"); 
            return;
        }

        int idPac = Integer.parseInt(idStr);
        UsuarioDAO dao = new UsuarioDAO();
        Usuario p = dao.obtenerDatosPacientePorId(idPac);
        
        if(p != null){
    %>

    <div class="card">
        <header>
            <a href="javascript:history.back()">
                <img src="TrujilloHospital/icono-atras.svg" alt="Volver">
            </a>
            <h3>Expediente del Paciente</h3>
        </header>

        <div class="profile-header">
            <div class="avatar">
                👤 
            </div>
            <h1 class="nombre-paciente">
                <%= p.getNombre1() %> 
                <%= (p.getNombre2() != null) ? p.getNombre2() : "" %> 
                <%= p.getAppat() %> 
                <%= p.getApmat() %>
            </h1>   
        </div>

       <div class="info-grid">
            <div class="dato-box">
                <label>Edad / Nacimiento</label>
                <p><%= p.getFechanaci() %></p>
            </div>
            
            <div class="dato-box">
                <label>Teléfono</label>
                <p><%= p.getTelef() %></p>
            </div>

            <div class="dato-box">
                <label>Peso (kg)</label>
                <p><%= p.getPeso() %> kg</p>
            </div>

            <div class="dato-box">
                <label>Estatura (m)</label>
                <p><%= p.getEstatura() %> m</p>
            </div>

            <div class="dato-box">
                <label>Tipo de Sangre</label>
                <p style="color: #d32f2f; font-weight: bold; font-size: 1.3rem;">
                    <%= (p.getTipo_sangre() != null) ? p.getTipo_sangre() : "--" %>
                </p>
            </div>

            <div class="dato-box">
                <label>Correo Electrónico</label>
                <p style="font-size: 0.9rem;"><%= p.getEmail() %></p>
            </div>

            <div class="dato-box" style="grid-column: 1 / -1;"> 
                <label>Alergias Registradas</label>
                <p style="color: #d32f2f; font-weight: bold;">
                    <% if(p.getAlergias() != null && !p.getAlergias().equalsIgnoreCase("Ninguna")) { %>
                        ⚠️ <%= p.getAlergias() %>
                    <% } else { %>
                        <span style="color: green;">Ninguna conocida</span>
                    <% } %>
                </p>
            </div>
        </div>

    <% 
        } else {
    %>
        <div style="text-align: center; margin-top: 50px;">
            <h2>Paciente no encontrado</h2>
            <a href="javascript:history.back()">Volver</a>
        </div>
    <%
        }
    %>

</body>
</html>
