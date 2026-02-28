
package ModeloDAO;

import Conexion.Conexion;
import Modelo.Consultorio;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ConsultorioDAO {
    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    public List listar() {
        ArrayList<Consultorio> list = new ArrayList<>();
        String sql = "SELECT id_cons, No_piso, No_consultorio, No_edificio, Disponibilidad_cons FROM Consultorio"; 
        try {
            con = cn.establecerConexion();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                Consultorio cons = new Consultorio();
                cons.setId_cons(rs.getInt("id_cons"));
                cons.setNo_piso(rs.getInt("No_piso"));
                cons.setNo_consultorio(rs.getInt("No_consultorio"));
                cons.setNo_edificio(rs.getInt("No_edificio"));
                cons.setDisponibilidad(rs.getBoolean("Disponibilidad_cons"));
                list.add(cons);
            }
        } catch (Exception e) {
            System.err.println("Error al listar: " + e);
        }
        return list;
    }

    public boolean agregar(Consultorio cons) {
        String sql = "INSERT INTO Consultorio(No_piso, No_consultorio, No_edificio, Disponibilidad_cons) VALUES(?, ?, ?, ?)";
        try {
            con = cn.establecerConexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, cons.getNo_piso());
            ps.setInt(2, cons.getNo_consultorio());
            ps.setInt(3, cons.getNo_edificio());
            ps.setBoolean(4, true);
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            System.err.println("Error al agregar: " + e);
        }
        return false;
    }
    
    public boolean existeConsultorio(int numero, int edificio, int piso) {
        String sql = "SELECT id_cons FROM Consultorio WHERE No_consultorio = ? AND No_edificio = ? AND No_piso=?";
        try {
            con = cn.establecerConexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, numero);
            ps.setInt(2, edificio);
            ps.setInt(3, piso);
            rs = ps.executeQuery();

            if (rs.next()) {
                return true;
            }
        } catch (Exception e) {
            System.err.println("Error al verificar existencia: " + e);
        }
        return false;
    }
    
    public ArrayList<Consultorio> listarConsDisp() {
        ArrayList<Consultorio> list = new ArrayList<>();
        Consultorio cons;
        String sql = "SELECT id_cons, CONVERT(VARCHAR, No_edificio) + CONVERT(VARCHAR, No_piso) + CONVERT(VARCHAR, No_consultorio)  as Nombre FROM Consultorio where Disponibilidad_cons=1"; 
        try {
            con = cn.establecerConexion();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                cons = new Consultorio();
                cons.setId_cons(rs.getInt("id_cons"));
                cons.setNo_consultorio(Integer.parseInt(rs.getString("Nombre")));
                list.add(cons);
            }
        } catch (Exception e) {
            System.err.println("Error al listar: " + e);
        }
        return list;
    }
}
