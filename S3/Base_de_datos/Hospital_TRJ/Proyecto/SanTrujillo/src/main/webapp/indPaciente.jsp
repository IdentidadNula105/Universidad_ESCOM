    <%@page import="ModeloDAO.CitaDAO"%>
<%-- 
        Document   : indPaciente
        Created on : 13 nov 2025, 20:32:57
        Author     : ozopo
    --%>

    <%@page import="Modelo.Usuario"%>
    <%@page import="ModeloDAO.UsuarioDAO"%>
    <%@page contentType="text/html" pageEncoding="UTF-8"%>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Index Paciente</title>
            <link rel="stylesheet" href="Estilos/indPaciente2.css">
            <script src="https://kit.webawesome.com/cca88c0dc4d347dc.js" crossorigin="anonymous"></script>
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />
            <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
            <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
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
            if ((String)request.getAttribute("success") != null) {
            %>
             <script>
            Swal.fire({
                title: "<%= (String)request.getAttribute("success") %>",
                text: "¡Ten un buen día!",
                icon: "success",
                confirmButtonText: "Ok"
            });
            </script>
            <%
            }
            %>


            <%
            if ((String)request.getAttribute("success_con_mensaje") != null) {
            %>
             <script>
            Swal.fire({
                title: "<%= (String)request.getAttribute("success_con_mensaje") %>",
                text: "<%= (String)request.getAttribute("mensaje") %>",
                icon: "success",
                confirmButtonText: "Ok"
            });
            </script>
            <%
            }
            %>

            <%
            if ((String)request.getAttribute("error") != null) {
            %>
             <script>
            Swal.fire({
                title: "Error",
                text: "<%= (String)request.getAttribute("error") %>",
                icon: "error",
                confirmButtonText: "Ok"
            });
            </script>
            <%
            }
            %>

            <main class="main">
                <header>
                    <img id="icon-user" class="icon-user animate_animated animate_fadeInDown" src="TrujilloHospital/Genericavatar.svg" alt="Avatar">
                    <%
                        UsuarioDAO dao = new UsuarioDAO();
                        Usuario us = dao.NombreUsuario((int)sesion.getAttribute("id"));
                    %>
                    <span class="animate_animated animate_fadeInDown"><%= us.getNombre1() %> <% if (us.getNombre2() != null) {%>
                        <%= us.getNombre2() %> <%}%>
                        <%= us.getAppat()%> <% if (us.getApmat()!= null) {%> <%= us.getApmat() %><%}%></span>
                    <form class="menu_usuario " action="Controlador" id="menu" method="POST">
                        <input name="accion" type="submit" value="Cerrar sesión">
                    </form> 
                </header>
                <section class="btn-container">
                    <a href="agendar.jsp" class="btn btn1 animate__animated animate__fadeInUp">
                        <img src="TrujilloHospital/Luz.svg">
                        <figure>
                            <img src="TrujilloHospital/icono-agregar.svg" alt="Agendar cita">
                        </figure>
                        <p>Agendar Cita</p>
                    </a>
                    <a href="citasPendientes.jsp" class="btn btn4 animate__animated animate__fadeInUp">
                        <img src="TrujilloHospital/Luz.svg">
                        <figure>
                            <img src="TrujilloHospital/icono-reloj.svg" alt="Citas Pendientes">
                        </figure>
                        <p>Citas Pendientes</p>
                    </a>
                    <a href="anonymous.jsp" class="btn btn3 animate__animated animate__fadeInUp">
                        <img src="TrujilloHospital/Luz.svg">
                        <figure>
                            <img src="TrujilloHospital/icono-doc.svg" alt="Recetas Médicas">
                        </figure>
                        <p>Recetas Médicas</p>
                    </a>
                    <a href="historialCitas.jsp" class="btn btn2 animate__animated animate__fadeInUp">
                        <img src="TrujilloHospital/Luz.svg">
                        <figure>
                            <img src="TrujilloHospital/icono-libro.svg" alt="Historial de citas">
                        </figure>
                        <p>Historial de Citas</p>
                    </a>
                </section>
            </main>

            <script>
                const perfil = document.getElementById("icon-user");
                const menu = document.getElementById("menu");

                perfil.addEventListener("click", () => {
                    menu.classList.toggle("mostrar");
                });
            </script>
        </body>

        </html>
