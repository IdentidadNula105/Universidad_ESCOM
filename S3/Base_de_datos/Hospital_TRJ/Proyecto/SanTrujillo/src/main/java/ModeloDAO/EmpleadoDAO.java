/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package ModeloDAO;

import Conexion.Conexion;
import Modelo.Doctor;
import Modelo.Domicilio;
import Modelo.Empleado;
import Modelo.Usuario;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import javax.print.attribute.standard.Sides;

/**
 *
 * @author diaza
 */
public class EmpleadoDAO {
    Connection con;
    PreparedStatement ps;
    Statement st;
    ResultSet res;
    Conexion cn = new Conexion();
    
    public boolean BuscarRFC_NSS(String rfc, String nss){
        boolean bandera = false;
        String sql = "select id_emp from empleado where RFC='"+ rfc +"' or NSS='"+ nss+"'";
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
    
    public void RegistrarEmpleado(Usuario usu, Domicilio dom, Empleado emp){
        emp.setIdemp(-1);
        String sql = "EXEC RegistrarEmpleado '"+usu.getEmail()+"', '"+usu.getPassword()+"', "+usu.getTipousu()+", '"+usu.getNombre1()+"', '"+usu.getNombre2()+"', '"+usu.getAppat()+"', '"+usu.getApmat()+"', '"+usu.getCurp()+"', "+usu.getEstadocivil()+", '"+usu.getFechanaci()+"', '"+usu.getTelef()+"', "+usu.getSexo()+", '"+dom.getPais()+"', '"+dom.getEstado()+"', '"+dom.getMunicipio()+"', '"+dom.getColonia()+"', '"+dom.getCP()+"', '"+dom.getCalle()+"', '"+dom.getNe()+"', '"+dom.getNi()+"', '"+emp.getRfc()+"', '"+emp.getFechcont()+"', '"+emp.getNss()+"', "+emp.getTurno()+", "+emp.getIdpue()+", "+emp.getIdtpcont();
        try{
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            if(res.next()){ 
                emp.setIdemp(res.getInt("idemp"));
                System.out.println("Id del empleado: "+emp.getIdemp());
                RegistrarHorario(emp);
            }             
        } catch(SQLException e){
            System.err.println("Error del registro empleado: "+e);
        }
    }
    
    public void RegistrarHorario(Empleado emp){
        String sql = "EXEC RegistrarHorario ?, ?";
        int desplaz = 0;
        if(emp.getTurno()==0){
            desplaz=7;
        }//esto por que los id de los horarios que empiezan en la tarde, tiene +7 con respecto a los id de la mañana
        for(String day: emp.getListdia()){
            try{
                con = cn.establecerConexion();
                st = con.createStatement();
                ps = con.prepareStatement(sql);
                ps.setInt(1, emp.getIdemp());
                ps.setInt(2, Integer.parseInt(day)+desplaz);
                ps.executeUpdate();
            } catch(SQLException e){
                System.err.println("Error del registro horario del empleado: "+e);
            }
        }
    }
    
    
    public int RegistrarRecepcionista(int idemp){
        int idrec = -1;
        String sql = "EXEC RegistrarRecepcionista "+idemp;
        try{
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            if(res.next()){ 
                idrec = res.getInt("idrec");
                System.out.println("Id del recepcionista: "+idrec);
            }             
        } catch(SQLException e){
            System.err.println("Error del registro recepcionista: "+e);
        }
        return idrec;
    }
    
    public ArrayList consultarEmpleados(){
        Empleado emp;
        ArrayList<Empleado> listemp= new ArrayList<>();
        String sql = "SELECT U.id_usu, E.id_emp, U.Primer_nombre + ISNULL(' ' + U.Segundo_nombre,'' ) as 'Nombre', U.Apellido_paterno + ISNULL(' ' + U.Apellido_materno, '') as Apellido, DATEDIFF(yy,U.Fecha_nacimiento, GETDATE()) as Edad, U.Sexo, E.Fecha_contratacion, E.Turno, P.Nombrepue, P.Salario FROM EMPLEADO AS E INNER JOIN USUARIO AS U ON E.id_usu=U.id_usu INNER JOIN PUESTO AS P ON P.id_pue=E.id_pue WHERE E.Estatus_emp = 1";
        try{
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            while(res.next()){
                emp = new Empleado();
                emp.setIdemp(res.getInt("id_emp"));
                emp.setIdusu(res.getInt("id_usu"));
                emp.setNombre1(res.getString("Nombre"));
                emp.setAppat(res.getString("Apellido"));
                emp.setEdad(res.getInt("Edad"));
                emp.setSexo(res.getInt("Sexo"));
                emp.setFechcont(res.getDate("Fecha_contratacion"));
                emp.setTurno(res.getInt("Turno"));
                emp.setPuesto(res.getString("Nombrepue"));
                emp.setSalario(res.getDouble("Salario"));
                listemp.add(emp);
            }
            
        } catch(SQLException e){
            System.err.println("Error "+e);
        }
        return listemp;
    }
    
    public ArrayList consultarEmpleado(int idusu){
        Empleado emp = new Empleado();
        Domicilio dom = new Domicilio();
        ArrayList<Object> list = new ArrayList<>();
        
        String sql = "SELECT E.id_emp, E.id_pue, U.id_usu,U.Email, U.Primer_nombre +' '+ ISNULL(U.Segundo_nombre, '')  +' '+ U.Apellido_paterno +' '+ ISNULL(U.Apellido_materno, '') AS NOMBRE, U.CURP, ES.Estado_civil, U.Fecha_nacimiento,DATEDIFF(yy,U.Fecha_nacimiento, GETDATE()) AS EDAD, U.Telefono, U.Sexo, D.Pais, D.Estado, D.Municipio, D.Colonia, D.CP, D.Calle, D.No_ext, D.No_int, E.RFC, E.NSS, E.Fecha_contratacion, E.Turno, TC.Tipo_contrato, P.Nombrepue, P.Salario FROM USUARIO AS U INNER JOIN DOMICILIO AS D ON D.id_dom=U.id_dom  INNER JOIN EstadoCivil AS ES ON U.id_etc=ES.id_etc INNER JOIN EMPLEADO AS E ON U.id_usu= E.id_usu INNER JOIN PUESTO AS P ON P.id_pue=E.id_pue INNER JOIN TipoContrato AS TC ON E.id_tpc= TC.id_tpc where E.id_usu="+idusu;
        try{
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            
            if(res.next()){
                emp.setIdemp(res.getInt("id_emp"));
                emp.setIdpue(res.getInt("id_pue"));
                emp.setEmail(res.getString("Email"));
                emp.setNombre1(res.getString("Nombre"));
                emp.setCurp(res.getString("CURP"));
                emp.setEtcString(res.getString("Estado_civil"));
                emp.setFechanaciDate(res.getDate("Fecha_nacimiento"));
                emp.setEdad(res.getInt("EDAD"));
                emp.setTelef(res.getString("Telefono"));
                emp.setSexo(res.getInt("Sexo"));
                dom.setPais(res.getString("Pais"));
                dom.setEstado(res.getString("Estado"));
                dom.setMunicipio(res.getString("Municipio"));
                dom.setColonia(res.getString("Colonia"));
                dom.setCalle(res.getString("Calle"));
                dom.setCP(res.getString("CP"));
                dom.setNe(res.getString("No_ext"));
                dom.setNi(res.getString("No_int"));
                emp.setRfc(res.getString("RFC"));
                emp.setNss(res.getString("NSS"));
                emp.setFechcont(res.getDate("Fecha_contratacion"));
                emp.setTurno(res.getInt("Turno"));
                emp.setTpcont(res.getString("Tipo_contrato"));
                emp.setPuesto(res.getString("Nombrepue"));
                emp.setSalario(res.getDouble("Salario"));
                consultarHorEmpleado(idusu, emp);
                list.add(dom);
                list.add(emp);
                
            }
            
        } catch(SQLException e){
            System.err.println("Error "+e);
        }
        return list;
    }
    
    public void consultarHorEmpleado(int idusu, Empleado emp){
        String sql = "SELECT H.Dia, CONVERT(VARCHAR, H.Hora_inicio, 120) as ini, CONVERT(VARCHAR, H.Hora_fin, 120) as fin FROM HORARIO AS H RIGHT JOIN Emp_Hor AS EH ON H.id_hor=EH.id_hor INNER JOIN EMPLEADO AS E ON E.id_emp=EH.id_emp where E.id_usu ="+idusu;
        int tam = this.consultarHorEmpleadoCant(idusu);
        int i =0;
        try{
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            emp.setListdia(new String[tam]);
            emp.setListhorini(new String[tam]);
            emp.setListhorfin(new String[tam]);
            while(res.next()){
                emp.getListdia()[i] = res.getString("Dia");
                emp.getListhorini()[i] = res.getString("ini");
                emp.getListhorfin()[i] = res.getString("fin");
                i++;
            }
            
        } catch(SQLException e){
            System.err.println("Error "+e);
        }
    }
    
    public int consultarHorEmpleadoCant(int idusu){
        String sql = "SELECT COUNT(*) as Num FROM HORARIO AS H RIGHT JOIN Emp_Hor AS EH ON H.id_hor=EH.id_hor INNER JOIN EMPLEADO AS E ON E.id_emp=EH.id_emp where E.id_usu ="+idusu;
        int i = 0;
        try{
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            if(res.next()){
                i = res.getInt("Num");
            }
        } catch(SQLException e){
            i=5;
            System.err.println("Error "+e);
        }
        return i;
    }
    
    public boolean DarBajaEmpleado(int idemp, int idpue){
        String sql = "SELECT D.id_cons FROM CITA AS C INNER JOIN DOCTOR AS D ON D.id_doc=C.id_doc WHERE C.id_utc IN(0,1,4, 7) AND D.id_emp="+idemp;
        boolean band = false;
        try{
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            if(!(res.next())){
                band = true;
                DarBaja(idemp);
                if(idpue != 0) DespCons(idemp);
            }
        } catch(SQLException e){
            System.err.println("Error "+e);
        }
        return band;
    }
    
    public void DarBaja(int idemp){
        String sql = "UPDATE EMPLEADO SET Estatus_emp=0 where id_emp=?";
        try {
            con=cn.establecerConexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, idemp);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    public void DespCons(int idemp){
        String sql = "UPDATE CONSULTORIO SET Disponibilidad_cons=1 where id_cons=(SELECT D.id_cons FROM Doctor AS D INNER JOIN EMPLEADO AS E ON E.id_emp=D.id_emp where E.id_emp=?)";
        try {
            con=cn.establecerConexion();
            ps = con.prepareStatement(sql);
            ps.setInt(1, idemp);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    public boolean VerEmpOperativo(int idusu){
        String sql = "SELECT U.id_usu FROM USUARIO AS U INNER JOIN EMPLEADO AS E ON U.id_usu=E.id_usu WHERE E.Estatus_emp=1 AND U.id_usu="+idusu;
        boolean band = false;
        try{
            con = cn.establecerConexion();
            st = con.createStatement();
            res = st.executeQuery(sql);
            if(res.next()) band = true;
        } catch(SQLException e){
            System.err.println("Error "+e);
        }
        return band;
    }
    
}
