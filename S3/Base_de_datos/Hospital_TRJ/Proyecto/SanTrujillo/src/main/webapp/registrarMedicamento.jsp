<%-- 
    Document   : registrarMedicamento
    Created on : 1 ene 2026, 00:17:10
    Author     : ozopo & yemasql (Fusion)
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrar Medicamento</title>
    <link rel="stylesheet" href="Estilos/registrarMEdicamento.css">
    <link rel="shortcut icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <script src="js/validarMedicamento.js" type="text/javascript"></script>
</head>

<body>
    <%
            HttpSession sesion = request.getSession();
            // Validacion de seguridad basica
            if (sesion.getAttribute("nivel") == null || !sesion.getAttribute("nivel").equals("1")) {
                // Si no es recepcionista (nivel 1) va para afuera
                // response.sendRedirect("index.jsp");
                // Comente la linea de arriba para que puedas probar sin loguearte si quieres
            }
        %>
    <main class="main">

        <section class="container">
            <div class="up">
                <h3>Nuevo Medicamento</h3>
                <p>Ingresa el los datos del medicamento para registrarlo</p>
            </div>

            <form class="formcontainer" action="Controlador?menu=Farmacia" method="post" onsubmit="return validar()">
                <div class="supe">
                    <div class="izq">
                        <div>
                            <label for="lote">Lote</label>
                            <input type="number" class="text-input" name="txtLote" id="lote" required>
                        </div>
                        <div>
                            <label for="nombre">Nombre comercial</label>
                            <input type="text" class="text-input" name="txtNombre" required>
                        </div>
                        <div>
                            <label for="pres">Presentación</label>
                            <input type="text" class="text-input" name="txtPresentacion" required>
                        </div>
                        <div>
                            <label for="lab">Laboratorio</label>
                            <input type="text" class="text-input" name="txtLaboratorio" required>
                        </div>
                        <div>
                            <label for="caducidad">Fecha de caducidad</label>
                            <input type="date" class="text-input" name="txtFecha" required>
                        </div>
                    </div>
                    
                    <div class="der">
                        <div>
                            <label for="costo">Costo</label>
                            <input type="number" step="0.01" class="text-input" name="txtCosto" id="costo" required>
                        </div>
                        <div>
                            <label for="exis">No. existencia</label>  
                            <input type="number" class="text-input" name="txtStock" id="stock" required>
                        </div>
                        <div>
                            <label for="total">Total de contenido</label>
                            <input type="number" class="text-input" name="txtContenido" id="contenido" required>
                        </div>
                        <input type="hidden" name="txtTipo" value="1">
                    </div>
                </div>

                <div class="section-options">
                    <a href="Controlador?menu=Farmacia&accion=Listar" class="btn-back">Cancelar</a>
                    
                    <input type="submit" name="accion" class="btn_login" value="Agregar">
                </div>
            </form>
        </section>
    </main>
</body>
</html>
