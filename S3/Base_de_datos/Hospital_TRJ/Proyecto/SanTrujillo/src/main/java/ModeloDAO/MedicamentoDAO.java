package ModeloDAO;

import Conexion.Conexion;
import Modelo.Medicamento;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class MedicamentoDAO {
    
    Connection con;
    PreparedStatement ps;
    ResultSet res;
    Conexion cn = new Conexion();
    
    // 1. LISTAR MEDICAMENTOS
    public List<Medicamento> listar() {
        ArrayList<Medicamento> list = new ArrayList<>();
        String sql = "SELECT * FROM Medicamento";
        try {
            con = cn.establecerConexion();
            ps = con.prepareStatement(sql);
            res = ps.executeQuery();
            while (res.next()) {
                Medicamento m = new Medicamento();
                m.setId_med(res.getInt("id_med"));
                m.setLote(res.getInt("Lote"));
                m.setNombre_comercial(res.getString("Nombre_comercial"));
                m.setPresentacion(res.getString("Presentacion"));
                m.setLaboratorio(res.getString("Laboratorio"));
                m.setFecha_caducidad(res.getDate("Fecha_caducidad"));
                m.setCosto_med(res.getDouble("Costo_med"));
                m.setNo_existencia(res.getInt("No_existencia"));
                m.setTotal_contenido(res.getInt("Total_contenido"));
                m.setId_tpm(res.getInt("id_tpm"));
                
                list.add(m);
            }
        } catch (Exception e) {
            System.err.println("Error al listar medicamentos: " + e);
        }
        return list;
    }
    
    // 2. AGREGAR MEDICAMENTO
    public int agregar(Medicamento m) {
        int r = 0;
        String sql = "INSERT INTO Medicamento(Lote, Nombre_comercial, Presentacion, Laboratorio, Fecha_caducidad, Costo_med, No_existencia, Total_contenido, id_tpm) VALUES(?,?,?,?,?,?,?,?,?)";
        try {
            con = cn.establecerConexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, m.getLote());
            ps.setString(2, m.getNombre_comercial());
            ps.setString(3, m.getPresentacion());
            ps.setString(4, m.getLaboratorio());
            ps.setDate(5, m.getFecha_caducidad());
            ps.setDouble(6, m.getCosto_med());
            ps.setInt(7, m.getNo_existencia());
            ps.setInt(8, m.getTotal_contenido());
            ps.setInt(9, m.getId_tpm());
            
            r = ps.executeUpdate();
        } catch (Exception e) {
            System.err.println("Error al agregar medicamento: " + e);
        }
        return r;
    }
    
    public Medicamento consultarMedicamento(int id) {
        Medicamento med;
        med = null;
        String sql = "SELECT * FROM Medicamento where id_med = '"+ id +"'";
        try {
            con = cn.establecerConexion();
            ps = con.prepareStatement(sql);
            res = ps.executeQuery();
            if (res.next()) {
                med = new Medicamento();
                med.setId_med(res.getInt("id_med"));
                med.setLote(res.getInt("Lote"));
                med.setNombre_comercial(res.getString("Nombre_comercial"));
                med.setPresentacion(res.getString("Presentacion"));
                med.setLaboratorio(res.getString("Laboratorio"));
                med.setFecha_caducidad(res.getDate("Fecha_caducidad"));
                med.setCosto_med(res.getDouble("Costo_med"));
                med.setNo_existencia(res.getInt("No_existencia"));
                med.setTotal_contenido(res.getInt("Total_contenido"));
                med.setId_tpm(res.getInt("id_tpm"));
            }
        } catch (Exception e) {
            System.err.println("Error al listar medicamentos: " + e);
        }
        return med;
    }
    
    public int insertarTicket(Medicamento med, int cantidad) {

        String sql = "INSERT INTO TicketDescripcion (Cantidad_med, id_med, Cantidad_ser, Fecha_tkd, Submonto) values (?, ?, 0, GETDATE(), ?)";
        
        try {
            con=cn.establecerConexion();
            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, cantidad);
            ps.setInt(2, med.getId_med());
            ps.setDouble(3, med.getCosto_med() * cantidad);
            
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
    
    public int insertarTicketCompra(double suma, int id_rec, int id_cte) {

        String sql = "INSERT INTO TicketCompra values (GETDATE(), ?, ?, 0, 'Efectivo', ?, ?)";
        
        try {
            con=cn.establecerConexion();
            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setDouble(1, suma);
            ps.setDouble(2, suma);
            ps.setInt(3, id_rec);
            ps.setInt(4, id_cte);
            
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
    
    // Ya no se usa
    public boolean actualizarStock(int id, int cantidad) {

        String sql = "UPDATE Medicamento SET No_existencia = No_existencia - "+ cantidad +" WHERE id_med = '"+ id +"'";
        
        try {
            con=cn.establecerConexion();
            PreparedStatement ps = con.prepareStatement(sql);
            
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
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
