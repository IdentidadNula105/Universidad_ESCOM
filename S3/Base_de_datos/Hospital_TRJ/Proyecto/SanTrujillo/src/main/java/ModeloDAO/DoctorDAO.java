/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package ModeloDAO;

import Conexion.Conexion;
import Modelo.Doctor;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

/**
 *
 * @author diaza
 */
public class DoctorDAO {
    Connection con;
    PreparedStatement ps;
    Statement st;
    ResultSet res;
    Conexion cn = new Conexion();
    
    public boolean BuscarCED(String ced){
        boolean bandera = false;
        String sql = "select id_doc from doctor where Cedula='"+ ced+"'";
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
    
    public void RegistrarDoctor(Doctor doc, int idemp){
        doc.setIddoc(-1);
        String sql = "EXEC RegistrarDoctor "+idemp+", '"+doc.getCed()+"', "+doc.getInst()+", "+doc.getIdesp()+", "+doc.getIdcons();
        try{
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            if(res.next()){ 
                doc.setIddoc(res.getInt("iddoc"));
                System.out.println("Id del doctor: "+doc.getIddoc());
            }             
        } catch(SQLException e){
            System.err.println("Error del registro doctor: "+e);
        }
    }
    
    public Doctor consultarDoctor(int idemp){
        Doctor doc = new Doctor();
        String sql = "SELECT D.Cedula, D.Institucion, CONVERT(VARCHAR, C.No_edificio) + CONVERT(VARCHAR, C.No_piso) + CONVERT(VARCHAR, C.No_consultorio) as Consultorio, ES.Nombre_esp FROM DOCTOR AS D INNER JOIN CONSULTORIO AS C ON D.id_cons=C.id_cons INNER JOIN ESPECIALIDAD AS ES ON D.id_esp=ES.id_esp where D.id_emp="+idemp;
        try{
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            if(res.next()){
                doc.setCed(res.getString("Cedula"));
                doc.setInst(res.getString("Institucion"));
                doc.setCons(res.getString("Consultorio"));
                doc.setEsp(res.getString("Nombre_esp"));
            }
            
        } catch(SQLException e){
            System.err.println("Error "+e);
        }
        return doc;
    }
    
    public boolean BuscarConsDisp(){
        boolean bandera = false;
        String sql = "SELECT id_cons FROM CONSULTORIO WHERE Disponibilidad_cons=1";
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
}
