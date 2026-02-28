
package ModeloDAO;

import Conexion.Conexion;
import Modelo.Domicilio;
import Modelo.Usuario;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class UsuarioDAO {
    Connection con;
    PreparedStatement ps;
    Statement st;
    ResultSet res;
    Conexion cn = new Conexion();
    
    public Usuario LoginUsuario(String email, String password){
        Usuario usu = null;
        String sql = "select * from ConsUsuBas('"+ email +"','"+ password +"')";    // Funcion
        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            if(res.next()){
                usu = new Usuario();
                usu.setIdusu(res.getInt("id_usu"));  
                usu.setEmail(res.getString("Email"));
                usu.setPassword(res.getString("Password"));
                usu.setTipousu(res.getInt("id_tpu"));
            }
            
        } catch (Exception e) {
            System.err.println("Error "+e);
        }
        return usu;
    }
    
    public boolean BuscarEmailCurp(String email, String curp){
        boolean bandera = false;
        String sql = "select id_usu from usuario where Email='"+ email +"'or CURP='"+ curp +"'";
        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            if(res.next()){
                bandera = true;
            }
            
        } catch (Exception e) {
            System.err.println("Error "+e);
        }
        return bandera;
    }
    
    public boolean RegisUsuario(Usuario usu, Domicilio dom){
        boolean bandera = false;
        DomicilioDAO domdao = new DomicilioDAO();
        domdao.RegisDomic(dom);
        if(dom.getIddom() == -1) return bandera;
        
        String sql = "INSERT INTO Usuario(Email, Password, CURP, Fecha_nacimiento, Sexo, Telefono, Primer_nombre, Segundo_nombre, Apellido_paterno, Apellido_materno, id_etc, id_dom, id_tpu) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try {
            con=cn.establecerConexion();
            ps = con.prepareStatement(sql);
            ps.setString(1, usu.getEmail());
            ps.setString(2, usu.getPassword());
            ps.setString(3, usu.getCurp());
            ps.setDate(4, usu.getFechanaci());
            ps.setInt(5, usu.getSexo());
            ps.setString(6, usu.getTelef());
            ps.setString(7, usu.getNombre1());
            ps.setString(8, usu.getNombre2());
            ps.setString(9, usu.getAppat());
            ps.setString(10, usu.getApmat());
            ps.setInt(11, usu.getEstadocivil());
            ps.setInt(12, dom.getIddom());
            ps.setInt(13, usu.getTipousu());
            ps.executeUpdate();
            bandera = true;
        } catch (SQLException e) {
            bandera = false;
            e.printStackTrace();
        }
        return bandera;
    }
    
    public Usuario NombreUsuario(int id){
        Usuario usu = null;
            String sql="select * from NombreIDusu('"+ id +"')"; 
        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            if(res.next()){
                usu = new Usuario();
                usu.setNombre1(res.getString("Primer_nombre"));  
                usu.setNombre2(res.getString("Segundo_nombre"));
                
                // La funcion NombreIDusu de sql esta al reves, por eso aqui esta volteado
                usu.setApmat(res.getString("Apellido_paterno"));
                usu.setAppat(res.getString("Apellido_materno"));
            }
            
        } catch (Exception e) {
            System.err.println("Error "+e);
        }
        return usu;
    }
    
    public List DoctorPorEspecialidad(int id_esp){
        ArrayList<Usuario> list = new ArrayList<>();
        String sql="select * from Nombredocesp('"+ id_esp +"')";    // Funcion
        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            while(res.next()){
                Usuario usu = new Usuario();
                usu.setNombre1(res.getString("Primer_nombre"));  
                usu.setNombre2(res.getString("Segundo_nombre"));
                usu.setAppat(res.getString("Apellido_paterno"));
                usu.setApmat(res.getString("Apellido_materno"));
                usu.setId_doc(res.getInt("id_doc"));
                
                list.add(usu);
            }
            
        } catch (Exception e) {
            System.err.println("Error "+e);
        }
        return list;
    }
    
    public List HorarioDoctor(int id_doc){
        ArrayList<Usuario> list = new ArrayList<>();
        String sql= "select * from Horariodoc('"+ id_doc +"')";     // Funcion
        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            while(res.next()){
                Usuario usu = new Usuario();
                
                usu.setId_doc(id_doc);
                usu.setDia(res.getString("Dia"));
                usu.setHora_entrada(res.getTime("Hora_inicio"));
                usu.setHora_salida(res.getTime("Hora_fin"));
                
                list.add(usu);
            }
            
        } catch (Exception e) {
            System.err.println("Error "+e);
        }
        return list;
    }
    
    public Usuario idPaciente(int id_usuario){
        Usuario usu = null;
        String sql="select id_pac from Paciente where id_usu = '"+id_usuario+"'";
        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            if(res.next()){
                usu = new Usuario();
                usu.setId_pac(res.getInt("id_pac"));  
            }
            
        } catch (Exception e) {
            System.err.println("Error "+e);
        }
        return usu;
    }
    
    public Usuario idDoctor(int id_usuario){
    Usuario usu = null;
    String sql = "SELECT D.id_doc " +
                 "FROM Doctor D " +
                 "INNER JOIN Empleado E ON D.id_emp = E.id_emp " +
                 "WHERE E.id_usu = '" + id_usuario + "'";
                 
    try {
        con = cn.establecerConexion();
        st = con.createStatement();
        res = st.executeQuery(sql);
        
        if(res.next()){
            usu = new Usuario();
            usu.setId_doc(res.getInt("id_doc"));  
        }
        
    } catch (Exception e) {
        System.err.println("Error al buscar ID Doctor: " + e);
    }
    return usu;
}
    
    public int registrarCliente(Usuario usu) { // Aceptar o rechazar solicitud
        String sql = "INSERT INTO Cliente values (?, ?, ?, ?)";
        try {
            con = cn.establecerConexion();
            ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, usu.getNombre1());
            ps.setString(2, usu.getNombre2());
            ps.setString(3, usu.getAppat());
            ps.setString(4, usu.getApmat());
            
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                return rs.getInt(1); // ID del cliente insertado
            }
        } catch (SQLException e) { System.err.println("Error en registrarCliente(): " + e); }
        return -1;  // Error
    }
    
    public int idRecepcionista(int id_usuario){
        String sql = "SELECT id_rec FROM Usuario U INNER JOIN Empleado E ON U.id_usu = E.id_usu INNER JOIN Recepcionista R ON E.id_emp = R.id_emp where U.id_usu = " + id_usuario;

        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);

            if(res.next()){
                return res.getInt("id_rec");
            }

        } catch (SQLException e) {
            System.err.println("Error al buscar ID Doctor: " + e);
        }
        return -1;
    }
    
   public Usuario obtenerDatosPacientePorId(int id_pac) {
        Usuario usu = null;
        String sql = "SELECT P.id_pac, P.Alergia, P.Peso, P.Estatura, " +
                     "TS.Sangre, " +
                     "U.Primer_nombre, U.Segundo_nombre, U.Apellido_paterno, U.Apellido_materno, " +
                     "U.Telefono, U.Email, U.Fecha_nacimiento, U.Sexo " +
                     "FROM Paciente P " +
                     "INNER JOIN Usuario U ON P.id_usu = U.id_usu " +
                     "INNER JOIN TipoSangre TS ON P.id_tps = TS.id_tps " +
                     "WHERE P.id_pac = " + id_pac;

        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);

            if (res.next()) {
                usu = new Usuario();
                usu.setId_pac(res.getInt("id_pac"));
                usu.setAlergias(res.getString("Alergia"));
                usu.setPeso(res.getDouble("Peso"));
                usu.setEstatura(res.getDouble("Estatura"));
                
                usu.setTipo_sangre(res.getString("Sangre")); 
                
                usu.setNombre1(res.getString("Primer_nombre"));
                usu.setNombre2(res.getString("Segundo_nombre"));
                usu.setAppat(res.getString("Apellido_paterno"));
                usu.setApmat(res.getString("Apellido_materno"));
                usu.setTelef(res.getString("Telefono"));
                usu.setEmail(res.getString("Email"));
                usu.setFechanaciDate(res.getDate("Fecha_nacimiento"));
                usu.setSexo(res.getInt("Sexo"));
            }
        } catch (Exception e) {
            System.err.println("Error al obtener datos del paciente: " + e);
        }
        return usu;
    }
    
}
