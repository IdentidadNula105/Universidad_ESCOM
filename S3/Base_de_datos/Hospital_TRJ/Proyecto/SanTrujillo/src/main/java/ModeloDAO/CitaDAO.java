
package ModeloDAO;

import Conexion.Conexion;
import Modelo.Cita;
import Modelo.Especialidad;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Time;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author ozopo
 */
public class CitaDAO {
    
    Connection con;
    PreparedStatement ps;
    Statement st;
    ResultSet res;
    Conexion cn = new Conexion();
    
    public boolean registrarCita(Cita cita) {
        //String sql = "INSERT INTO Cita (Fecha_reg, Fecha_cita, Motivo, id_pac, id_doc) values (GETDATE(), ?, ?, ?, ?)";
        String sql = "EXEC GenerarCita ?, ?, ?, ?";
        try {
            con=cn.establecerConexion();
            PreparedStatement ps = con.prepareStatement(sql);
            
            LocalDateTime fechaHoraCita = cita.getFecha_cita().toLocalDate().atTime(cita.getHora_cita().toLocalTime());
            ps.setObject(1, fechaHoraCita);
            ps.setString(2, cita.getMotivo());
            ps.setInt(3, cita.getId_pac());
            ps.setInt(4, cita.getId_doc());

            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public Cita consultarCita(int id_pac, int id_doc){
        Cita cita;
        cita = null;
        String sql="select id_doc, id_pac from Cita as C INNER JOIN EstatusCita as ES on C.id_utc = ES.id_utc where id_doc = '" + id_doc + "' and id_pac= '" + id_pac + "' and ES.id_utc IN (0, 1)" ;
        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            if(res.next()){
                cita = new Cita();
                cita.setId_doc(res.getInt("id_doc"));
                cita.setId_pac(res.getInt("id_pac"));
            }
            
        } catch (SQLException e) {
            System.err.println("Error "+e);
        }
        return cita;
    }
    
    public Cita consultarCitasPendientesDoctor(int id_doc, Date fecha, Time hora){
        Cita cita;
        cita = null;
        String sql="select id_doc from Cita as C INNER JOIN EstatusCita as ES on C.id_utc=ES.id_utc where id_doc='"+ id_doc +"' and CAST(Fecha_cita AS DATE) = '"+ fecha +"' and CAST(Fecha_cita AS TIME) = '"+ hora +"' and ES.id_utc IN (0, 1, 5)";
        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            if(res.next()){
                cita = new Cita();
                cita.setId_doc(res.getInt("id_doc"));
            }
            
        } catch (SQLException e) {
            System.err.println("Error "+e);
        }
        return cita;
    }
    
    public Cita consultarCitasPendientesPaciente(int id_pac, Date fecha, Time hora){
        Cita cita;
        cita = null;
        String sql="select id_doc from Cita as C INNER JOIN EstatusCita as ES on C.id_utc=ES.id_utc where id_pac='"+ id_pac +"' and CAST(Fecha_cita AS DATE) = '"+ fecha +"' and CAST(Fecha_cita AS TIME) = '"+ hora +"' and ES.id_utc IN (0, 1, 5)";
        
        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            if(res.next()){
                cita = new Cita();
                cita.setId_doc(res.getInt("id_doc"));
            }
            
        } catch (SQLException e) {
            System.err.println("Error "+e);
        }
        return cita;
    }
    //
    public List consultarCitasPendientes(int id_pac) {
   
        ArrayList<Cita> list = new ArrayList<>();
        String sql="select * from VistaInfoCita where id_utc IN (0, 1) and id_pac = '"+ id_pac +"'";
        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            while(res.next()){
                Cita cita = new Cita();
                
                cita.setFolio_cita(res.getInt("Folio_cita"));
                cita.setEstatus(res.getInt("id_utc"));
                cita.setNombreCompletoDoctor(res.getString("Doctor"));
                cita.setNombreEspecialidad(res.getString("Especialidad"));
                cita.setFecha_cita(res.getDate("Fecha_Cita"));
                cita.setHora_cita(res.getTime("Hora_Cita"));
                cita.setConsultorio(res.getInt("Consultorio"));
                cita.setMotivo(res.getString("Motivo"));
                cita.setFecha_reg(res.getDate("Fecha_Reservacion"));
                cita.setHora_reg(res.getTime("Hora_Reservacion"));
                cita.setId_pac(res.getInt("id_pac"));
                
                list.add(cita);
            }
            
        } catch (SQLException e) {
            System.err.println("Error"+e);
        }
        
        return list;
    }
    
    public List consultarDatosPago(int folio) {
   
        ArrayList<Cita> list = new ArrayList<>();
        String sql="SELECT * FROM VistaInfoPagar where id_utc IN (0, 1) and Folio_cita='"+ folio +"'";
        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            while(res.next()){
                Cita cita = new Cita();
                
                cita.setFolio_cita(res.getInt("Folio_cita"));
                cita.setCosto(res.getDouble("Costo_esp"));
                cita.setIVA(res.getDouble("IVA"));
                cita.setTotal(res.getDouble("Total"));
                cita.setNombreCompletoDoctor(res.getString("Doctor"));
                cita.setNombreEspecialidad(res.getString("Especialidad"));
                cita.setFecha_cita(res.getDate("Fecha_Cita"));
                cita.setHora_cita(res.getTime("Hora_Cita"));
                cita.setConsultorio(res.getInt("Consultorio"));
                cita.setMotivo(res.getString("Motivo"));
                cita.setFecha_reg(res.getDate("Fecha_Reservacion"));
                cita.setHora_reg(res.getTime("Hora_Reservacion"));
                cita.setId_pac(res.getInt("id_pac"));
                
                list.add(cita);
            }
            
        } catch (SQLException e) {
            System.err.println("Error"+e);
        }
        
        return list;
    }
    
    //Modificar con lo de la linea de pago
    public boolean actualizarAPagado(int folio) {

        String sql = "update Cita set id_utc = 1 where Folio_cita='"+ folio +"'";
        
        try {
            con=cn.establecerConexion();
            PreparedStatement ps = con.prepareStatement(sql);

            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public List<Cita> listarCitasDelDoctor(int id_doc) {
        ArrayList<Cita> list = new ArrayList<>();
        String sql = "SELECT C.Folio_cita, C.Fecha_cita, C.Motivo, C.id_pac, "
                + "U.Primer_nombre, U.Segundo_nombre, U.Apellido_paterno, U.Apellido_materno "
                + "FROM Cita C "
                + "INNER JOIN Paciente P ON C.id_pac = P.id_pac "
                + "INNER JOIN Usuario U ON P.id_usu = U.id_usu "
                + "WHERE C.id_doc = " + id_doc + " AND C.id_utc IN (0, 1)";

        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);

            while (res.next()) {
                Cita cita = new Cita();
                cita.setFolio_cita(res.getInt("Folio_cita"));
                cita.setFecha_cita(res.getDate("Fecha_cita"));
                cita.setHora_cita(res.getTime("Fecha_cita"));
                cita.setMotivo(res.getString("Motivo"));
                cita.setId_pac(res.getInt("id_pac"));

                String nombre = res.getString("Primer_nombre") + " "
                        + res.getString("Apellido_paterno") + " "
                        + (res.getString("Apellido_materno") != null ? res.getString("Apellido_materno") : "");

                cita.setNombreCompletoPaciente(nombre);
                list.add(cita);
            }

        } catch (SQLException e) { System.err.println("Error al listar citas: " + e); }
        return list;
    }
    
    public List<Cita> listarSolicitudesCancelacion() { //Estatus 7
        ArrayList<Cita> list = new ArrayList<>();
        String sql = "SELECT C.Folio_cita, C.Fecha_cita, " +
                     "UP.Primer_nombre AS PacNom, UP.Apellido_paterno AS PacApp, " +
                     "UD.Primer_nombre AS DocNom, UD.Apellido_paterno AS DocApp " +
                     "FROM Cita C " +
                     "INNER JOIN Paciente P ON C.id_pac = P.id_pac " +
                     "INNER JOIN Usuario UP ON P.id_usu = UP.id_usu " +
                     "INNER JOIN Doctor D ON C.id_doc = D.id_doc " +
                     "INNER JOIN Empleado E ON D.id_emp = E.id_emp " +
                     "INNER JOIN Usuario UD ON E.id_usu = UD.id_usu " +
                     "WHERE C.id_utc = 7"; // 7 = Solicitud Cancelacion

        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);

            while (res.next()) {
                Cita c = new Cita();
                c.setFolio_cita(res.getInt("Folio_cita"));
                c.setFecha_cita(res.getDate("Fecha_cita"));
                c.setNombreCompletoPaciente(res.getString("PacNom") + " " + res.getString("PacApp"));
                c.setNombreCompletoDoctor(res.getString("DocNom") + " " + res.getString("DocApp"));
                list.add(c);
            }
        } catch (SQLException e) { System.err.println("Error al listar solicitudes: " + e); }
        return list;
    }

    public boolean cambiarEstatusCita(int folio, int nuevoEstatus) { // Aceptar o rechazar solicitud
        String sql = "UPDATE Cita SET id_utc = ? WHERE Folio_cita = ?";
        try {
            con = cn.establecerConexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, nuevoEstatus);
            ps.setInt(2, folio);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) { System.err.println("Error al cambiar estatus: " + e); }
        return false;
    }
    
    public Cita consultarCitaPorFolio(int folio) { //PARA reembolsos
        Cita c = null;
        String sql = "SELECT * FROM Cita WHERE Folio_cita = " + folio;
        
        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            if (res.next()) {
                c = new Cita();
                c.setFolio_cita(res.getInt("Folio_cita"));
                c.setFecha_cita(res.getDate("Fecha_cita"));
                c.setHora_cita(res.getTime("Fecha_cita")); // Importante para la hora exacta
                c.setId_pac(res.getInt("id_pac"));
                c.setId_doc(res.getInt("id_doc"));
                c.setEstatus(res.getInt("id_utc"));
            }
        } catch (SQLException e) { System.err.println("Error al consultar por folio: " + e); }
        return c;
    }
    
    public List consultarTodosCitas(int id_pac) {
   
        ArrayList<Cita> list = new ArrayList<>();
        String sql= "SELECT * FROM VistaInfoCita V INNER JOIN EstatusCita E ON V.id_utc=E.id_utc where id_pac='"+ id_pac +"'";
        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            while(res.next()){
                Cita cita = new Cita();
                
                cita.setFolio_cita(res.getInt("Folio_cita"));
                cita.setEstatus(res.getInt("id_utc"));
                cita.setNombreCompletoDoctor(res.getString("Doctor"));
                cita.setNombreEspecialidad(res.getString("Especialidad"));
                cita.setFecha_cita(res.getDate("Fecha_Cita"));
                cita.setHora_cita(res.getTime("Hora_Cita"));
                cita.setConsultorio(res.getInt("Consultorio"));
                cita.setMotivo(res.getString("Motivo"));
                cita.setFecha_reg(res.getDate("Fecha_Reservacion"));
                cita.setHora_reg(res.getTime("Hora_Reservacion"));
                cita.setId_pac(res.getInt("id_pac"));
                cita.setTextoEstatus(res.getString("Estatus"));
                
                list.add(cita);
            }
            
        } catch (SQLException e) {
            System.err.println("Error"+e);
        }
        
        return list;
    }
     
    public boolean actualizarTodasCitas() {
        String sql = "UPDATE Cita SET id_utc = 2 WHERE id_utc = 0 AND Fecha_reg <= DATEADD(HOUR, -8, GETDATE())";
        try {
            con = cn.establecerConexion();
            ps = con.prepareStatement(sql);
            
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.err.println("Error al cambiar estatus: " + e);
        }
        return false;
    }
    
    public boolean actualizarTodasCitasNoAtendidas() { // Aceptar o rechazar solicitud
        String sql = "UPDATE C SET C.id_utc = 6 FROM Cita C WHERE C.id_utc = 1 AND C.Fecha_cita <= DATEADD(HOUR, -24, GETDATE()) AND NOT EXISTS (SELECT 1 FROM Receta R WHERE R.Folio_cita = C.Folio_cita)";
        try {
            con = cn.establecerConexion();  
            ps = con.prepareStatement(sql);
            
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.err.println("Error al cambiar estatus: " + e);
        }
        return false;
    }
    
    public boolean cancelarCitaPaciente(int folio) {

        String sql = "update Cita set id_utc = 3 where Folio_cita='"+ folio +"'";
        
        try {
            con=cn.establecerConexion();
            PreparedStatement ps = con.prepareStatement(sql);

            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public Cita consultarCitasParaCancelar(int folio) {
   
        Cita cita = null;
        String sql="SELECT Folio_cita, Total, DATEDIFF(HH,GETDATE(), Fecha_Cita) as Horas_Faltantes FROM VistaInfoPagar where Folio_cita = '"+ folio +"'";
        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            if(res.next()){
                cita = new Cita();
                
                cita.setFolio_cita(res.getInt("Folio_cita"));
                cita.setTotal(res.getDouble("Total"));
                cita.setHorasFaltantes(res.getInt("Horas_faltantes"));
            }
            
        } catch (SQLException e) {
            System.err.println("Error"+e);
        }
        
        return cita;
    }
    
    public List<Cita> listarCitasGeneralRecepcion() {
        ArrayList<Cita> list = new ArrayList<>();
        String sql = "SELECT C.Folio_cita, C.Fecha_cita, C.id_utc, " +
                     "D.id_doc, " +
                     "UD.Primer_nombre, UD.Apellido_paterno, UD.Apellido_materno, " +
                     "UP.Primer_nombre AS PacNom, UP.Apellido_paterno AS PacApp " +
                     "FROM Cita C " +
                     "INNER JOIN Doctor D ON C.id_doc = D.id_doc " +
                     "INNER JOIN Empleado E ON D.id_emp = E.id_emp " +
                     "INNER JOIN Usuario UD ON E.id_usu = UD.id_usu " +
                     "INNER JOIN Paciente P ON C.id_pac = P.id_pac " +
                     "INNER JOIN Usuario UP ON P.id_usu = UP.id_usu " +
                     "WHERE C.id_utc IN (1, 5) " + 
                     "ORDER BY C.Fecha_cita DESC";

        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);

            while (res.next()) {
                Cita c = new Cita();
                c.setFolio_cita(res.getInt("Folio_cita"));
                c.setFecha_cita(res.getDate("Fecha_cita"));
                c.setHora_cita(res.getTime("Fecha_cita")); 
                
                c.setEstatus(res.getInt("id_utc"));

                c.setId_doc(res.getInt("id_doc"));
                String nombreDoc = res.getString("Primer_nombre") + " " + 
                                   res.getString("Apellido_paterno") + " " + 
                                   (res.getString("Apellido_materno") != null ? res.getString("Apellido_materno") : "");
                c.setNombreCompletoDoctor(nombreDoc);
                
                c.setNombreCompletoPaciente(res.getString("PacNom") + " " + res.getString("PacApp"));

                list.add(c);
            }
        } catch (SQLException e) { System.err.println("Error al listar citas recepción: " + e); }
        return list;
    }
    
}
