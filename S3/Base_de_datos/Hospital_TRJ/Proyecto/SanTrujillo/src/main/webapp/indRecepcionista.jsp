<%-- 
    Document   : indRecepcionista
    Created on : 28 dic 2025, 08:46:34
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
    <title>Index Recepcionista</title>
    <link rel="stylesheet" href="Estilos/indRecepcionista.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script src="https://kit.webawesome.com/cca88c0dc4d347dc.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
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
            if ((String)request.getAttribute("success2") != null) {
            %>
             <script>
            Swal.fire({
                title: "<%= (String)request.getAttribute("success2") %>",
                text: "¡Ten un buen día!",
                icon: "success",
                confirmButtonText: "Ok"
            });
            </script>
            <%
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
            <img id="icon-user" class="icon-user animate__animated animate__fadeInDown"
                src="TrujilloHospital/Genericavatar.svg" alt="Avatar">
            <%
                    UsuarioDAO dao = new UsuarioDAO();
                    Usuario us = dao.NombreUsuario((int)sesion.getAttribute("id"));
                %>
            <span class="animate__animated animate__fadeInDown"><strong>Recepcionista</strong>
            <%= us.getNombre1() %> <% if (us.getNombre2() != null) {%>
                    <%= us.getNombre2() %>
                    <%}%>
                    <%= us.getAppat()%> <% if (us.getApmat()!= null) {%> <%= us.getApmat() %><%}%>
            </span>
            <form class="menu_usuario " action="Controlador" id="menu" method="POST">
                <input name="accion" type="submit" value="Cerrar sesión">
            </form> 
        </header>
        <section class="btn-container">
            <a href="listaEmpleados.jsp" class="btn btn2 animate__animated animate__fadeInUp">
                <img src="TrujilloHospital/Luz.svg">
                <figure>
                    <img src="imgs2/UserNaranja.svg" alt="Historial de citas">
                </figure>
                <p>Empleados</p>
            </a>
            <a href="solicitudesCancelacion.jsp" class="btn btn3 animate__animated animate__fadeInUp">
                <img src="TrujilloHospital/Luz.svg">
                <figure>
                    <img src="imgs2/SolicitudesC.svg" alt="Recetas Médicas">
                </figure>
                <p>Solicitudes de cancelacion</p>
            </a>
            <a href="Controlador?accion=ListarCitasRecepcionista" class="btn btn4 animate__animated animate__fadeInUp">
                <img src="TrujilloHospital/Luz.svg">
                <figure>
                    <img src="TrujilloHospital/icono-reloj.svg" alt="Citas Pendientes">
                </figure>
                <p>Citas</p>
            </a>
            <a href="Controlador?menu=Especialidad&accion=Listar" class="btn btn1 animate__animated animate__fadeInUp">
                <img src="TrujilloHospital/Luz.svg">
                <figure>
                    <img src="imgs2/Especialidades.svg" alt="Especialidades">
                </figure>
                <p>Especialidades</p>
            </a>
            <a href="Controlador?accion=ListarConsultorios" class="btn btn2 animate__animated animate__fadeInUp">
                <img src="TrujilloHospital/Luz.svg">
                <figure>
                    <img src="imgs2/Consultorios.svg" alt="Consultorios">
                </figure>
                <p>Consultorios</p>
            </a>
            <a href="cobrarMedicamento.jsp" class="btn btn3 animate__animated animate__fadeInUp">
                <img src="TrujilloHospital/Luz.svg">
                <figure>
                    <img src="imgs2/Cobrar.svg" alt="Citas Pendientes">
                </figure>
                <p>Cobrar Medicamentos / Servicios</p>
            </a>
            <a href="Controlador?menu=Farmacia&accion=Listar" class="btn btn4 animate__animated animate__fadeInUp">
                <img src="TrujilloHospital/Luz.svg">
                <figure>
                    <img src="imgs2/Farmacia.svg" alt="Citas Pendientes">
                </figure>
                <p>Farmacia</p>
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