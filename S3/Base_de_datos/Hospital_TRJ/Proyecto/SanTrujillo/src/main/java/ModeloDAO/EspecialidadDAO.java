package ModeloDAO;

import Conexion.Conexion;
import Modelo.Especialidad;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class EspecialidadDAO {

    Connection con;
    PreparedStatement ps;
    ResultSet res;
    Conexion cn = new Conexion();

    // 1. MÉTODO PARA LISTAR (Para mostrar en la tabla)
    public List<Especialidad> listar() {
        ArrayList<Especialidad> list = new ArrayList<>();
        String sql = "SELECT * FROM Especialidad"; 
        try {
            con = cn.establecerConexion();
            ps = con.prepareStatement(sql);
            res = ps.executeQuery();
            while (res.next()) {
                Especialidad esp = new Especialidad();
                esp.setId(res.getInt("id_esp"));
                esp.setNombre(res.getString("Nombre_esp"));
                esp.setDescripcion(res.getString("Descripcion_esp"));
                esp.setCosto(res.getBigDecimal("Costo_esp"));
                list.add(esp);
            }
        } catch (Exception e) {
            System.err.println("Error al listar especialidades: " + e);
        }
        return list;
    }

    // 2. MÉTODO PARA AGREGAR (Para guardar uno nuevo)
    public int agregar(Especialidad esp) {
        int r = 0;
        String sql = "INSERT INTO Especialidad(Nombre_esp, Descripcion_esp, Costo_esp) VALUES(?, ?, ?)";
        try {
            con = cn.establecerConexion();
            ps = con.prepareStatement(sql);
            ps.setString(1, esp.getNombre());
            ps.setString(2, esp.getDescripcion());
            ps.setBigDecimal(3, esp.getCosto());
            r = ps.executeUpdate();
        } catch (Exception e) {
            System.err.println("Error al agregar especialidad: " + e);
        }
        return r;
    }
    
   // --- MÉTODO RECUPERADO (Lo necesitan tus amigos para agendar) ---
    public Especialidad consultarIdEspecialidad(String nombre) {
        Especialidad esp = null;
        String sql = "SELECT * FROM Especialidad WHERE Nombre_esp = ?";
        try {
            con = cn.establecerConexion();
            ps = con.prepareStatement(sql);
            ps.setString(1, nombre);
            res = ps.executeQuery();
            if (res.next()) {
                esp = new Especialidad();
                esp.setId(res.getInt("id_esp"));
                esp.setNombre(res.getString("Nombre_esp"));
                esp.setDescripcion(res.getString("Descripcion_esp"));
                esp.setCosto(res.getBigDecimal("Costo_esp"));
            }
        } catch (Exception e) {
            System.err.println("Error buscando id especialidad: " + e);
        }
        return esp;
    }
    
    public ArrayList<Especialidad> listarNombreEspecialidad() {
        ArrayList<Especialidad> listesp = new ArrayList<>();
        Especialidad esp;
        String sql = "SELECT id_esp, Nombre_esp FROM Especialidad"; 
        try {
            con = cn.establecerConexion();
            ps = con.prepareStatement(sql);
            res = ps.executeQuery();
            while (res.next()) {
                esp = new Especialidad();
                esp.setId(res.getInt("id_esp"));
                esp.setNombre(res.getString("Nombre_esp"));
                listesp.add(esp);
            }
        } catch (SQLException e) {
            System.err.println("Error al listar especialidades: " + e);
        }
        return listesp;
    }
}