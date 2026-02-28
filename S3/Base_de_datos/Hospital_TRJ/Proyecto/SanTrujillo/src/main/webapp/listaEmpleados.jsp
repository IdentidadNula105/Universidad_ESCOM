<%-- 
    Document   : listaEmpleados
    Created on : 30 dic 2025, 04:49:21
    Author     : ozopo
--%>

<%@page import="java.util.ArrayList"%>
<%@page import="ModeloDAO.EmpleadoDAO"%>
<%@page import="Modelo.Empleado"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <link rel="stylesheet" href="Estilos/listas2.css">
    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@100..900&family=Lato:ital,wght@0,100;0,300;0,400;0,700;0,900;1,100;1,300;1,400;1,700;1,900&display=swap"
        rel="stylesheet">
    <script src="https://kit.fontawesome.com/6b79a2d9b1.js" crossorigin="anonymous"></script>
    <title>Lista de Pacientes</title>
    <script src="js/paginator.js"></script>
    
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
    String errormsg = (String)request.getAttribute("error");
    if (errormsg != null) {
    %>
    <script>
        Swal.fire({
            title: "Error",
	    text: "<%=errormsg%>",
            icon: "error",
            confirmButtonColor: '#d33',
            confirmButtonText: "Ok"
	});
    </script>
    <% } %>
    <%
    String confmsg = (String)request.getAttribute("conf");
    if (confmsg != null) {
    %>
    <script>
        Swal.fire({
            title: "Exito",
            text: "<%=confmsg%>",
            icon: "success",
            confirmButtonColor: '#4CAF50',
            confirmButtonText: "Ok"
	});
    </script>
    <% } %>
    <main class="main">
        <div class="up">
            <h3>Lista de Empleados</h3>
            <input class="search" type="search" placeholder="Buscar por nombre...">

        </div>
        <table class="content" id="miTabla">
            <ul class="title2">
                <li class="header-nombre">Nombre(s)</li>
                <li class="header-esp header-curp">Apellido(s)</li>
                <li class="header-consul">Edad</li>
                <li class="header-nombre">Sexo</li>
                <li class="header-esp header-curp">Fecha de contratacion</li>
                <li class="header-consul">Turno</li>
                <li class="header-nombre">Puesto</li>
                <li class="header-esp header-curp">Salario</li>
                <li class="header-acciones">Datos</li>
            </ul>
            <%
            EmpleadoDAO empdao = new EmpleadoDAO();
            ArrayList<Empleado> listemp = empdao.consultarEmpleados();
            if(listemp.size() != 0){
            for(Empleado e: listemp){
            %>
            <tr class="row-info2">
                <td class="nombre">
                    <%= e.getNombre1() %>
                </td>
                <td class="esp">
                    <%= e.getAppat()%>
                </td>
                <td class="consul">
                    <%= e.getEdad() %>
                </td>
                <td class="sexo">
                    <%= e.getSexo()==1?"Hombre":"Mujer" %>
                </td>
                <td class="esp">
                    <%= e.getFechcont()%>
                </td>
                <td class="consul">
                    <%= e.getTurno()==0?"Vespertino":"Matutino" %>
                </td>
                <td class="puesto">
                    <%= e.getPuesto() %>
                </td>
                <td class="esp">
                    $<%= (double)e.getSalario() %>
                </td>
                <td>
                    <a class="eliminar" href="#" data-usu="<%= e.getIdusu() %>">
                        <button class="mirar">Ver Datos</button>
                    </a>
                </td>
            </tr>
            <%
            }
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

        <a href="registrarEmpleado1.jsp" class="nuevo">
            +
        </a>
    </main>


    <script>
        document.addEventListener('DOMContentLoaded', function () {
            var enlacesEliminar = document.querySelectorAll('a.eliminar');

            // Iterar sobre cada enlace y agregar un evento de clic
            enlacesEliminar.forEach(function (enlace) {
                enlace.addEventListener('click', function (event) {
                    event.preventDefault(); // Prevenir el comportamiento predeterminado del enlace

                    // Obtener el valor de Usu desde el atributo de datos del enlace
                    var usu = this.getAttribute('data-usu');
                    
                    // Crear un formulario dinámicamente
                    var form = document.createElement('form');
                    form.setAttribute('method', 'post');
                    form.setAttribute('action', 'Controlador'); // Establecer la URL del servlet

                    // Crear un campo oculto para Usu y agregarlo al formulario
                    var usuInput = document.createElement('input');
                    usuInput.setAttribute('type', 'hidden');
                    usuInput.setAttribute('name', 'Usu');
                    usuInput.setAttribute('value', usu);
                    form.appendChild(usuInput);

                    var valorInput = document.createElement('input');
                    valorInput.setAttribute('type', 'hidden');
                    valorInput.setAttribute('name', 'accion');
                    valorInput.setAttribute('value', 'Expediente');
                    form.appendChild(valorInput);

                    // Agregar el formulario al cuerpo del documento y enviarlo
                    document.body.appendChild(form);
                    form.submit();
                });
            });
        });
    </script>
</body>

<script>
    // Función para filtrar las filas de la tabla basado en la búsqueda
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

    // 👉 SOLO si el input está vacío, volver a paginar
    if (filter.length === 0) {
        paginatorConfig.page = 1;
        paginator(paginatorConfig);
    }
}

    // Evento input
    document.querySelector(".search").addEventListener("input", filterRows);
</script>
<script>
    const toggle = document.querySelector(".toggle");
    const sidebar = document.querySelector(".sidebar");
    const spantitle = document.querySelector(".span-title");
    const span = document.querySelector(".span");
    const span1 = document.querySelector(".span1");
    const span2 = document.querySelector(".span2");
    const span3 = document.querySelector(".span3");
    const span4 = document.querySelector(".span4");
    const span5 = document.querySelector(".span5");

    var abierto = false;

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
        }
        else {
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

</script>

<script>
    window.addEventListener('scroll', function () {
        const sidebar = document.querySelector('.sidebar');
        const scrollPosition = window.scrollY;

        sidebar.style.top = scrollPosition + 'px';
    });

</script>
</html>
