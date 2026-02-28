package Controlador;

import Modelo.Cita;
import Modelo.Consultorio;
import Modelo.Doctor;
import Modelo.Domicilio;
import Modelo.Empleado;
import Modelo.Especialidad;
import Modelo.Usuario;
import Modelo.Receta;
import Modelo.Tratamiento;
import ModeloDAO.RecetaDAO;
import ModeloDAO.CitaDAO;
import ModeloDAO.ConsultorioDAO;
import ModeloDAO.EspecialidadDAO;
import ModeloDAO.UsuarioDAO;
import Modelo.Medicamento;
import Modelo.Servicio;
import ModeloDAO.DoctorDAO;
import ModeloDAO.EmpleadoDAO;
import ModeloDAO.MedicamentoDAO;
import ModeloDAO.ServicioDAO;
import jakarta.jms.Session;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.Date;
import java.sql.Time;
import java.text.DecimalFormat;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.format.TextStyle;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;

/**
 *
 * @author ozopo
 */
@WebServlet(name = "Controlador", urlPatterns = {"/Controlador"})
public class Controlador extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet Controlador</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>bro se te olvido poner el method=post en el jsp</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        String menu = request.getParameter("menu");
        
        UsuarioDAO usudao = new UsuarioDAO();
        MedicamentoDAO meddao = new MedicamentoDAO();
        ServicioDAO serdao = new ServicioDAO();
        EspecialidadDAO espdao = new EspecialidadDAO();
        CitaDAO citadao = new CitaDAO();
        ConsultorioDAO consdao = new ConsultorioDAO();
        EmpleadoDAO empdao = new EmpleadoDAO();
        DoctorDAO docdao = new DoctorDAO();
        
        citadao.actualizarTodasCitas();
        citadao.actualizarTodasCitasNoAtendidas();
        
        HttpSession sesion = request.getSession();
        // --- BLOQUE NUEVO PARA ESPECIALIDADES ---
        
        if ("Especialidad".equals(menu)) {
            switch (accion) {
                case "Listar":
                    List lista = espdao.listar();
                    request.setAttribute("lista", lista);
                    request.getRequestDispatcher("listaEspecialidades.jsp").forward(request, response);
                    return; // Importante: return para que no siga ejecutando código de abajo

                case "Agregar":
                    String nombre = request.getParameter("txtNombre");
                    String desc = request.getParameter("txtDescripcion");
                    String costo = request.getParameter("txtCosto");
                    
                    Especialidad esp = new Especialidad();
                    esp.setNombre(nombre);
                    esp.setDescripcion(desc);
                    esp.setCosto(new java.math.BigDecimal(costo));
                    
                    espdao.agregar(esp);
                    request.getRequestDispatcher("Controlador?menu=Especialidad&accion=Listar").forward(request, response);
                    return;
            }
        }
        // --- FIN BLOQUE ESPECIALIDAD ---
        
        if ("Farmacia".equals(menu)) {
            switch (accion) {
                case "Listar":
                    List lista = meddao.listar();
                    request.setAttribute("lista", lista);
                    request.getRequestDispatcher("listaMedicamentos.jsp").forward(request, response);
                    return;

                case "Agregar":
                    // Recibimos datos del formulario
                    int lote = Integer.parseInt(request.getParameter("txtLote"));
                    String nombre = request.getParameter("txtNombre");
                    String presentacion = request.getParameter("txtPresentacion");
                    String lab = request.getParameter("txtLaboratorio");
                    // La fecha viene como String "2026-01-01", la convertimos a Date SQL
                    Date fecha = Date.valueOf(request.getParameter("txtFecha"));
                    double costo = Double.parseDouble(request.getParameter("txtCosto"));
                    int stock = Integer.parseInt(request.getParameter("txtStock"));
                    int total = Integer.parseInt(request.getParameter("txtContenido"));
                    // Ojo: Aquí recibimos el ID del tipo de medicamento
                    int id_tpm = Integer.parseInt(request.getParameter("txtTipo"));

                    // Creamos el objeto y guardamos
                    Medicamento m = new Medicamento(lote, nombre, presentacion, lab, fecha, costo, stock, total, id_tpm);
                    meddao.agregar(m);
                    
                    // Redirigimos a listar para ver el cambio
                    request.getRequestDispatcher("Controlador?menu=Farmacia&accion=Listar").forward(request, response);
                    return;
            }
        }
        // --- FIN BLOQUE FARMACIA ---
        
        switch (accion) {
            case "Iniciar Sesión" -> {
                String email = request.getParameter("email");
                String password = request.getParameter("password");
                Usuario usu = usudao.LoginUsuario(email, password);
                
                if (usu != null) {
                    sesion.setAttribute("id", usu.getIdusu());
                    sesion.setAttribute("userSesion", email);                    
                        switch (usu.getTipousu()) {
                            case 3: // Paciente
                                sesion.setAttribute("nivel", "3");
                                response.sendRedirect("indPaciente.jsp");
                                break;
                            case 1: // Recepcionista
                                if(empdao.VerEmpOperativo(usu.getIdusu())){
                                    sesion.setAttribute("nivel", "1");
                                    sesion.setAttribute("id", usu.getIdusu());
                                    sesion.setAttribute("userSesion", email);
                                    response.sendRedirect("indRecepcionista.jsp");
                                } else {
                                    System.out.println("Empleado dado de baja" + usu.getIdusu());
                                    request.setAttribute("error", "Empleado dado de baja");
                                    request.getRequestDispatcher("main.jsp").forward(request, response);
                                }
                                break;
                            case 2: // Doctor
                                if(empdao.VerEmpOperativo(usu.getIdusu())){
                                    sesion.setAttribute("nivel", "2");
                                    sesion.setAttribute("id", usu.getIdusu());
                                    sesion.setAttribute("userSesion", email);
                                    response.sendRedirect("indDoctor.jsp");
                                } else {
                                    System.out.println("Empleado dado de baja" + usu.getIdusu());
                                    request.setAttribute("error", "Empleado dado de baja");
                                    request.getRequestDispatcher("main.jsp").forward(request, response);
                                }
                                break;
                            default:
                                System.out.println("Rol no autorizado o desconocido: " + usu.getTipousu());
                                request.setAttribute("error", "No tienes permisos para acceder");
                                request.getRequestDispatcher("main.jsp").forward(request, response);
                                break;
                        }
                } else {
                    System.out.println("No se encontro a ninguna persona registrada en la BD");
                    request.setAttribute("error", "Error");
                    request.getRequestDispatcher("main.jsp").forward(request, response);
                }
            }
            case "Cerrar sesión" -> {
                System.out.println("Sesion cerrada");
                    
                sesion.setAttribute("id", null);
                sesion.setAttribute("userSesion", null);
                sesion.setAttribute("nivel", null);
                
                response.sendRedirect("index.jsp");
            }
            case "agendar0" -> {
                String especialidad = request.getParameter("especialidad");
                Especialidad esp = espdao.consultarIdEspecialidad(especialidad);
                
                if (esp == null) {
                    response.sendRedirect("agendar.jsp");
                    return;
                }
                
                esp.setNombre(especialidad);
                System.out.println("ID esp: " + esp.getId());
                
                request.setAttribute("id_esp", esp.getId());
                request.getRequestDispatcher("agendar1.jsp").forward(request, response);
            }
            case "agendar1" -> {
                int id_doc = Integer.parseInt(request.getParameter("doctor"));
                int id_esp = Integer.parseInt(request.getParameter("id_esp"));
                Usuario docAgendar = new Usuario();
                
                Usuario usupac = usudao.idPaciente((int)sesion.getAttribute("id"));
                int id_pac = usupac.getId_pac();
                
                Cita cit = citadao.consultarCita(id_pac, id_doc);
                
                if (cit != null) {
                    // Reenviar (codigo caso error errores)
                    request.setAttribute("error", "Ya tienes una cita pendiente con ese doctor, seleccione otro");
                    request.getRequestDispatcher("agendar.jsp").forward(request, response);
                }

                docAgendar.setId_doc(id_doc);
                docAgendar.setId_esp(id_esp);
                System.out.println("ID doc: " + docAgendar.getId_doc());
                System.out.println("ID esp: " + docAgendar.getId_esp());
 
                request.setAttribute("id_doc", docAgendar.getId_doc());
                request.getRequestDispatcher("agendar2.jsp").forward(request, response);
            }
            case "agendar2" -> {
                int id_doc = Integer.parseInt(request.getParameter("id_doc"));
                
                System.out.println("fecha (directo del formulario): " + request.getParameter("fecha"));
                
                if(request.getParameter("fecha").equalsIgnoreCase("")){
                    // Reenviar (codigo caso error errores)
                    request.setAttribute("error", "Debes seleccionar una fecha");
                    request.getRequestDispatcher("agendar.jsp").forward(request, response);
                }
                
                Date fecha_cita = Date.valueOf(request.getParameter("fecha"));

                System.out.println("ID doc: " + id_doc);
                System.out.println("Fecha cita: " + fecha_cita);
                
                DayOfWeek dia = fecha_cita.toLocalDate().getDayOfWeek();
                String diaES = dia.getDisplayName(TextStyle.FULL, new Locale("es", "ES"));
                
                List<Usuario> listahoras = usudao.HorarioDoctor(id_doc);
                    Iterator<Usuario> iterador = listahoras.iterator();
                    Usuario horas = null;
                    Usuario diaCorrecto = null;

                    while (iterador.hasNext()) {
                        horas = iterador.next();
                        if (horas.getDia().equalsIgnoreCase(diaES)) {
                            diaCorrecto = new Usuario();
                                    
                            diaCorrecto.setId_doc(id_doc);
                            diaCorrecto.setHora_entrada(horas.getHora_entrada());
                            diaCorrecto.setHora_salida(horas.getHora_salida());
                        }
                    }
                    
                if (diaCorrecto == null) {
                    response.sendRedirect("agendar.jsp");
                    return;
                }
                
                System.out.println("Doctor: " + id_doc);
                System.out.println("Hora de entrada del dia " + diaES + ": " + diaCorrecto.getHora_entrada());
                System.out.println("Hora de salida del dia " + diaES + ": " + diaCorrecto.getHora_salida());
                
                request.setAttribute("id_doc", id_doc);
                request.setAttribute("fecha_cita", fecha_cita);
                request.setAttribute("hora_entrada", diaCorrecto.getHora_entrada());
                request.setAttribute("hora_salida", diaCorrecto.getHora_salida());
                
                request.getRequestDispatcher("agendar3.jsp").forward(request, response);
            }
            case "agendar3" -> {
                int id_doc = Integer.parseInt(request.getParameter("id_doc"));
                Date fecha_cita = Date.valueOf(request.getParameter("fecha_cita"));
                Time hora_cita = Time.valueOf(request.getParameter("hora")+":00");
                
                System.out.println("id_doc: "+ id_doc);
                System.out.println("fecha_cita: "+ fecha_cita);
                System.out.println("hora_cita: "+ hora_cita);
                
                Usuario usupac = usudao.idPaciente((int)sesion.getAttribute("id"));
                int id_pac = usupac.getId_pac();
                
                Cita cit0 = citadao.consultarCitasPendientesPaciente(id_pac, fecha_cita, hora_cita);
                
                if (cit0 != null) {
                    // Reenviar (codigo caso error errores)
                    request.setAttribute("error", "Ya tienes una cita agendada a esa hora");
                    request.getRequestDispatcher("agendar.jsp").forward(request, response);
                }
                
                Cita cit = citadao.consultarCitasPendientesDoctor(id_doc, fecha_cita, hora_cita);
                
                if (cit != null) {
                    // Reenviar (codigo caso error errores)
                    request.setAttribute("error", "El doctor ya tiene esa hora agendada, selecciona otra");
                    request.getRequestDispatcher("agendar.jsp").forward(request, response);
                }
                
                request.setAttribute("id_doc1", id_doc);
                request.setAttribute("fecha_cita1", fecha_cita);
                request.setAttribute("hora_cita1", hora_cita);
                
                request.getRequestDispatcher("agendar4.jsp").forward(request, response);
            }
            
             case "agendar4" -> {
                int id_doc = Integer.parseInt(request.getParameter("id_doc2"));
                Date fecha_cita = Date.valueOf(request.getParameter("fecha_cita2"));
                Time hora_cita = Time.valueOf(request.getParameter("hora_cita2"));

                String motivo = request.getParameter("motivo");
                if (motivo.equalsIgnoreCase("")) {
                    motivo = null;
                }
                
                System.out.println("id_doc: "+ id_doc);
                System.out.println("fecha_cita: "+ fecha_cita);
                System.out.println("hora_cita: "+ hora_cita);
                System.out.println("Motivo: " + motivo);
                
                Usuario usupac = usudao.idPaciente((int)sesion.getAttribute("id"));
                int id_pac = usupac.getId_pac();
                
                System.out.println("id_usuario del aciente: " + (int)sesion.getAttribute("id"));
                System.out.println("id_paciente: " + id_pac);
                
                Cita cita = new Cita(id_pac, id_doc, fecha_cita, hora_cita, motivo);
                
                citadao.registrarCita(cita);
                System.out.println("Cita registrada");
                
                response.sendRedirect("indPaciente.jsp");
            }
             case "irPagar" -> {
                int folio = Integer.parseInt(request.getParameter("folio"));
                
                request.setAttribute("folio", folio);
                request.getRequestDispatcher("pagar.jsp").forward(request, response);
            }
             case "Pagar" -> {
                int folio = Integer.parseInt(request.getParameter("folio"));

                citadao.actualizarAPagado(folio);
                
                request.setAttribute("success", "Cita pagada");
                request.getRequestDispatcher("indPaciente.jsp").forward(request, response);
            }
             // Falta la bitacora
            case "CancelarCitaPendiente" -> {
                int folio = Integer.parseInt(request.getParameter("folio"));
                int estatus = Integer.parseInt(request.getParameter("estatus"));

                switch (estatus) {
                    case 0 -> {
                        citadao.cancelarCitaPaciente(folio);
                        request.setAttribute("success", "Cita cancelada");
                    }
                    case 1 -> {
                        Cita cita = citadao.consultarCitasParaCancelar(folio);
                        DecimalFormat df = new DecimalFormat("#.00");
                        if (cita.getHorasFaltantes() < 24) {
                            request.setAttribute("success_con_mensaje", "Cita cancelada");
                            request.setAttribute("mensaje", "Menos de 24 horas de anticipación. Reembolso: $0.00");
                        }
                        if (cita.getHorasFaltantes() >= 24 && cita.getHorasFaltantes() < 48) {
                            request.setAttribute("success_con_mensaje", "Cita cancelada");
                            request.setAttribute("mensaje", "24 horas de anticipación. Reembolso: $" + df.format(cita.getTotal()*.5));
                        }
                        if (cita.getHorasFaltantes() >= 48) {
                            request.setAttribute("success_con_mensaje", "Cita cancelada");
                            request.setAttribute("mensaje", "48 horas de anticipación. Reembolso: $" + df.format(cita.getTotal()));
                        }
                        citadao.cancelarCitaPaciente(folio);
                    }
                    default -> request.setAttribute("error", "Error al cancelar la cita");
                }
                
                request.getRequestDispatcher("indPaciente.jsp").forward(request, response);
            }
             case "Registrar1" ->{
                HttpSession sess = request.getSession();
                String pnombre = request.getParameter("primernombre");
                String snombre = request.getParameter("segundonombre");
                String papellido = request.getParameter("primerapellido");
                String sapellido = request.getParameter("segundoapellido");
                                
                request.setAttribute("pnom", pnombre);
                request.setAttribute("snom", snombre);
                request.setAttribute("pape", papellido);
                request.setAttribute("sape", sapellido);
                
                if(sess.getAttribute("nivel") == "1")
                request.getRequestDispatcher("registrarEmpleado2.jsp").forward(request, response);
                else
                request.getRequestDispatcher("registrarse2.jsp").forward(request, response);
             }
             case "Registrar2" ->{
                HttpSession sess = request.getSession();
                String pnombre = request.getParameter("pnom");
                String snombre = request.getParameter("snom");
                String papellido = request.getParameter("pape");
                String sapellido = request.getParameter("sape");
                String curp = request.getParameter("CURP");
                
                int etc = Integer.parseInt(request.getParameter("estado_civil"));
                Date fechanam = Date.valueOf(request.getParameter("fecha_nacimiento"));
                String tel = request.getParameter("telefono");
                int sex = Integer.parseInt(request.getParameter("sexo"));
                
                request.setAttribute("pnom", pnombre);
                request.setAttribute("snom", snombre);
                request.setAttribute("pape", papellido);
                request.setAttribute("sape", sapellido);
                request.setAttribute("curp", curp);
                request.setAttribute("etc", etc);
                request.setAttribute("fchn", fechanam);
                request.setAttribute("tel", tel);
                request.setAttribute("sex", sex);

                if(sess.getAttribute("nivel") == "1")
                request.getRequestDispatcher("registrarEmpleado3.jsp").forward(request, response);
                else
                request.getRequestDispatcher("registrarse3.jsp").forward(request, response);
             }
             case "Registrar3" ->{
                HttpSession sess = request.getSession();
                String pnombre = request.getParameter("pnom");
                String snombre = request.getParameter("snom");
                String papellido = request.getParameter("pape");
                String sapellido = request.getParameter("sape");
                String curp = request.getParameter("curp");
                int etc = Integer.parseInt(request.getParameter("etc"));
                Date fechanam = Date.valueOf(request.getParameter("fchn"));
                String tel = request.getParameter("tel");
                int sex = Integer.parseInt(request.getParameter("sex"));
                
                String pais = request.getParameter("pais");
                String est = request.getParameter("estado");
                String mun = request.getParameter("municipio");
                String col = request.getParameter("colonia");
                String cp = request.getParameter("cp");
                String calle = request.getParameter("calle");
                String ne = request.getParameter("n_ext");
                String ni = request.getParameter("n_int");
                
                request.setAttribute("pnom", pnombre);
                request.setAttribute("snom", snombre);
                request.setAttribute("pape", papellido);
                request.setAttribute("sape", sapellido);
                request.setAttribute("curp", curp);
                request.setAttribute("etc", etc);
                request.setAttribute("fchn", fechanam);
                request.setAttribute("tel", tel);
                request.setAttribute("sex", sex);
                
                request.setAttribute("pais", pais);
                request.setAttribute("est", est);
                request.setAttribute("mun", mun);
                request.setAttribute("col", col);
                request.setAttribute("cp", cp);
                request.setAttribute("calle", calle);
                request.setAttribute("ni", ni);
                request.setAttribute("ne", ne);
                
                if(sess.getAttribute("nivel") == "1")
                request.getRequestDispatcher("registrarEmpleado4.jsp").forward(request, response);
                else
                request.getRequestDispatcher("registrarse4.jsp").forward(request, response);
             }
             case "Registrar4" ->{
                HttpSession sess = request.getSession();
                String pnombre = request.getParameter("pnom");
                String snombre = request.getParameter("snom");
                String papellido = request.getParameter("pape");
                String sapellido = request.getParameter("sape");
                String curp = request.getParameter("curp");
                int etc = Integer.parseInt(request.getParameter("etc"));
                Date fechanam = Date.valueOf(request.getParameter("fchn"));
                String tel = request.getParameter("tel");
                int sex = Integer.parseInt(request.getParameter("sex"));
                String pais = request.getParameter("pais");
                String est = request.getParameter("est");
                String mun = request.getParameter("mun");
                String col = request.getParameter("col");
                String cp = request.getParameter("cp");
                String calle = request.getParameter("calle");
                String ne = request.getParameter("ne");
                String ni = request.getParameter("ni");
                
                if(sess.getAttribute("nivel") == "1"){//Si es la recepcionista quien esta en estos formularios
                    String dia[] = request.getParameterValues("Dia");
                    
                    request.setAttribute("pnom", pnombre);
                    request.setAttribute("snom", snombre);
                    request.setAttribute("pape", papellido);
                    request.setAttribute("sape", sapellido);
                    request.setAttribute("curp", curp);
                    request.setAttribute("etc", etc);
                    request.setAttribute("fchn", fechanam);
                    request.setAttribute("tel", tel);
                    request.setAttribute("sex", sex);
                    request.setAttribute("pais", pais);
                    request.setAttribute("est", est);
                    request.setAttribute("mun", mun);
                    request.setAttribute("col", col);
                    request.setAttribute("cp", cp);
                    request.setAttribute("calle", calle);
                    request.setAttribute("ni", ni);
                    request.setAttribute("ne", ne);
                   
                    request.setAttribute("dia", dia);               
                    request.getRequestDispatcher("registrarEmpleado5.jsp").forward(request, response);
                 } else {
                    String correo = request.getParameter("correo");
                    String contra = request.getParameter("contra1");
                    
                    if(usudao.BuscarEmailCurp(correo, curp)){
                        System.out.println("\nERROR EN EL REGISTRO");
                        request.setAttribute("error", "Correo o CURP ya registrados");
                        request.getRequestDispatcher("registrarse1.jsp").forward(request, response);
                    } else {
                        Usuario usureg = new Usuario(correo, contra, 3, pnombre, snombre, papellido, sapellido, curp, etc, fechanam, tel, sex);
                        Domicilio domreg = new Domicilio(pais, est, mun, col, cp, calle, ni, ne);
                        /*
                        System.out.println(pnombre);
                        System.out.println(snombre);
                        System.out.println(papellido);
                        System.out.println(sapellido);
                        System.out.println(curp);
                        System.out.println(etc);
                        System.out.println(fechanam);
                        System.out.println(tel);
                        System.out.println(sex);
                        System.out.println(pais);
                        System.out.println(est);
                        System.out.println(mun);
                        System.out.println(col);
                        System.out.println(cp);
                        System.out.println(calle);
                        System.out.println(ni);
                        System.out.println(ne);
                        System.out.println(correo);
                        System.out.println(contra);
                        */
                        if(usudao.RegisUsuario(usureg, domreg)){
                            System.out.println("\nREGISTRO EXITOSO");
                            request.setAttribute("conf", "¡Registro Exitoso!");
                            request.getRequestDispatcher("main.jsp").forward(request, response);
                        } else {
                            System.out.println("\nERROR EN EL REGISTRO");
                            request.setAttribute("error", "ERROR EN EL REGISTRO");
                            request.getRequestDispatcher("registrarse1.jsp").forward(request, response);
                        }
                    }
                }  
             }
            case "Registrar5" ->{
                String pnombre = request.getParameter("pnom");
                String snombre = request.getParameter("snom");
                String papellido = request.getParameter("pape");
                String sapellido = request.getParameter("sape");
                String curp = request.getParameter("curp");
                int etc = Integer.parseInt(request.getParameter("etc"));
                Date fechanam = Date.valueOf(request.getParameter("fchn"));
                String tel = request.getParameter("tel");
                int sex = Integer.parseInt(request.getParameter("sex"));
                String pais = request.getParameter("pais");
                String est = request.getParameter("est");
                String mun = request.getParameter("mun");
                String col = request.getParameter("col");
                String cp = request.getParameter("cp");
                String calle = request.getParameter("calle");
                String ne = request.getParameter("ne");
                String ni = request.getParameter("ni");
                String dia[] = request.getParameterValues("dia");
                
                String rfc = request.getParameter("rfc");
                Date fechcont = Date.valueOf(request.getParameter("fechcont"));
                String nss = request.getParameter("nss");
                int turno = Integer.parseInt(request.getParameter("turno"));
                int empleado = Integer.parseInt(request.getParameter("empleado")); 
                int contrato = Integer.parseInt(request.getParameter("contrato"));
                
                request.setAttribute("pnom", pnombre);
                request.setAttribute("snom", snombre);
                request.setAttribute("pape", papellido);
                request.setAttribute("sape", sapellido);
                request.setAttribute("curp", curp);
                request.setAttribute("etc", etc);
                request.setAttribute("fchn", fechanam);
                request.setAttribute("tel", tel);
                request.setAttribute("sex", sex);
                request.setAttribute("pais", pais);
                request.setAttribute("est", est);
                request.setAttribute("mun", mun);
                request.setAttribute("col", col);
                request.setAttribute("cp", cp);
                request.setAttribute("calle", calle);
                request.setAttribute("ni", ni);
                request.setAttribute("ne", ne);
                request.setAttribute("dia", dia);
                request.setAttribute("rfc", rfc);
                request.setAttribute("fechcont", fechcont);
                request.setAttribute("nss", nss);
                request.setAttribute("turno", turno);
                request.setAttribute("empleado", empleado);
                request.setAttribute("contrato", contrato);
                
                if(empleado == 0){//Me salte registrarEmpleado6 por que solo era un select que bien entraba en un solo formulario
                    request.getRequestDispatcher("registrarEmpleado8.jsp").forward(request, response);
                } else {
                    request.getRequestDispatcher("registrarEmpleado7Doctor.jsp").forward(request, response);
                }
                
            }
            case "Registrar6" -> {
                String pnombre = request.getParameter("pnom");
                String snombre = request.getParameter("snom");
                String papellido = request.getParameter("pape");
                String sapellido = request.getParameter("sape");
                String curp = request.getParameter("curp");
                int etc = Integer.parseInt(request.getParameter("etc"));
                Date fechanam = Date.valueOf(request.getParameter("fchn"));
                String tel = request.getParameter("tel");
                int sex = Integer.parseInt(request.getParameter("sex"));
                String pais = request.getParameter("pais");
                String est = request.getParameter("est");
                String mun = request.getParameter("mun");
                String col = request.getParameter("col");
                String cp = request.getParameter("cp");
                String calle = request.getParameter("calle");
                String ne = request.getParameter("ne");
                String ni = request.getParameter("ni");
                String dia[] = request.getParameterValues("dia");
                String rfc = request.getParameter("rfc");
                Date fechcont = Date.valueOf(request.getParameter("fechcont"));
                String nss = request.getParameter("nss");
                int turno = Integer.parseInt(request.getParameter("turno"));
                int empleado = Integer.parseInt(request.getParameter("empleado")); 
                int contrato = Integer.parseInt(request.getParameter("contrato"));
                
                String ced = request.getParameter("ced");
                String inst = request.getParameter("inst");
                int esp = Integer.parseInt(request.getParameter("esp"));
                int cons = Integer.parseInt(request.getParameter("cons"));
                
                request.setAttribute("pnom", pnombre);
                request.setAttribute("snom", snombre);
                request.setAttribute("pape", papellido);
                request.setAttribute("sape", sapellido);
                request.setAttribute("curp", curp);
                request.setAttribute("etc", etc);
                request.setAttribute("fchn", fechanam);
                request.setAttribute("tel", tel);
                request.setAttribute("sex", sex);
                request.setAttribute("pais", pais);
                request.setAttribute("est", est);
                request.setAttribute("mun", mun);
                request.setAttribute("col", col);
                request.setAttribute("cp", cp);
                request.setAttribute("calle", calle);
                request.setAttribute("ni", ni);
                request.setAttribute("ne", ne);
                request.setAttribute("dia", dia);
                request.setAttribute("rfc", rfc);
                request.setAttribute("fechcont", fechcont);
                request.setAttribute("nss", nss);
                request.setAttribute("turno", turno);
                request.setAttribute("empleado", empleado);
                request.setAttribute("contrato", contrato);
                
                request.setAttribute("ced", ced);
                request.setAttribute("inst", inst);
                request.setAttribute("esp", esp);
                request.setAttribute("cons", cons);
                
                request.getRequestDispatcher("registrarEmpleado8.jsp").forward(request, response);   
            }
            case "Registrar7" -> {
                String pnombre = request.getParameter("pnom");
                String snombre = request.getParameter("snom");
                String papellido = request.getParameter("pape");
                String sapellido = request.getParameter("sape");
                String curp = request.getParameter("curp");
                int etc = Integer.parseInt(request.getParameter("etc"));
                Date fechanam = Date.valueOf(request.getParameter("fchn"));
                String tel = request.getParameter("tel");
                int sex = Integer.parseInt(request.getParameter("sex"));
                String pais = request.getParameter("pais");
                String est = request.getParameter("est");
                String mun = request.getParameter("mun");
                String col = request.getParameter("col");
                String cp = request.getParameter("cp");
                String calle = request.getParameter("calle");
                String ne = request.getParameter("ne");
                String ni = request.getParameter("ni");
                String dia[] = request.getParameterValues("dia");
                String rfc = request.getParameter("rfc");
                Date fechcont = Date.valueOf(request.getParameter("fechcont"));
                String nss = request.getParameter("nss");
                int turno = Integer.parseInt(request.getParameter("turno"));
                int empleado = Integer.parseInt(request.getParameter("empleado")); 
                int contrato = Integer.parseInt(request.getParameter("contrato"));
                
                String correo = request.getParameter("correo");
                String contra = request.getParameter("contra1");
                
                /*
                System.out.println(pnombre);
                System.out.println(snombre);
                System.out.println(papellido);
                System.out.println(sapellido);
                System.out.println(curp);
                System.out.println(etc);
                System.out.println(fechanam);
                System.out.println(tel);
                System.out.println(sex);
                System.out.println(pais);
                System.out.println(est);
                System.out.println(mun);
                System.out.println(col);
                System.out.println(cp);
                System.out.println(calle);
                System.out.println(ni);
                System.out.println(ne);
                for(String d: dia) System.out.println("("+d+")");
                System.out.println(rfc);
                System.out.println(fechcont);
                System.out.println(nss);
                System.out.println(turno);
                System.out.println(empleado);
                System.out.println(contrato);
                
                System.out.println(correo);
                System.out.println(contra);
                */
                
                if(usudao.BuscarEmailCurp(correo, curp)){
                    System.out.println("\nERROR EN EL REGISTRO EMPLEADO");
                    request.setAttribute("error", "Correo o CURP ya registrados");
                    request.getRequestDispatcher("registrarEmpleado1.jsp").forward(request, response);
                } else if(empdao.BuscarRFC_NSS(rfc, nss)){
                    System.out.println("\nERROR EN EL REGISTRO EMPLEADO");
                    request.setAttribute("error", "RFC o NSS ya registrados");
                    request.getRequestDispatcher("registrarEmpleado1.jsp").forward(request, response);
                } else {
                    Domicilio domreg = new Domicilio(pais, est, mun, col, cp, calle, ni, ne);
                    Empleado empreg = new Empleado(empleado, contrato, turno, fechcont, rfc, nss, dia);
                    
                    if(empleado == 0){
                        Usuario usureg = new Usuario(correo, contra, 1, pnombre, snombre, papellido, sapellido, curp, etc, fechanam, tel, sex);
                        System.out.println("SI REGISTRO A LA RECE");
                        empdao.RegistrarEmpleado(usureg, domreg, empreg);
                        empdao.RegistrarRecepcionista(empreg.getIdemp());
                    } else {
                        String ced = request.getParameter("ced");
                        String inst = request.getParameter("inst");
                        int esp = Integer.parseInt(request.getParameter("esp"));
                        int cons = Integer.parseInt(request.getParameter("cons"));
                        Usuario usureg = new Usuario(correo, contra, 2, pnombre, snombre, papellido, sapellido, curp, etc, fechanam, tel, sex);
                        Doctor docreg = new Doctor(ced, inst, esp, cons);
                        if(docdao.BuscarCED(ced)){
                            System.out.println("\nERROR EN EL REGISTRO DOCTOR");
                            request.setAttribute("error", "Cedula Profesional ya registrada");
                            request.getRequestDispatcher("registrarEmpleado1.jsp").forward(request, response);
                        } else {
                            System.out.println("SI REGISTRO AL DOC");
                            
                            empdao.RegistrarEmpleado(usureg, domreg, empreg);
                            docdao.RegistrarDoctor(docreg, empreg.getIdemp());
                        }
                        
                    }
                    request.setAttribute("conf", "Empleado registrado exitosamente");
                    request.getRequestDispatcher("listaEmpleados.jsp").forward(request, response);
                }
            }
            case "Expediente" ->{
                int idusu = Integer.parseInt(request.getParameter("Usu"));
                request.setAttribute("idusu", idusu);
                request.getRequestDispatcher("verDatosEmpleado.jsp").forward(request, response);
            }
            case "DarBajaEmpleado" ->{
                int idemp = Integer.parseInt(request.getParameter("idemp"));
                int idusu = Integer.parseInt(request.getParameter("idusu"));
                int idpue = Integer.parseInt(request.getParameter("idpue"));
                if(empdao.DarBajaEmpleado(idemp, idpue)){
                    request.setAttribute("conf", "Empleado dado de baja exitosamente");
                    request.getRequestDispatcher("listaEmpleados.jsp").forward(request, response);
                } else {
                    request.setAttribute("idusu", idusu);
                    request.setAttribute("error", "El doctor aun tiene citas pendientes");
                    request.getRequestDispatcher("verDatosEmpleado.jsp").forward(request, response);
                }
                
            }
            case "ListarConsultorios" -> {
                List<Consultorio> lista = consdao.listar();
                request.setAttribute("listaConsultorios", lista);
                request.getRequestDispatcher("gestionConsultorios.jsp").forward(request, response);
            }

            case "GuardarConsultorio" -> {
                int num = Integer.parseInt(request.getParameter("txtNumero"));
                int piso = Integer.parseInt(request.getParameter("txtPiso"));
                int edificio = Integer.parseInt(request.getParameter("txtEdificio"));

                if (consdao.existeConsultorio(num, edificio, piso)) {
                    System.out.println(">>> Error: El consultorio ya existe.");
                    request.setAttribute("error", "El Consultorio " + num + " en el Edificio " + edificio + " ya existe.");

                    request.getRequestDispatcher("Controlador?accion=ListarConsultorios").forward(request, response);

                } else {
                    Consultorio c = new Consultorio();
                    c.setNo_consultorio(num);
                    c.setNo_piso(piso);
                    c.setNo_edificio(edificio);

                    boolean guardado = consdao.agregar(c);

                    if (guardado) {
                        request.setAttribute("success", "Consultorio agregado correctamente");
                    } else {
                        request.setAttribute("error", "Error al guardar en base de datos");
                    }

                    request.getRequestDispatcher("Controlador?accion=ListarConsultorios").forward(request, response);
                }
            }
            case "GuardarReceta" -> {
                String diagnostico = request.getParameter("txtDiagnostico");
                int folioCita = Integer.parseInt(request.getParameter("txtFolioCita")); 

                Receta r = new Receta();
                r.setDiagnostico(diagnostico);
                r.setFolio_cita(folioCita);

                String[] nombresMed = request.getParameterValues("nombreMed[]");
                String[] frecuencias = request.getParameterValues("frecuencia[]");
                String[] indicaciones = request.getParameterValues("indicacion[]");
                String[] vias = request.getParameterValues("via[]");

                if (nombresMed != null && nombresMed.length > 0) {
                    for (int i = 0; i < nombresMed.length; i++) {
                        if(!nombresMed[i].isEmpty()){
                            Tratamiento t = new Tratamiento();
                            t.setMedicamento(nombresMed[i]);
                            t.setFrecuencia(frecuencias[i]);
                            t.setIndicacion(indicaciones[i]);
                            t.setVia_administracion(vias[i]);
                            r.agregarTratamiento(t);
                        }
                    }
                }

                RecetaDAO daoReceta = new RecetaDAO();
                boolean resp = daoReceta.generarRecetaCompleta(r);

                if (resp) {
                    System.out.println("Receta generada con éxito para la cita: " + folioCita);
                    request.setAttribute("success", "Receta guardada y cita finalizada correctamente.");
                    request.getRequestDispatcher("indDoctor.jsp").forward(request, response);
                } else {
                    System.out.println("Error al guardar receta");
                    request.setAttribute("error", "Hubo un error al guardar la receta. Intente de nuevo.");
                    request.getRequestDispatcher("indDoctor.jsp").forward(request, response);
                }
            }

            case "AtenderPaciente" -> {
                int folio = Integer.parseInt(request.getParameter("folio"));
                request.setAttribute("folioCita", folio);
                request.getRequestDispatcher("registrarReceta.jsp").forward(request, response);
            }
            
            case "GestionarCancelacion" -> {
                int folio = Integer.parseInt(request.getParameter("folio"));
                int estatusDestino = 4;
                citadao.cambiarEstatusCita(folio, estatusDestino);
                request.setAttribute("msgRecep", "La cita ha sido cancelada correctamente.");
                request.getRequestDispatcher("solicitudesCancelacion.jsp").forward(request, response);
            }
           
            case "SolicitarCancelacionDoctor" -> {
                int folio = Integer.parseInt(request.getParameter("folio"));
                citadao.cambiarEstatusCita(folio, 7);
                request.setAttribute("msgDoctor", "La solicitud de cancelación se ha enviado a Recepción correctamente.");
                request.getRequestDispatcher("citasAgendadasDoctor.jsp").forward(request, response);
            }
            
                case "irPreticket" -> {

                    String nombre1 = request.getParameter("nombre1");
                    String nombre2 = request.getParameter("nombre2");
                    String appat = request.getParameter("appat");
                    String apmat = request.getParameter("apmat");
                    
                    // ================= OBTENER PARAMETROS =================
                    String[] idMedicamentoStr = request.getParameterValues("idMedicamento[]");
                    String[] cantidadMedicamentoStr = request.getParameterValues("cantidadMedicamento[]");

                    String[] idServicioStr = request.getParameterValues("idServicio[]");
                    String[] cantidadServicioStr = request.getParameterValues("cantidadServicio[]");

                    // ================= MEDICAMENTOS =================
                    int[] idMedicamento = new int[0];
                    int[] cantidadMedicamento = new int[0];

                    if (idMedicamentoStr != null && cantidadMedicamentoStr != null) {
                        idMedicamento = new int[idMedicamentoStr.length];
                        cantidadMedicamento = new int[cantidadMedicamentoStr.length];

                        for (int i = 0; i < idMedicamentoStr.length; i++) {
                            idMedicamento[i] = Integer.parseInt(idMedicamentoStr[i]);
                            cantidadMedicamento[i] = Integer.parseInt(cantidadMedicamentoStr[i]);
                        }
                    }

                    // ================= SERVICIOS =================
                    int[] idServicio = new int[0];
                    int[] cantidadServicio = new int[0];

                    if (idServicioStr != null && cantidadServicioStr != null) {
                        idServicio = new int[idServicioStr.length];
                        cantidadServicio = new int[cantidadServicioStr.length];

                        for (int i = 0; i < idServicioStr.length; i++) {
                            idServicio[i] = Integer.parseInt(idServicioStr[i]);
                            cantidadServicio[i] = Integer.parseInt(cantidadServicioStr[i]);
                        }
                    }

                    Medicamento med;

                    for (int i = 0; i < idMedicamento.length; i++) {
                        med = meddao.consultarMedicamento(idMedicamento[i]);
                        if (med.getNo_existencia() < cantidadMedicamento[i]) {
                            request.setAttribute("error_con_mensaje", med.getNombre_comercial()+ " insuficiente");
                            request.setAttribute("mensaje", "Stock disponible: " + med.getNo_existencia());

                            request.getRequestDispatcher("cobrarMedicamento.jsp").forward(request, response);
                            return;
                        }
                    }

                    // ================= ENVIAR A PRETICKET =================
                    request.setAttribute("id_m", idMedicamento);
                    request.setAttribute("c_m", cantidadMedicamento);
                    request.setAttribute("id_s", idServicio);
                    request.setAttribute("c_s", cantidadServicio);
                    
                    request.setAttribute("nombre1", nombre1);
                    request.setAttribute("nombre2", nombre2);
                    request.setAttribute("appat", appat);
                    request.setAttribute("apmat", apmat);

                    request.getRequestDispatcher("preticket.jsp").forward(request, response);

                }
                case "cobrar" -> {
                    
                    String nombre1 = request.getParameter("nombre1");
                    String nombre2 = request.getParameter("nombre2");
                    String appat = request.getParameter("appat");
                    String apmat = request.getParameter("apmat");
                    
                    double suma = Double.parseDouble(request.getParameter("suma"));
                    
                    if (nombre2.equalsIgnoreCase("")) {
                        nombre2= null;
                    }
                    if (appat.equalsIgnoreCase("")) {
                        appat = null;
                    }
                    if (apmat.equalsIgnoreCase("")) {
                        apmat = null;
                    }
                    
                    Usuario usu = new Usuario();
                    usu.setNombre1(nombre1);
                    usu.setNombre2(nombre2);
                    usu.setAppat(appat);
                    usu.setApmat(apmat);
                    
                    int id_cte = usudao.registrarCliente(usu);
                    if (id_cte == -1) {
                        System.out.println("Error al registrar cliente");
                        return;
                    }
                    
                    int id_rec = usudao.idRecepcionista((int)sesion.getAttribute("id"));
                    if (id_rec == -1) {
                        System.out.println("Error al obtener el idRecepcionista");
                        return;
                    }
                    
                    int id_tkc = meddao.insertarTicketCompra(suma, id_rec, id_cte);
                    if (id_tkc == -1) {
                        System.out.println("Error al obtener el id del ticketCompra");
                        return;
                    }
                    
                    
                    // ================= OBTENER PARAMETROS =================
                    String[] idMedicamentoStr = request.getParameterValues("idMedicamento[]");
                    String[] cantidadMedicamentoStr = request.getParameterValues("cantidadMedicamento[]");

                    String[] idServicioStr = request.getParameterValues("idServicio[]");
                    String[] cantidadServicioStr = request.getParameterValues("cantidadServicio[]");

                    // ================= MEDICAMENTOS =================
                    int[] idMedicamento = new int[0];
                    int[] cantidadMedicamento = new int[0];

                    if (idMedicamentoStr != null && cantidadMedicamentoStr != null) {
                        idMedicamento = new int[idMedicamentoStr.length];
                        cantidadMedicamento = new int[cantidadMedicamentoStr.length];

                        for (int i = 0; i < idMedicamentoStr.length; i++) {
                            idMedicamento[i] = Integer.parseInt(idMedicamentoStr[i]);
                            cantidadMedicamento[i] = Integer.parseInt(cantidadMedicamentoStr[i]);
                        }
                    }

                    // ================= SERVICIOS =================
                    int[] idServicio = new int[0];
                    int[] cantidadServicio = new int[0];

                    if (idServicioStr != null && cantidadServicioStr != null) {
                        idServicio = new int[idServicioStr.length];
                        cantidadServicio = new int[cantidadServicioStr.length];

                        for (int i = 0; i < idServicioStr.length; i++) {
                            idServicio[i] = Integer.parseInt(idServicioStr[i]);
                            cantidadServicio[i] = Integer.parseInt(cantidadServicioStr[i]);
                        }
                    }

                    Medicamento med;
                    Servicio ser;

                    int id_tkd;
                    
                    for (int i = 0; i < idMedicamento.length; i++) {
                        med = meddao.consultarMedicamento(idMedicamento[i]);
                        id_tkd = meddao.insertarTicket(med, cantidadMedicamento[i]);
                        if (id_tkd == -1) {
                            System.out.println("Error al obtener el id del ticketDescripcion");
                            return;
                        }
                        
                        meddao.insertarTicketCompra_Desc(id_tkc, id_tkd);
                    }

                    for (int i = 0; i < idServicio.length; i++) {
                        ser = serdao.consultarServicio(idServicio[i]);
                        id_tkd = serdao.insertarTicket(ser, cantidadServicio[i]);
                        if (id_tkd == -1) {
                            System.out.println("Error al obtener el id del ticketDescripcion");
                            return;
                        }
                        
                        serdao.insertarTicketCompra_Desc(id_tkc, id_tkd);
                    }

                    // ================= ENVIAR A PRETICKET =================
                    request.setAttribute("success2", "Cobrado");

                    request.getRequestDispatcher("indRecepcionista.jsp").forward(request, response);
                }

                case "ListarCitasRecepcionista" -> {
                    List<Cita> lista = citadao.listarCitasGeneralRecepcion();
                
                    request.setAttribute("listaCitas", lista);
                    request.getRequestDispatcher("gestionCitas.jsp").forward(request, response);
                }
            
            default -> throw new AssertionError();
        }
    }
    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
