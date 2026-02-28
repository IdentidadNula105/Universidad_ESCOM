<%-- 
    Document   : index
    Created on : 13 nov 2025, 20:30:17
    Author     : ozopo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>San Trujillo</title>
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <link rel="stylesheet" href="Estilos/index.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />
    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@100..900&family=Lato:ital,wght@0,100;0,300;0,400;0,700;0,900;1,100;1,300;1,400;1,700;1,900&display=swap"
        rel="stylesheet">
    <script src="https://kit.fontawesome.com/6b79a2d9b1.js" crossorigin="anonymous"></script>
</head>

<body>
    <%
        HttpSession sesion = request.getSession();
        if (sesion.getAttribute("nivel") == "3") {
            response.sendRedirect("indPaciente.jsp");
            return;
        }
    %>
    <header>
        <nav class="contenedor-header animate__animated animate__fadeInDown">
            <div class="logo"><img src="TrujilloHospital/TrujiCara-removebg-preview.png" alt="Logo"></div>
            <button class="nav-toggle" aria-label="Abrir menú">
                <i class="fa-solid fa-bars"></i>
            </button>
            <div class="enlaces ">
                <a href="index.jsp">Inicio</a>
                <a href="acerca.jsp">Sobre nosotros</a>
                <a href="#footer">Contacto</a>
                <a href="main.jsp" class="oculto">Iniciar sesión <span class="icon-login"><i
                            class="fa-solid fa-right-to-bracket icon_login"></i></span></a>
            </div>
            <div class="botones">
                <a href="registrarse1.jsp" class="btn btn_reg">Registrarse</a>
                <a href="main.jsp" class="btn btn_login">Iniciar sesión</a>
            </div>
        </nav>
    </header>

    <main class="main">
        <div class="portada">
            <div class="texto-principal animate__animated animate__fadeInUp">
                <h3>Solicita rápidamente tu cita</h3>
                <p>Cuidamos el recurso más importante del mundo, la salud.</p>
                <div class="deco-boton">
                    <a href="main.jsp" class="btn btn_iniciar_ahora">Empieza ahora</a>
                    <span></span>
                </div>
            </div>
            <img class="ilustracion animate__animated animate__fadeInUp" src="TrujilloHospital/upscalemedia-transformed.png"
                alt="Imagen ilustrativa">
        </div>
        <img class="deco" src="IMG/Decoration1_bottom_left.svg">
    </main>

    <section class="acerca">
        <div class="acerca-container animate__animated animate__fadeInUp">
            <h2>Acerca del sistema</h2>
            <p>Nuestro sistema de citas médicas es una solución integral que transforma
                la forma en que los pacientes y los proveedores de atención médica
                interactúan.</p>
            <div class="info-container">
                <div class="info-card">
                    <h3>Programación de citas sencilla</h3>
                    <p>Reserve citas médicas con solo unos pocos clics, ahorrándole
                        tiempo y molestias.</p>
                </div>
                <div class="info-card">
                    <h3>Clínicas orientadas a especialidades</h3>
                    <p>Encuentre doctores que se especialicen en sus necesidades médicas
                        específicas para recibir atención personalizada.</p>
                </div>
                <div class="info-card">
                    <h3>Registros completos de pacientes</h3>
                    <p>Acceda y actualice los registros médicos de los pacientes de
                        forma segura, garantizando información precisa y actualizada.
                    </p>
                </div>
                <div class="info-card">
                    <h3>Gestión eficiente de recetas</h3>
                    <p>Cree y administre recetas médicas sin problemas, agilizando el
                        proceso de tratamiento.</p>
                </div>
            </div>
        </div>
    </section>


    <section class="acordeon">
        <h2>Preguntas frecuentes</h2>

        <details name="info">
            <summary>¿Cómo pueden los médicos acceder a los registros del paciente?
            </summary>
            <p>Los médicos pueden acceder a los registros médicos de los pacientes a
                través del área dedicada proporcionada en el sistema. Deberán iniciar
                sesión con sus credenciales y navegar hasta el perfil del paciente para
                ver y modificar los registros médicos.</p>
        </details>
        <details name="info">
            <summary>¿Qué información pueden modificar los médicos en los registros del
                paciente?</summary>
            <p>Los médicos pueden modificar varios aspectos del historial médico del
                paciente, incluida la actualización del diagnóstico, la prescripción de
                medicamentos y la actualización de los planes de tratamiento. Tienen
                control total sobre la información médica del paciente para garantizar
                registros precisos y actualizados.</p>
        </details>
        <details name="info">
            <summary>¿Es segura la modificación de registros clínicas?</summary>
            <p>Sí, el sistema garantiza la seguridad y privacidad de los registros
                médicos del paciente. Sólo los médicos autorizados con credenciales
                válidas pueden acceder y modificar los registros. El sistema emplea
                medidas de seguridad para proteger la confidencialidad e integridad de
                los datos.</p>
        </details>
        <details name="info">
            <summary>¿Pueden los médicos crear recetas médicas a través del sistema?
            </summary>
            <p>Sí, los médicos pueden crear recetas médicas para el tratamiento de
                pacientes a través del sistema. Pueden seleccionar los medicamentos
                apropiados, especificar instrucciones de dosificación y generar una
                receta que puede imprimirse o enviarse electrónicamente al paciente o a
                la farmacia.</p>
        </details>
        <details name="info">
            <summary>¿Qué especialidades soporta el sistema?</summary>
            <p>El sistema admite una amplia gama de especialidades médicas, ya que son
                registradas por una recepcionista.</p>
        </details>
    </section>


    <footer id="footer">
        <div class="footer-container">
            <div class="izquierda">
                <a href="#" class="logo">TRUJILLO</a>
                <div class="iconos">
                    <i class="fa-brands fa-youtube"></i>
                    <i class="fa-brands fa-facebook"></i>
                    <i class="fa-brands fa-instagram"></i>
                </div>
            </div>
            <div class="derecha">
                <div class="contacto-container">
                    <h3>Institución</h3>
                    <p>Instituto Politécnico Nacional</p>
                    <p>Escuela Superior de Cómputo</p>
                </div>
                <div class="informacion-container">
                    <h3>Información</h3>
                    <a href="acerca.jsp">
                        <p>Acerca</p>
                    </a>
                    <a href="acerca.jsp">
                        <p>Blog</p>
                    </a>
                    <a href="#>" <p>Créditos de imágenes</p></a>
                </div>
                <div class="empieza-container">
                    <h3>Empieza ahora</h3>
                    <a href="main.jsp">
                        <p>Empezar</p>
                    </a>
                </div>
                <div class="contacto-container">
                    <h3>Contacto</h3>
                    <p>equipo09bdipn@gmail.com</p>
                    <p>+52 56 1277 4840</p>
                    <p>+52 55 8765 4321</p>
                </div>
            </div>
        </div>
    </footer>
</body>

<script>
    const toggle = document.querySelector(".nav-toggle");
    const enlaces = document.querySelector(".enlaces");


    toggle.addEventListener("click", () => {
        enlaces.classList.toggle("enlaces_visible");
    });
</script>

</html>
