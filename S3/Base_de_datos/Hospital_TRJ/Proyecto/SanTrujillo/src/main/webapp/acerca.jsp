<%-- 
    Document   : acerca
    Created on : 13 nov 2025, 20:30:33
    Author     : ozopo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <head>
        <meta charset="UTF-8"> 
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Sobre nosotros</title>
        <link rel="stylesheet" href="Estilos/acerca.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />
        <link
            href="https://fonts.googleapis.com/css2?family=Inter:wght@100..900&family=Lato:ital,wght@0,100;0,300;0,400;0,700;0,900;1,100;1,300;1,400;1,700;1,900&display=swap"
            rel="stylesheet">
        <script src="https://kit.fontawesome.com/6b79a2d9b1.js" crossorigin="anonymous"></script>
        <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
</head>
<body>

    <header>
        <nav class="contenedor-header animate__animated animate__fadeInDown">
            <div class="logo"><a href="index.jsp"><img src="TrujilloHospital/TrujiCara-removebg-preview.png" alt="Logo"></a></div>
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
                <a href="main.jsp" class="btn btn_reg">Registrarse</a>
                <a href="main.jsp" class="btn btn_login">Iniciar sesión</a>
            </div>
        </nav>
    </header>

    <main class="main">

        <h1 class="animate__animated animate__fadeInUp">Sobre nosotros</h1>

        <section class="section mision animate__animated animate__fadeInUp">
            <div class="izq">
                <h2>Misión</h2>
                <p>Nos encargamos de crear soluciones de software innovadoras que no solo transforman la manera en que
                    las personas viven, trabajan y se relacionan con el mundo, sino que también generen un impacto
                    positivo en sus vidas.</p>
            </div>
            <div class="der">
                <img src="IMG/20943892-_1_.webp" alt="Imagen Freepik">
            </div>
        </section>

        <section class="section vision animate__animated animate__fadeInUp">
            <div class="izq">
                <img src="IMG/telescopio-removebg-preview-_1_.webp" alt="Imagen Freepik">
            </div>
            <div class="der">
                <h2>Visión</h2>
                <p>Ser reconocidos Nacionalmente como un referente en el mundo del desarrollo de software, destacando
                    por nuestra capacidad para idear y ofrecer soluciones que redefinen los estándares de la industria.
                    <br>
                    <br>
                    Visualizamos un futuro donde nuestras innovaciones inspiran el cambio, generan impacto positivo y
                    elevan la experiencia digital a nuevos niveles.
                </p>
            </div>
        </section>

        <section class="section valores">
            <h2 class="animate__animated animate__fadeInUp">Valores</h2>
            <div class="container animate__animated animate__fadeInUp">
                <article class="cuadro claro">
                    <h3>Integridad</h3>
                    <p>Nos mostramos optimistas al enfrentar problemas de que requieran el uso total de nuestra
                        atención, mostrando una actitud responsable e íntegra.</p>
                </article>
                <article class="cuadro fuerte">
                    <h3>Respeto</h3>
                    <p>Buscamos que cada uno de nuestros clientes se sienta cómodo y respaldado por el equipo de
                        trabajo, con el fin de dejar una buena impresión.</p>
                </article>
                <article class="cuadro fuerte">
                    <h3>Innovación</h3>
                    <p>La empresa desea que sus trabajadores muestren su interés por la resolución de las problemáticas,
                        es necesario confiar y creer en el equipo de desarrollo para lograr un crecimiento mutuo.</p>
                </article>
                <article class="cuadro claro">
                    <h3>Creatividad</h3>
                    <p>Promover la innovación y la originalidad en nuestros trabajadores en dar soluciones tecnológicas.
                    </p>
                </article>
            </div>
        </section>


    </main>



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

    <script>
        const toggle = document.querySelector(".nav-toggle");
        const enlaces = document.querySelector(".enlaces");


        toggle.addEventListener("click", () => {
            enlaces.classList.toggle("enlaces_visible");
        });
    </script>
</body>
</html>
