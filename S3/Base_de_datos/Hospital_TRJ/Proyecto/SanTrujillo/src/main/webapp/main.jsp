<%-- 
    Document   : main
    Created on : 13 nov 2025, 20:37:24
    Author     : ozopo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inicio de sesion</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />
    <link rel="stylesheet" href="Estilos/main.css">
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@100..900&family=Lato:ital,wght@0,100;0,300;0,400;0,700;0,900;1,100;1,300;1,400;1,700;1,900&display=swap"
        rel="stylesheet">
    <script src="https://kit.fontawesome.com/6b79a2d9b1.js" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    
<body>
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
    <header>
        <nav class="contenedor-header animate__animated animate__fadeInDown">
            <div class="logo"><a href="index.jsp"><img src="TrujilloHospital/TrujiCara-removebg-preview.png" alt="Logo"></a></div>
            <button class="nav-toggle" aria-label="Abrir menú">
                <i class="fa-solid fa-bars"></i>
            </button>
            <div class="enlaces ">
                <a href="index.jsp">Inicio</a>
                <a href="acerca.jsp">Sobre nosotros</a>
            </div>
        </nav>
    </header>
    
    <main id="main">
        <section id="formcontainer" class="form-container ">
            <div id="formulario-login" class="formulario-login ">
                <h2>Inicia sesión</h2>
                <p>Ingresa tus credenciales para iniciar sesión</p>
    
                <form action="Controlador" method="POST">
                    <div class="div-correo">
                        <label for="correo">Correo</label>
                        <input class="correo input" type="email" name="email" placeholder="Ej. juan@gmail.com"
                            required="required" minlength="5" maxlength="100">
                    </div>
                    <div class="contra">
                        <label for="correo">Contraseña</label>
                        <input class="password input" type="password" name="password" placeholder="Ej. Juan123!"
                            required="required" minlength="5" maxlength="8">
                    </div>
    
                    <div class="btns">
                        <input class="btn_login" type="submit" name="accion" value="Iniciar Sesión">
                        <a href="registrarse1.jsp" class="btn btn_reg" id="signUp">Regístrate</a>
                    </div>
                </form>
            </div>
    
            
            </div>
        </section>
        <section id="ilustracion" class="ilustracion ">
            <img class="bg" src="IMG/Background3.webp" alt="">
            <img id="img-login" class="img-login" src="IMG/log2.webp" alt="Imagen decorativa">
            <img id="img-reg" class="img-reg " src="IMG/crea1.webp" alt="Imagen decorativa">
        </section>
    </main>
    <script src="js/alerta.js"></script>
</body>
</html>
