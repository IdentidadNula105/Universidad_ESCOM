<%-- 
    Document   : agendar2
    Created on : 13 nov 2025, 20:31:31
    Author     : ozopo
--%>

<%@page import="java.time.LocalDateTime"%>
<%@page import="java.time.ZonedDateTime"%>
<%@page import="java.time.LocalDate"%>
<%@page import="java.time.ZoneId"%>
<%@page import="java.sql.Date"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="java.sql.Time"%>
<%@page import="java.time.LocalTime"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agendar Cita</title>
    <link rel="stylesheet" href="Estilos/agendar1-1.css">
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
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

        <section class="container">
            <div class="up">
                <h3>Agendar Cita (4/5)</h3>
            </div>

            <form class="formcontainer" action="Controlador" method="post">

                <div>
                    <label for="nombre">Hora</label>
                    <input type="hidden" name="id_doc" value="<%=(int)request.getAttribute("id_doc")%>">
                    <input type="hidden" name="fecha_cita" value="<%=(Date)request.getAttribute("fecha_cita")%>">
<select class="text-input" name="hora">
    <%
        // Zona que queremos usar (México City)
        ZoneId zone = ZoneId.of("America/Mexico_City");

        LocalTime entrada = ((Time)request.getAttribute("hora_entrada")).toLocalTime();
        LocalTime salida = ((Time)request.getAttribute("hora_salida")).toLocalTime();
        Date fechaSql = (Date) request.getAttribute("fecha_cita");
        LocalDate fechaCita = fechaSql.toLocalDate();

        DateTimeFormatter formato = DateTimeFormatter.ofPattern("HH:mm");

        // ahora y límite (ahora + 48h) en la misma zona
        ZonedDateTime ahoraZ = ZonedDateTime.now(zone);
        ZonedDateTime limiteZ = ahoraZ.plusHours(48);

        LocalTime horaActual = entrada;
        boolean alguna = false;

        while (horaActual.isBefore(salida)) {
            // construir el slot con la fecha de la cita y la hora
            LocalDateTime slotLocal = LocalDateTime.of(fechaCita, horaActual);
            ZonedDateTime slotZ = slotLocal.atZone(zone);

            // si el slot es anterior al límite, lo omitimos
            if (!slotZ.isBefore(limiteZ)) {
                alguna = true;
    %>
                <option><%= horaActual.format(formato) %></option>
    <%
            }
            horaActual = horaActual.plusHours(1);
        }

        if (!alguna) {
    %>
        <option disabled>No hay horas disponibles (cumplen menos de 48 horas)</option>
    <%
        }
    %>
</select>
                </div>  

                <div class="section-options">
                    <a href="agendar.jsp" class="btn-back">Atrás</a>
                    <button type="submit" name="accion" class="btn_login" value="agendar3">Continuar</button>
                </div>
            </form>
        </section>
    </main>
</body>

</html>