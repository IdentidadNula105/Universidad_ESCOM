<%-- 
    Document   : agendar2-3
    Created on : 17 nov 2025, 17:21:18
    Author     : ozopo
--%>

<%@page import="java.util.Iterator"%>
<%@page import="Modelo.Usuario"%>
<%@page import="java.util.List"%>
<%@page import="ModeloDAO.UsuarioDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agendar Cita</title>
    <link rel="stylesheet" href="Estilos/agendar2.css">
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <link rel="stylesheet" href="https://code.jquery.com/ui/1.13.2/themes/base/jquery-ui.css">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://code.jquery.com/ui/1.13.2/jquery-ui.min.js"></script>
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
        UsuarioDAO dao = new UsuarioDAO();
        List<Usuario> listausu = dao.HorarioDoctor((int)request.getAttribute("id_doc"));
        Iterator<Usuario> iterador = listausu.iterator();
        Usuario usu = null;
    %>
    <main class="main">
        <section class="decoration">
            <img src="IMG/doc-pc.svg" alt="Imagen decorativa">
        </section>

        <section class="container">
            <div class="up">
                <h3>Agendar Cita (3/5)</h3>
            </div>

            <form id="formAgendar" class="formcontainer" action="Controlador" method="post">
                <div>
                    <input type="hidden" name="id_doc" value="<%=(int)request.getAttribute("id_doc")%>">
                    <label for="nombre">Fecha</label>
                    <input id="fecha3" readonly class="text-input" style="cursor:pointer" placeholder="Selecciona fecha" name="fecha" required>
                </div>

                <div class="section-options">
                    <a href="agendar.jsp" class="btn-back">Atrás</a>
                    <button type="submit" name="accion" class="btn_login" value="agendar2">Continuar</button>
                </div>
            </form>
        </section>
    </main>

    <script>
        // --- DIAS PERMITIDOS (ejemplo estático; en JSP reemplaza por tu lista del servidor) ---
        const diasPermitidos = [];
        <%
            while (iterador.hasNext()) {
                usu = iterador.next();
        %>
            diasPermitidos.push("<%=usu.getDia()%>");
        <% } %>
        const nombreADia = { "domingo": 0, "lunes": 1, "martes": 2, "miércoles": 3, "jueves": 4, "viernes": 5, "sábado": 6 };
        const permitidos = diasPermitidos.map(d => nombreADia[d]).filter(x => x !== undefined); 

        // --- CALCULAR minDate (48 horas desde ahora) y maxDate (3 meses desde ahora) ---
        const ahora = new Date();

        // minDateRaw = ahora + 48 horas
        const minDateRaw = new Date(ahora.getTime() + 48 * 60 * 60 * 1000);

        // Llevar a fecha "00:00" (solo día) para comparación sencilla en beforeShowDay:
        const minDate = new Date(minDateRaw.getFullYear(), minDateRaw.getMonth(), minDateRaw.getDate());

        // maxDateRaw = ahora + 3 meses
        const maxDateRaw = new Date(ahora);
        maxDateRaw.setMonth(maxDateRaw.getMonth() + 3);
        // Si al sumar meses se pasó al siguiente día por distinta longitud, normalizamos:
        const maxDate = new Date(maxDateRaw.getFullYear(), maxDateRaw.getMonth(), maxDateRaw.getDate());

        // --- Inicializar datepicker ---
        $("#fecha3").datepicker({
            dateFormat: "yy-mm-dd",
            // Establecemos minDate y maxDate para que el control los respete automáticamente
            minDate: minDate,
            maxDate: maxDate,
            beforeShowDay: function (date) {
                // Normalizamos la fecha (sin hora)
                const d = new Date(date.getFullYear(), date.getMonth(), date.getDate());

                // 1) Si está fuera del rango min/max -> deshabilitado
                if (d < minDate || d > maxDate) {
                    return [false, "ui-state-disabled", "No disponible"];
                }

                // 2) Si el weekday no está permitido -> deshabilitado
                const weekday = date.getDay(); // 0=Dom,1=Lun,...6=Sab
                const okWeekday = permitidos.indexOf(weekday) !== -1;
                if (!okWeekday) {
                    return [false, "ui-state-disabled", "No disponible"];
                }

                // 3) Si pasó ambas comprobaciones -> habilitado
                return [true, "", ""];
            }
        });

        // Opcional: evitar escritura manual y forzar uso de calendario
        $("#fecha3").on("keydown paste", function (e) { e.preventDefault(); });
    </script>
</body>

</html>
