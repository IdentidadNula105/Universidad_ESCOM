<%-- 
    Document   : registrarReceta
    Created on : 28 dic 2025, 07:27:57
    Author     : ozopo
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <title>Nueva Receta</title>
    <link rel="stylesheet" href="Estilos/registrarReceta.css">
    <link rel="shortcut icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
</head>

<body>

    <main class="main">
        <section class="container">
            <h3>Nueva Receta Médica</h3>

            <form class="formcontainer" method="POST" action="Controlador">
                
                <input type="hidden" name="accion" value="GuardarReceta">
                
                <input type="hidden" name="txtFolioCita" value="<%= request.getAttribute("folioCita") != null ? request.getAttribute("folioCita") : request.getParameter("folio") %>">

                <div>
                    <label>Diagnóstico Médico</label>
                    <textarea class="text-input" name="txtDiagnostico" rows="4" required placeholder="Escriba el diagnóstico detallado del paciente..."></textarea>
                </div>

                <h3 class="h32">Tratamientos (Medicamentos)</h3>

                <div id="tratamientos">
                    <div class="tratamiento">
                        <div>
                            <label>Medicamento</label>
                            <input type="text" name="nombreMed[]" class="text-input" required placeholder="Ej. Paracetamol">
                        </div>
                        
                        <div>
                            <label>Frecuencia</label>
                            <input type="text" name="frecuencia[]" class="text-input" required placeholder="Ej. Cada 8 hrs">
                        </div>

                        <div>
                            <label>Indicación / Duración</label>
                            <input type="text" name="indicacion[]" class="text-input" placeholder="Ej. Tomar con alimentos">
                        </div>

                        <div>
                            <label>Vía de admin.</label>
                            <select name="via[]" class="text-input">
                                <option>Oral</option>
                                <option>Intravenosa</option>
                                <option>Intramuscular</option>
                                <option>Tópica</option>
                                <option>Oftálmica</option>
                            </select>
                        </div>
                        
                        </div>
                </div>

                <div class="seccion-botones">
                    <button class="agregar" type="button" onclick="agregarTratamiento()">
                        <strong>+</strong> Agregar otro medicamento
                    </button>

                    <br><br>
                    <div>
                        <a href="indDoctor.jsp" class="btn-back">Cancelar</a>
                        <button type="submit" class="btn_login">
                            FINALIZAR Y GUARDAR RECETA
                        </button>
                    </div>
                </div>

            </form>
        </section>
    </main>

    <script>
        function agregarTratamiento() {
            const contenedor = document.getElementById("tratamientos");
            
            const div = document.createElement("div");
            div.classList.add("tratamiento");
            div.style.marginTop = "15px";
            div.style.borderTop = "1px solid #ccc";
            div.style.paddingTop = "10px";

            div.innerHTML = `
                <div>
                    <label>Medicamento</label>
                    <input type="text" name="nombreMed[]" class="text-input" required>
                </div>
                <div>
                    <label>Frecuencia</label>
                    <input type="text" name="frecuencia[]" class="text-input" required>
                </div>
                <div>
                    <label>Indicación</label>
                    <input type="text" name="indicacion[]" class="text-input">
                </div>
                <div>
                    <label>Vía de admin.</label>
                    <select name="via[]" class="text-input">
                        <option>Oral</option>
                        <option>Intravenosa</option>
                        <option>Intramuscular</option>
                        <option>Tópica</option>
                    </select>
                </div>
                <button class="eliminar" type="button" onclick="eliminarTratamiento(this)" style="background:red; color:white; border:none; padding:5px; margin-top:5px; cursor:pointer;">
                    Eliminar este medicamento
                </button>
            `;

            contenedor.appendChild(div);
        }

        function eliminarTratamiento(btn) {
            btn.parentElement.remove();
        }
    </script>

</body>
</html>