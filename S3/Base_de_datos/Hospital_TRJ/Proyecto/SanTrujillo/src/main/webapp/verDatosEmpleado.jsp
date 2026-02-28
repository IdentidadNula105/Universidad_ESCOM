<%-- 
    Document   : verDatosEmpleado
    Created on : 30 dic 2025, 05:17:37
    Author     : ozopo
--%>

<%@page import="java.sql.Date"%>
<%@page import="Modelo.Doctor"%>
<%@page import="ModeloDAO.DoctorDAO"%>
<%@page import="Modelo.Domicilio"%>
<%@page import="Modelo.Empleado"%>
<%@page import="java.util.ArrayList"%>
<%@page import="ModeloDAO.EmpleadoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Datos del empleado</title>
    <link rel="stylesheet" href="Estilos/verDatosEmpleado2.css">
    <link rel="shortcout icon" href="TrujilloHospital/TrujiCara-removebg-preview.png">
    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@100..900&family=Lato:ital,wght@0,100;0,300;0,400;0,700;0,900;1,100;1,300;1,400;1,700;1,900&display=swap"
        rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script src="js/alerta.js"></script>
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
    String errormsg = (String)request.getAttribute("error");
    if (errormsg != null) {
    %>
    <script>
        Swal.fire({
            tittle: "Error",
            text: "<%=errormsg%>",
            icon: "error",
            confirmButtonColor: '#d33',
            confirmButtonText: "Ok"
	});
    </script>
    <% } %>
    <header>
        <a href="listaEmpleados.jsp">
            <img src="TrujilloHospital/icono-atras.svg" alt="Volver">
        </a>
        <h3>Volver</h3>
    </header>

    <main>
        <%
        EmpleadoDAO empdao = new EmpleadoDAO();
        ArrayList<Object> list = empdao.consultarEmpleado((int)request.getAttribute("idusu"));
        Empleado e = (Empleado)list.getLast();
        Domicilio d = (Domicilio)list.getFirst();
        %>
        <section class="container">
            <div class="izq">
                <div class="p1">
                    <p><strong>ID de Usuario: </strong><%= request.getAttribute("idusu") %></p>
                </div>
                <div class="p1">
                    <p><strong>Nombre: </strong><%= e.getNombre1()%></p>
                </div>
                <div class="p1">
                    <p><strong>CURP: </strong><%= e.getCurp() %></p>
                    <p><strong>Estado civil: </strong><%= e.getEtcString() %></p>
                    <p><strong>Fecha de nacimiento: </strong><%= e.getFechanaci() %></p>
                    <p><strong>Edad: </strong><%= e.getEdad() %></p>
                    <p><strong>Telefono: </strong><%= e.getTelef() %></p>
                    <p><strong>Sexo: </strong><%= e.getSexo()==0?"Femenino":"Masculino"%></p>
                </div>
                <div class="p1">
                    <p><strong>Pais: </strong><%= d.getPais() %></p>
                    <p><strong>Estado: </strong><%= d.getEstado() %></p>
                    <p><strong>Municipio: </strong><%= d.getMunicipio() %></p>
                    <p><strong>Colonia: </strong><%= d.getColonia() %></p>
                    <p><strong>C.P.: </strong><%= d.getCP() %></p>
                </div>
                <div class="p1">
                    <p><strong>Calle: </strong><%= d.getCalle() %></p>
                    <p><strong>Número exterior: </strong><%= d.getNe() %></p>
                    <p><strong>Número interior: </strong><%= d.getNi() %></p>
                </div>
                <div class="p1">
                    <p><strong>Horario: </strong></p>
                    <%
                    for(int i=0; i<e.getListdia().length; i++){
                    %>
                    <p><strong><%= e.getListdia()[i] %>: </strong> <%= e.getListhorini()[i] %> - <%= e.getListhorfin()[i] %></p>
                    <%
                    }
                    %>
                </div>
                <div class="p1">
                    <p><strong>RFC: </strong> <%= e.getRfc() %></p>
                    <p><strong>Fecha de contratación: </strong> <%= (Date)e.getFechcont() %></p>
                    <p><strong>NSS: </strong> <%= e.getNss() %></p>
                    <p><strong>Turno: </strong> <%= e.getTurno()==1?"Matutino":"Vespertino" %></p>
                    <p><strong>Salario: $</strong> <%= (double)e.getSalario() %></p>
                    <p><strong>Tipo de contrato: </strong> <%= e.getTpcont() %></p>
                </div>
                <div class="p1">
                    <p><strong>Puesto: </strong><%= e.getPuesto() %></p>
                </div>
               <%if(e.getIdpue() != 0){
                DoctorDAO docdao = new DoctorDAO();
                Doctor doc = docdao.consultarDoctor(e.getIdemp());
                %>
                <div class="p1">
                    <p><strong>Cédula: </strong><%= doc.getCed() %></p>
                    <p><strong>Institución: </strong><%= doc.getInst() %></p>
                    <p><strong>Especialidad: </strong><%= doc.getEsp() %></p>
                    <p><strong>Consultorio: </strong><%= doc.getCons() %></p>
                </div>
                <%}%>
                <div class="p3">
                    <p><strong>Correo: </strong><%= e.getEmail() %></p>
                </div>
                <hr class="linea">
            </div>
            <%
            if((int)request.getAttribute("idusu") == (int)sesion.getAttribute("id")){
            %>
            <div class="p3">
                <p><strong class="antidown">NO TE PUEDES DAR DE BAJA A TI MISMO</strong></p>
            </div>
            <%} else {%>
            <form class="formcontainer" action="Controlador" method="post">
                <input type="hidden" name="idemp" value="<%=e.getIdemp()%>">
                <input type="hidden" name="idusu" value="<%=request.getAttribute("idusu")%>">
                <input type="hidden" name="idpue" value="<%=e.getIdpue() %>">
                <div class="der">
                    <button type="submit" name="accion" class="btn btn_pagar" value="DarBajaEmpleado">Dar de baja</button>
                </div>
            </form>
            <%}%>
        </section>
    </main>

</body>

</html>
