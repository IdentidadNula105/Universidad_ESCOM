<%-- 
    Document   : gestionConsultorios.jsp
    Created on : 30 dic 2025, 16:41:02
    Author     : vical
--%>
<%@page import="Modelo.Consultorio"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Consultorios</title>
    <link rel="stylesheet" href="Estilos/agendar1-1.css">
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <script src="https://kit.fontawesome.com/6b79a2d9b1.js" crossorigin="anonymous"></script>

    <style>
        .global-back-btn {
            position: absolute;
            top: 30px;     
            left: 30px;
            z-index: 1000;  
            
            display: flex;
            align-items: center;
            gap: 10px;
            
            text-decoration: none;
            color: #1565c0;     
            font-size: 1.6rem; 
            font-weight: 700;  
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            text-shadow: 0 2px 4px rgba(255,255,255, 0.5); 
            transition: transform 0.2s;
        }

        .global-back-btn:hover {
            transform: translateX(-5px);
            color: #0d47a1;
        }

        .container {
            max-width: 950px !important; 
            width: 95%;
            margin-top: 60px !important;
            height: 85vh; 
            display: flex;
            flex-direction: column;
            
            box-shadow: 0 10px 25px rgba(0,0,0,0.1); 
        }
        
        .form-centered {
            display: flex;
            flex-direction: column;
            align-items: center;
            margin-bottom: 10px;
            margin-top: 20px;
            width: 100%;
        }
        
        .inputs-row {
            display: flex;
            gap: 20px;
            justify-content: center;
            width: 100%;
            flex-wrap: wrap;
        }

        .input-group {
            width: 160px;
            text-align: center;
        }

        .input-group label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: 700;
            font-size: 0.9rem;
        }

        .btn-add {
            margin-top: 25px;
            height: 48px;
            background: linear-gradient(135deg, #4CAF50 0%, #43a047 100%);
            color: white;
            border: none;
            border-radius: 8px;
            padding: 0 50px;
            cursor: pointer;
            font-weight: bold;
            font-size: 1rem;
            box-shadow: 0 4px 10px rgba(76, 175, 80, 0.3);
            transition: all 0.3s ease;
        }
        .btn-add:hover { 
            transform: translateY(-3px); 
            box-shadow: 0 6px 15px rgba(76, 175, 80, 0.5);
        }

        .table-wrapper {
            background: white;
            border-radius: 12px;
            border: 1px solid #e0e0e0;
            flex-grow: 1;
            overflow-y: auto;
            margin-bottom: 20px;
            margin-top: 10px;
        }

        .table-wrapper::-webkit-scrollbar { width: 8px; }
        .table-wrapper::-webkit-scrollbar-track { background: #f5f5f5; }
        .table-wrapper::-webkit-scrollbar-thumb { background: #bdbdbd; border-radius: 10px; }

        table { width: 100%; border-collapse: collapse; }
        
        thead {
            position: sticky;
            top: 0;
            background: #f1f3f4;
            z-index: 5;
        }

        th {
            padding: 18px;
            text-align: center;
            font-size: 0.8rem;
            color: #666;
            text-transform: uppercase;
            font-weight: 800;
            letter-spacing: 0.5px;
        }

        td {
            padding: 15px;
            border-bottom: 1px solid #eee;
            color: #333;
            text-align: center;
            font-size: 0.95rem;
        }

        .badge {
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 700;
            text-transform: uppercase;
        }
        .badge-si { background-color: #e8f5e9; color: #2e7d32; }
        .badge-no { background-color: #ffebee; color: #c62828; }

    </style>
</head>

<body>
    <%
        HttpSession sesion = request.getSession();
        Object nivelObj = sesion.getAttribute("nivel");
        String nivelStr = String.valueOf(nivelObj);
        
        if (nivelObj == null || !nivelStr.equals("1")) {
            response.sendRedirect("main.jsp");
            return;
        }
    %>

    <a href="indRecepcionista.jsp" class="global-back-btn">
        <i class="fa-solid fa-chevron-left"></i> Gestión de Consultorios
    </a>

    <main class="main">
        <section class="decoration">
            <img src="IMG/consultorioImagen.png" alt="Imagen decorativa">
        </section>

        <section class="container">
            
            <form action="Controlador" method="POST" class="form-centered">
                <div class="inputs-row">
                    <div class="input-group">
                        <label>N° Consultorio</label>
                        <input type="number" name="txtNumero" class="text-input" placeholder="Ej. 1" required>
                    </div>
                    <div class="input-group">
                        <label>Piso</label>
                        <input type="number" name="txtPiso" class="text-input" placeholder="Ej. 1" required>
                    </div>
                    <div class="input-group">
                        <label>Edificio</label>
                        <input type="number" name="txtEdificio" class="text-input" placeholder="Ej. 1" required>
                    </div>
                </div>

                <button type="submit" name="accion" value="GuardarConsultorio" class="btn-add">
                    Agregar Consultorio
                </button>
            </form>

            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Consultorio</th>
                            <th>Ubicación</th>
                            <th>Estado</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Consultorio> lista = (List<Consultorio>) request.getAttribute("listaConsultorios");
                            if (lista != null && !lista.isEmpty()) {
                                for (Consultorio c : lista) {
                        %>
                        <tr>
                            <td style="color: #aaa; font-size: 0.8rem;">#<%= c.getId_cons()%></td>
                            <td style="font-weight: bold; font-size: 1.1rem;">
                                <%= c.getNo_consultorio()%>
                            </td>
                            <td>
                                Edificio <%= c.getNo_edificio()%> - Piso <%= c.getNo_piso()%>
                            </td>
                            <td>
                                <span class="badge <%= c.isDisponibilidad() ? "badge-si" : "badge-no"%>">
                                    <%= c.isDisponibilidad() ? "DISPONIBLE" : "OCUPADO"%>
                                </span>
                            </td>
                        </tr>
                        <%
                            }
                        } else {
                        %>
                        <tr>
                            <td colspan="4" style="text-align: center; padding: 50px; color: #999;">
                                <i class="fa-solid fa-notes-medical" style="font-size: 2rem; margin-bottom: 15px; display: block; opacity: 0.4;"></i>
                                No hay consultorios registrados.
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>

        </section>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <%
        // ALERTA DE ERROR
        String msgError = (String) request.getAttribute("error");
        if (msgError != null) {
    %>
    <script>
        Swal.fire({
            icon: 'error',
            title: '¡Ups!',
            text: '<%= msgError%>',
            confirmButtonColor: '#d33'
        });
    </script>
    <% } %>

    <%
        // ALERTA DE ÉXITO
        String msgSuccess = (String) request.getAttribute("success");
        if (msgSuccess != null) {
    %>
    <script>
        Swal.fire({
            icon: 'success',
            title: '¡Hecho!',
            text: '<%= msgSuccess%>',
            confirmButtonColor: '#4CAF50'
        });
    </script>
    <% }%>
</body>
</html>