/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package ModeloDAO;

import Conexion.Conexion;
import Modelo.Domicilio;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

/**
 *
 * @author diaza
 */
public class DomicilioDAO {
    Connection con;
    PreparedStatement ps;
    Statement st;
    ResultSet res;
    Conexion cn = new Conexion();
    
    public void RegisDomic(Domicilio dom){
        String sql = "INSERT INTO Domicilio(Pais, Estado, Municipio, Colonia, CP, Calle, No_int, No_ext) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        DomicilioDAO dmdao = new DomicilioDAO();
        try {
            con=cn.establecerConexion();
            ps = con.prepareStatement(sql);
            ps.setString(1, dom.getPais());
            ps.setString(2, dom.getEstado());
            ps.setString(3, dom.getMunicipio());
            ps.setString(4, dom.getColonia());
            ps.setString(5, dom.getCP());
            ps.setString(6, dom.getCalle());
            ps.setString(7, dom.getNi());
            ps.setString(8, dom.getNe());
            ps.executeUpdate();
            
            dmdao.ConsultaridDom(dom);
            
        } catch (SQLException e) {
            dom.setIddom(-1);
            e.printStackTrace();
        }
    }
    
    public void ConsultaridDom(Domicilio dom){
        dom.setIddom(-1);
        String sql = "SELECT DO.id_dom FROM Domicilio as DO where DO.Pais='"+dom.getPais()+"' and DO.Estado='"+dom.getEstado()+"' and DO.Municipio='"+dom.getMunicipio()+"' and DO.Colonia='"+dom.getColonia()+"' and DO.CP='"+dom.getCP()+"' and DO.Calle='"+dom.getCalle()+"' and DO.No_int='"+dom.getNi()+"' and DO.No_ext='"+dom.getNe()+"'";
        try {
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            if(res.next()){
               dom.setIddom(res.getInt("id_dom"));
            }
        } catch (Exception e) {
            dom.setIddom(-1);
            System.err.println("Error "+e);
        }
    }
}
