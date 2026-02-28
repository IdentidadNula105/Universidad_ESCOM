<%-- 
    Document   : registrarEspecialidad

--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrar Especialidad</title>
    <link rel="stylesheet" href="Estilos/registrarEspecialidad.css">
    <link rel="shortcut icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">

    <style>
        body, .main {
            background-color: #e3f2fd !important;
            background-image: none !important;
        }
        .up h3, .up p {
            color: #0d47a1 !important;
        }

        /* Truco para poner el signo de $ pegado al input */
        .input-group {
            display: flex;
            align-items: center;
            border: 1px solid #ddd; /* El borde va en el grupo completo */
            border-radius: 8px;
            background: white;
            overflow: hidden;
        }
        
        .currency-symbol {
            background-color: #eee;
            color: #555;
            padding: 12px 15px;
            font-weight: bold;
            border-right: 1px solid #ddd;
        }

        /* Quitamos el borde al input para que parezca una sola pieza */
        .input-group input {
            border: none !important;
            width: 100%;
            outline: none;
            padding: 12px;
        }
        
        .input-group input:focus {
            outline: none;
        }
    </style>

    <script>
        function validarFormulario() {
            var nombre = document.getElementsByName("txtNombre")[0].value;
            var costo = document.getElementsByName("txtCosto")[0].value;

            // 1. Validar NOMBRE
            if (nombre.trim().length < 3) {
                alert("⚠️ Error: El nombre debe tener al menos 3 letras.");
                return false;
            }

            // 2. Validar COSTO (No puede ser 0, ni negativo)
            // Ramsés pidió: Si ingresan 0 pesos no se pueda.
            if (costo === "" || isNaN(costo) || parseFloat(costo) <= 0) {
                alert("⚠️ Error: El costo debe ser mayor a $0. No trabajamos gratis.");
                return false;
            }

            return true;
        }
    </script>
</head>

<body>
    <main class="main">
        <section class="decoration">
            <img src="IMG/doc-pc.svg" alt="Imagen decorativa">
        </section>

        <section class="container">
            <div class="up">
                <h3>Nueva Especialidad</h3>
                <p>Ingresa los datos de la especialidad para registrarla</p>
            </div>

            <form class="formcontainer" action="Controlador?menu=Especialidad&accion=Agregar" method="POST" onsubmit="return validarFormulario()">
                
                <div>
                    <label for="nombre">Nombre de la especialidad</label>
                    <input type="text" class="text-input" name="txtNombre" placeholder="Ej. Cardiología" required>
                </div>
                
                <div>
                    <label for="descripcion">Descripción</label>
                    <input type="text" class="text-input" name="txtDescripcion" placeholder="Ej. Tratamiento del corazón">
                </div>
                
                <div>
                    <label for="costo">Costo de Consulta</label>
                    <div class="input-group">
                        <span class="currency-symbol">$</span>
                        <input type="number" step="1" min="0" name="txtCosto" placeholder="800" required>
                    </div>
                </div>

                <div class="section-options">
                    <a href="Controlador?menu=Especialidad&accion=Listar" class="btn-back">Atrás</a>
                    
                    <button type="submit" class="btn_login" style="border:none; cursor:pointer;">
                        Registrar
                    </button>
                </div>
            </form>
        </section>
    </main>
</body>

</html>
