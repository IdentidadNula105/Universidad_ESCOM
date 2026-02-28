<%-- 
    Document   : historialRecetas
    Created on : 1 ene 2026, 01:59:39
    Author     : ozopo
--%>
<%@page import="java.util.List"%>
<%@page import="Modelo.Tratamiento"%>
<%@page import="Modelo.Receta"%>
<%@page import="ModeloDAO.RecetaDAO"%>
<%@page import="Modelo.Usuario"%>
<%@page import="ModeloDAO.UsuarioDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Historial de recetas</title>
    <link rel="stylesheet" href="Estilos/historialRecetas.css">
    <link rel="shortcut icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@100..900&family=Lato:ital,wght@0,100;0,300;0,400;0,700;0,900;1,100;1,300;1,400;1,700;1,900&display=swap" rel="stylesheet">
    
    <style>
        @media print {
            header, .der, .btn-imprimir, .btn-back { display: none !important; }
            .container { border: 1px solid #000; page-break-inside: avoid; }
            body { background: white; -webkit-print-color-adjust: exact; }
            .p1 { background-color: #f0f8ff !important; }
        }
    </style>
</head>

<body>

    <%
        HttpSession sesion = request.getSession();
        if (sesion.getAttribute("nivel") == null || !sesion.getAttribute("nivel").equals("2")) {
            response.sendRedirect("index.jsp");
            return;
        }
    %>

    <header>
        <a href="indDoctor.jsp">
            <img src="TrujilloHospital/icono-atras.svg" alt="Volver">
        </a>
        <h3>Historial de Recetas Emitidas</h3>
    </header>

    <%
        UsuarioDAO usudao = new UsuarioDAO();
        int idUsuario = (int) sesion.getAttribute("id");

        Usuario datosDoctor = usudao.NombreUsuario(idUsuario);
        String nombreDocCompleto = "Dr. " + datosDoctor.getNombre1() + " " + datosDoctor.getAppat();

        Usuario doc = usudao.idDoctor(idUsuario);
        
        if (doc != null) {
            RecetaDAO rdao = new RecetaDAO();
            List<Receta> listaRecetas = rdao.listarRecetasPorDoctor(doc.getId_doc());
            
            if (listaRecetas.isEmpty()) {
    %>
                <h2 style="text-align:center; color:#666; margin-top:50px;">Aún no has emitido ninguna receta.</h2>
    <%
            }
            for (Receta r : listaRecetas) {
    %>

    <section class="container">
        <div class="izq">
            <div class="p1" style="background-color: #f0f8ff; padding: 15px; border-radius: 8px;">
                <h4 style="margin: 0 0 10px 0; color: #2c3e50;"><%= nombreDocCompleto %></h4>
                
                <p><strong>Paciente: </strong> <%= r.getNombrePaciente() %> </p>
                <p><strong>Fecha: </strong> <%= r.getFecha_redaccion() %> </p>
                <p><strong>Folio Cita: </strong> <%= r.getFolio_cita() %> | <strong>Receta #:</strong> <%= r.getFolio_receta() %></p>
                <p><strong>Diagnóstico: </strong> <%= r.getDiagnostico() %> </p>
            </div>
            
            <div class="p1" style="margin-top: 10px;">
                <strong>Tratamientos Prescritos:</strong>
            </div>

            <%
                List<Tratamiento> listaTratamientos = rdao.listarTratamientosPorReceta(r.getFolio_receta());
                for (Tratamiento t : listaTratamientos) {
            %>
            <div class="p3" style="border-left: 4px solid #4CAF50; margin-bottom: 10px; padding-left: 10px; background: #fff;">
                <p><strong>Medicamento: </strong> <%= t.getMedicamento() %></p>
                <p><strong>Frecuencia: </strong> <%= t.getFrecuencia() %></p>
                <p><strong>Vía Admin: </strong> <%= t.getVia_administracion() %></p>
                <p><strong>Indicación/Duración: </strong> <%= t.getIndicacion() %></p>
            </div>
            <%
                } 
            %>

        </div>
        <div class="der">
             <button class="btn-imprimir" onclick="window.print()" style="background:#ddd; border:none; padding:10px; border-radius:5px; cursor: pointer;">
                🖨️ Imprimir
            </button>
        </div>
    </section>

    <%
            } 
        } 
    %>

</body>
</html>
