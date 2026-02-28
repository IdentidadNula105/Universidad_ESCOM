/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package ModeloDAO;

import Conexion.Conexion;
import Modelo.Servicio;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author ozopo
 */
public class ServicioDAO {
    
    Connection con;
    PreparedStatement ps;
    ResultSet res;
    Conexion cn = new Conexion();
    
    public List<Servicio> listar() {
        
        Servicio ser;
        ArrayList<Servicio> list = new ArrayList<>();
        String sql = "SELECT * FROM Servicio";
        try {
            con = cn.establecerConexion();
            ps = con.prepareStatement(sql);
            res = ps.executeQuery();
            while (res.next()) {
                ser = new Servicio();
                ser.setId(res.getInt("id_ser"));
                ser.setNombre(res.getString("Nombre_ser"));
                ser.setDescripcion(res.getString("Descripcion_ser"));
                ser.setCosto(res.getDouble("Costo_ser"));
                
                list.add(ser);
            }
        } catch (SQLException e) {
            System.err.println("Error al listar medicamentos: " + e);
        }
        return list;
    }
    
    public Servicio consultarServicio(int id) {
        
        Servicio ser;
        ser = null;
        String sql = "SELECT * FROM Servicio where id_ser = '"+ id +"'";
        try {
            con = cn.establecerConexion();
            ps = con.prepareStatement(sql);
            res = ps.executeQuery();
            
            if (res.next()) {
                ser = new Servicio();
                ser.setId(res.getInt("id_ser"));
                ser.setNombre(res.getString("Nombre_ser"));
                ser.setDescripcion(res.getString("Descripcion_ser"));
                ser.setCosto(res.getDouble("Costo_ser"));
            }
        } catch (SQLException e) {
            System.err.println("Error al listar medicamentos: " + e);
        }
        return ser;
    }
    
    public int insertarTicket(Servicio ser, int cantidad) {

        String sql = "INSERT INTO TicketDescripcion (Cantidad_med, Cantidad_ser, id_ser, Fecha_tkd, Submonto) values (0, ?, ?, GETDATE(), ?)";
        
        try {
            con=cn.establecerConexion();
            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, cantidad);
            ps.setInt(2, ser.getId());
            ps.setDouble(3, ser.getCosto() * cantidad);
            
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                return rs.getInt(1); // ID
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return -1;
    }
    
    public boolean insertarTicketCompra_Desc(int id_tkc, int id_tkd) {

        String sql = "INSERT INTO Tk_Com_Desc values (?, ?)";
        
        try {
            con=cn.establecerConexion();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id_tkc);
            ps.setInt(2, id_tkd);
            
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
