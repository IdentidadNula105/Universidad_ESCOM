<%-- 
    Document   : preticket
    Created on : 2 ene 2026, 02:00:36
    Author     : ozopo
--%>

<%@page import="java.text.DecimalFormat"%>
<%@page import="ModeloDAO.MedicamentoDAO"%>
<%@page import="Modelo.Medicamento"%>
<%@page import="ModeloDAO.ServicioDAO"%>
<%@page import="Modelo.Servicio"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Preticket</title>
    <link rel="stylesheet" href="Estilos/preticket.css">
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
        if (sesion.getAttribute("nivel") != "1") {
            response.sendRedirect("index.jsp");
            return;
        }
    %>
    <%
        if(request.getAttribute("id_m") == null && request.getAttribute("id_s") == null){
            response.sendRedirect("cobrarMedicamento.jsp");
            return;
        }
    %>
    <%
        if(((int[])request.getAttribute("id_m")).length == 0 && ((int[])request.getAttribute("id_s")).length == 0){
            response.sendRedirect("cobrarMedicamento.jsp");
            return;
        }
    %>
    <%
        int[] idMedicamento = (int[])request.getAttribute("id_m");
        int[] cantidadMedicamento = (int[])request.getAttribute("c_m");
        int[] idServicio = (int[])request.getAttribute("id_s");
        int[] cantidadServicio = (int[])request.getAttribute("c_s");
        
        Medicamento med;
        MedicamentoDAO meddao = new MedicamentoDAO();
        
        Servicio ser = null;
        ServicioDAO serdao = new ServicioDAO();
        
        DecimalFormat df = new DecimalFormat("#.00");
        double suma = 0.00;
    %>
    <header>
        <a href="cobrarMedicamento.jsp">
            <img src="TrujilloHospital/icono-atras.svg" alt="Volver">
        </a>
        <h3>Preticket</h3>
    </header>

    <main>
        <div class="ilustracion">
            <img class="bg" src="IMG/Background3.webp" alt="">
            <img class="img-login" src="IMG/log2.webp" alt="">
        </div>
        <section class="container">
            <div class="der">
                <% for (int i = 0; i < idMedicamento.length; i++) {
                    med = meddao.consultarMedicamento(idMedicamento[i]);
                    suma += med.getCosto_med() * cantidadMedicamento[i];
                %>
                <div class="p1">
                    <p><strong><%= med.getNombre_comercial()%> (<%= cantidadMedicamento[i] %>)</strong>$ <%= df.format(med.getCosto_med() * cantidadMedicamento[i])%></p>
                </div>
                <%
                    }
                %>
                <% for (int i = 0; i < idServicio.length; i++) {
                    ser = serdao.consultarServicio(idServicio[i]);
                    suma += ser.getCosto() * cantidadServicio[i];
                %>
                <div class="p1">
                    <p><strong><%= ser.getNombre()%> (<%= cantidadServicio[i] %>)</strong>$ <%= df.format(ser.getCosto() * cantidadServicio[i])%></p>
                </div>
                <%
                    }
                %>
                <hr class="linea">
            </div>
            <form action="Controlador" method="POST" class="der">

                <%-- Medicamentos --%>
                <% for (int i = 0; i < idMedicamento.length; i++) { %>
                    <input type="hidden" name="idMedicamento[]" value="<%= idMedicamento[i] %>">
                    <input type="hidden" name="cantidadMedicamento[]" value="<%= cantidadMedicamento[i] %>">
                <% } %>

                <%-- Servicios --%>
                <% for (int i = 0; i < idServicio.length; i++) { %>
                    <input type="hidden" name="idServicio[]" value="<%= idServicio[i] %>">
                    <input type="hidden" name="cantidadServicio[]" value="<%= cantidadServicio[i] %>">
                <% } %>
                
                <input type="hidden" name="nombre1" value="<%= (String)request.getAttribute("nombre1") %>">
                <input type="hidden" name="nombre2" value="<%= (String)request.getAttribute("nombre2") %>">
                <input type="hidden" name="appat" value="<%= (String)request.getAttribute("appat") %>">
                <input type="hidden" name="apmat" value="<%= (String)request.getAttribute("apmat") %>">
                
                 <input type="hidden" name="suma" value="<%= suma %>">

                <p class="t"><strong>Total </strong>MXN <%= df.format(suma)%></p>

                <button type="submit" name="accion" value="cobrar" class="btn btn_pagar">
                    Cobrar
                </button>
            </form>

        </section>
    </main>
    
</body>

</html>
