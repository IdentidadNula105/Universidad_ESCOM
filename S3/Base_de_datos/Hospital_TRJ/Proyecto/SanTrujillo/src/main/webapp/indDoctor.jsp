<%-- 
    Document   : indDoctor
    Created on : 28 dic 2025, 05:06:42
    Author     : ozopo
--%>
<%@page import="Modelo.Usuario"%>
<%@page import="ModeloDAO.UsuarioDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Index Doctor</title>
    <link rel="stylesheet" href="Estilos/indDoctor.css">
    <script src="https://kit.webawesome.com/cca88c0dc4d347dc.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />
    <link rel="shortcut icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>

<body>
    <%
        HttpSession sesion = request.getSession();
        if (sesion.getAttribute("nivel") == null || !sesion.getAttribute("nivel").equals("2")) {
            response.sendRedirect("index.jsp");
            return;
        }
    %>
    
    <%
        String mensajeExito = (String) request.getAttribute("success");
        if (mensajeExito != null) {
    %>
        <script>
            Swal.fire({
                title: '¡Excelente!',
                text: '<%= mensajeExito %>',
                icon: 'success',
                confirmButtonText: 'Aceptar',
                confirmButtonColor: '#3085d6'
            });
        </script>
    <%
        }
        String mensajeError = (String) request.getAttribute("error");
        if (mensajeError != null) {
    %>
        <script>
            Swal.fire({
                title: 'Atención',
                text: '<%= mensajeError %>',
                icon: 'error',
                confirmButtonText: 'Entendido'
            });
        </script>
    <%
        }
    %>

    <main class="main">
        <header>
            <img id="icon-user" class="icon-user animate__animated animate__fadeInDown"
                src="TrujilloHospital/Genericavatar.svg" alt="Avatar">
            <%
                UsuarioDAO dao = new UsuarioDAO();
                int idUsuario = (int) sesion.getAttribute("id");
                Usuario us = dao.NombreUsuario(idUsuario);
            %>
            <span class="animate__animated animate__fadeInDown">
                <strong>Doctor</strong> 
                <% if(us != null) { %>
                    <%= us.getNombre1() %> 
                    <% if (us.getNombre2() != null) { %> <%= us.getNombre2() %> <% } %>
                    <%= us.getAppat() %> 
                    <% if (us.getApmat() != null) { %> <%= us.getApmat() %> <% } %>
                <% } else { %>
                    (Usuario Desconocido)
                <% } %>
            </span>
            
            <form class="menu_usuario" action="Controlador" id="menu" method="POST">
                <input name="accion" type="submit" value="Cerrar sesión">
            </form> 
        </header>

        <section class="btn-container">
            
            <a href="agendar1.jsp" class="btn btn1 animate__animated animate__fadeInUp">
                <img src="TrujilloHospital/Luz.svg" class="luz-bg">
                <figure>
                    <img src="TrujilloHospital/icono-agregar.svg" alt="Historiales">
                </figure>
                <p>Historiales Médicos</p>
            </a>

            <a href="citasAgendadasDoctor.jsp" class="btn btn2 animate__animated animate__fadeInUp">
                <img src="TrujilloHospital/Luz.svg" class="luz-bg">
                <figure>
                    <img src="TrujilloHospital/icono-libro.svg" alt="Citas">
                </figure>
                <p>Citas pendientes</p>
            </a>

            <a href="historialRecetas.jsp" class="btn btn3 animate__animated animate__fadeInUp">
                <img src="TrujilloHospital/Luz.svg" class="luz-bg">
                <figure>
                    <img src="TrujilloHospital/icono-doc.svg" alt="Recetas">
                </figure>
                <p>Mis Recetas Emitidas</p>
            </a>
            
        </section>
    </main>

    <script>
        const perfil = document.getElementById("icon-user");
        const menu = document.getElementById("menu");

        perfil.addEventListener("click", () => {
            menu.classList.toggle("mostrar");
        })
    </script>
</body>
</html>
