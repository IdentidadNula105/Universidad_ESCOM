<%-- 
    Document   : solicitudesCancelacion
    Created on : 31 dic 2025, 08:05:35
    Author     : ozopo
--%>
<%@page import="java.util.List"%>
<%@page import="Modelo.Cita"%>
<%@page import="ModeloDAO.CitaDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="shortcut icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <link rel="stylesheet" href="Estilos/solicitudesCancelacion.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@100..900&family=Lato:ital,wght@0,100;0,300;0,400;0,700;0,900;1,100;1,300;1,400;1,700;1,900&display=swap" rel="stylesheet">
    <script src="https://kit.fontawesome.com/6b79a2d9b1.js" crossorigin="anonymous"></script>
    <title>Solicitudes de Cancelación</title>
    <script src="js/paginator.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>

<body>
    <%
        HttpSession sesion = request.getSession();
        if (sesion.getAttribute("nivel") == null || !sesion.getAttribute("nivel").equals("1")) {
            response.sendRedirect("index.jsp");
            return;
        }
    %>

    <%
        String msgRecep = (String) request.getAttribute("msgRecep");
        if (msgRecep != null) {
    %>
        <script>
            Swal.fire({
                title: '¡Proceso Completado!',
                text: '<%= msgRecep %>',
                icon: 'success',
                confirmButtonText: 'Entendido',
                confirmButtonColor: '#4CAF50' // Verde bonito
            });
        </script>
    <%
        }
    %>

    <main class="main">
        <div class="up">
            <h3>Solicitudes de cancelación</h3>
            <input class="search" type="search" placeholder="Buscar por nombre del doctor...">
        </div>
        <table class="content" id="miTabla">
            <ul class="title2">
                <li class="header-nombre">Nombre del Doctor</li>
                <li class="header-esp header-curp">Nombre del paciente</li>
                <li class="header-consul">Fecha de la cita</li>
                <li class="header-acciones">Acciones</li>
            </ul>

            <%
                CitaDAO dao = new CitaDAO();
                List<Cita> lista = dao.listarSolicitudesCancelacion();
                
                if(lista.isEmpty()){
            %>
                <div style="padding: 20px; text-align: center; color: gray;">No hay solicitudes pendientes.</div>
            <%
                }
                for (Cita c : lista) {
            %>
            <tr class="row-info2">
                <td class="nombre">
                    <%= c.getNombreCompletoDoctor() %>
                </td>
                <td class="esp">
                    <%= c.getNombreCompletoPaciente() %>
                </td>
                <td class="consul">
                    <%= c.getFecha_cita() %>
                </td>
                <td>
                    <form action="Controlador" method="POST" style="display:inline;">
                        <input type="hidden" name="accion" value="GestionarCancelacion">
                        <input type="hidden" name="folio" value="<%= c.getFolio_cita() %>">
                        <button class="mirar" type="submit" style="cursor: pointer; padding: 8px 15px; width: auto;">
                            Confirmar Cancelación
                        </button>
                    </form>
                </td>
            </tr>
            <% 
                } 
            %>
        </table>

        <div id="box"></div>

        <script>
            const paginatorConfig = {
                table: document.getElementById("miTabla"),
                box: document.getElementById("box"),
                rows_per_page: 6,
                page: 1,
                disable: false
            };

            paginator(paginatorConfig);
        </script>

        <div class="section-options">
            <a href="indRecepcionista.jsp" class="btn-back">Atrás</a>
        </div>
    </main>

    <script>
        function filterRows() {
            const input = document.querySelector(".search");
            const filter = input.value.trim().toUpperCase();
            const rows = document.querySelectorAll("#miTabla .row-info2");

            let visibles = 0;

            rows.forEach(row => {
                const nombre = row.querySelector(".nombre").textContent.toUpperCase();

                if (nombre.includes(filter)) {
                    row.style.display = "";
                    visibles++;
                } else {
                    row.style.display = "none";
                }
            });
            if (filter.length === 0) {
                paginatorConfig.page = 1;
                paginator(paginatorConfig);
            }
        }

        document.querySelector(".search").addEventListener("input", filterRows);
    </script>

    <script>
        const toggle = document.querySelector(".toggle");

        if (toggle) {
            const sidebar = document.querySelector(".sidebar");
            const spantitle = document.querySelector(".span-title");
            const span = document.querySelector(".span");
            const span1 = document.querySelector(".span1");
            const span2 = document.querySelector(".span2");
            const span3 = document.querySelector(".span3");
            const span4 = document.querySelector(".span4");
            const span5 = document.querySelector(".span5");

            let abierto = false;

            toggle.addEventListener("click", () => {
                sidebar.classList.toggle("sidebar_open");

                if (abierto) {
                    spantitle.classList.toggle("span_open");
                    span.classList.toggle("span_open");
                    span1.classList.toggle("span_open");
                    span2.classList.toggle("span_open");
                    span3.classList.toggle("span_open");
                    span4.classList.toggle("span_open");
                    span5.classList.toggle("span_open");
                } else {
                    setTimeout(function () {
                        spantitle.classList.toggle("span_open");
                        span.classList.toggle("span_open");
                        span1.classList.toggle("span_open");
                        span2.classList.toggle("span_open");
                        span3.classList.toggle("span_open");
                        span4.classList.toggle("span_open");
                        span5.classList.toggle("span_open");
                    }, 184);
                }
                abierto = !abierto;
            });
        }
    </script>

    <script>
        window.addEventListener('scroll', function () {
            const sidebar = document.querySelector('.sidebar');
            if (sidebar) {
                const scrollPosition = window.scrollY;
                sidebar.style.top = scrollPosition + 'px';
            }
        });
    </script>

</body>
</html>