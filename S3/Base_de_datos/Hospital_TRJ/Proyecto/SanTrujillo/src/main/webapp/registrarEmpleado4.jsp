<%@page import="java.sql.Date"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!doctype html>
<html lang="es">

<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1.0" />
    <title>Registrar empleado</title>
    <link rel="stylesheet" href="Estilos/registrarEmpleado4-2.css">
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script src="js/alerta.js"></script>
    <style>
        /* Estilos básicos para asegurar visibilidad de los elementos dinámicos */
        .day-panel {
            border: 1px solid #ccc;
            padding: 10px;
            margin-top: 10px;
            border-radius: 8px;
            background-color: #f9f9f9;
        }
        .interval {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 5px;
        }
        .error {
            color: #b00;
            font-weight: bold;
            margin-top: 5px;
        }
        .btn-action {
            padding: 2px 8px;
            cursor: pointer;
        }
    </style>
</head>

<body>
    <%
    HttpSession sesion = request.getSession();
    if (sesion.getAttribute("nivel") != "1") {
        response.sendRedirect("index.jsp");
        return;
    }
    %>
    <main class="main">
        <section class="container">
            <img class="trujifoto" src="TrujilloHospital/TrujiCara-removebg-preview.png" alt="">
            
            <form class="formcontainer" action="Controlador" method="post" id="formulario">
            <input type="hidden" name="pnom" value="<%=request.getAttribute("pnom")%>">
            <input type="hidden" name="snom" value="<%=request.getAttribute("snom")%>">
            <input type="hidden" name="pape" value="<%=request.getAttribute("pape")%>">
            <input type="hidden" name="sape" value="<%=request.getAttribute("sape")%>">
            <input type="hidden" name="curp" value="<%=request.getAttribute("curp")%>">
            <input type="hidden" name="etc" value="<%=(int)request.getAttribute("etc")%>">
            <input type="hidden" name="fchn" value="<%=(Date)request.getAttribute("fchn")%>">
            <input type="hidden" name="tel" value="<%=request.getAttribute("tel")%>">
            <input type="hidden" name="sex" value="<%=(int)request.getAttribute("sex")%>">
            <input type="hidden" name="pais" value="<%=request.getAttribute("pais")%>">
            <input type="hidden" name="est" value="<%=request.getAttribute("est")%>">
            <input type="hidden" name="mun" value="<%=request.getAttribute("mun")%>">
            <input type="hidden" name="col" value="<%=request.getAttribute("col")%>">
            <input type="hidden" name="cp" value="<%=request.getAttribute("cp")%>">
            <input type="hidden" name="calle" value="<%=request.getAttribute("calle")%>">
            <input type="hidden" name="ni" value="<%=request.getAttribute("ni")%>">
            <input type="hidden" name="ne" value="<%=request.getAttribute("ne")%>">
            <div class="up">
                <h3>Horarios</h3>
                <p class="small">1) Selecciona los días que trabajará el empleado. Son mínimo 3 dias y maximo 6 dias de trabajo.</p>
                <strong>Selecciona los días:</strong>
                <div class="days" id="daysContainer" style="margin: 10px 0;">
                    <input name="Dia" value="0" type="checkbox" checked="checked" />Lunes

                    <input name="Dia" value="1" type="checkbox" checked="checked" />Martes

                    <input name="Dia" value="2" type="checkbox" checked="checked" />Miercoles

                    <input name="Dia" value="3" type="checkbox" checked="checked" />Jueves

                    <input name="Dia" value="4" type="checkbox" checked="checked" />Viernes

                    <input name="Dia" value="5" type="checkbox" />Sabado

                    <input name="Dia" value="6" type="checkbox" />Domingo
                </div>
            </div>

            <div id="panelsContainer">
            </div>

            <span id="result" class="result">
            </span>

            <div class="section-options" style="margin-top:14px;">
                <a href="registrarEmpleado1.jsp" class="btn-back">Atrás</a>
                <button type="submit" name="accion" class="btn" value="Registrar4">Continuar</button>
            </div>
            </form>
        </section>
    </main>
    <script>
        document.addEventListener("DOMContentLoaded", function() {
        // Seleccionamos el formulario por su clase
        const formulario = document.getElementById('formulario');

        formulario.addEventListener('submit', function(event) {
            // Obtenemos todos los checkboxes con el nombre "Dia" que estén marcados
            const seleccionados = document.querySelectorAll('input[name="Dia"]:checked');
            const total = seleccionados.length;

            // Aplicamos la lógica de validación
            if (total < 3 || total > 6) {
                // Cancelamos el envío del formulario
                event.preventDefault();
                Swal.fire({
                    tittle: "Error",
                    text: "Error: Debes seleccionar entre 3 y 6 días. Actualmente tienes "+total+" seleccionados.",
                    icon: "error",
                    confirmButtonColor: '#d33',
                    confirmButtonText: "Ok"
                });
            }
        });
    });
    </script>
</body>

</html>