package ModeloDAO;

import Conexion.Conexion;
import Modelo.Receta;
import Modelo.Tratamiento;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;

public class RecetaDAO {
    
    Conexion cn = new Conexion();
    Connection con;
    
    public boolean generarRecetaCompleta(Receta receta) {
        boolean exito = false;
        
        try {
            con = cn.establecerConexion();
            String sqlEncabezado = "{call sp_GenerarRecetaEncabezado(?, ?, ?)}";
            CallableStatement cs = con.prepareCall(sqlEncabezado);
            
            cs.setString(1, receta.getDiagnostico());
            cs.setInt(2, receta.getFolio_cita());
            cs.registerOutParameter(3, Types.INTEGER);            
            cs.execute();

            int idRecetaGenerada = cs.getInt(3);
            
            if(idRecetaGenerada > 0){
                String sqlDetalle = "{call sp_InsertarDetalleTratamiento(?, ?, ?, ?, ?)}";
                CallableStatement csDetalle = con.prepareCall(sqlDetalle);

                for (Tratamiento t : receta.getListaTratamientos()) {
                    csDetalle.setString(1, t.getMedicamento());
                    csDetalle.setString(2, t.getFrecuencia());
                    csDetalle.setString(3, t.getIndicacion());
                    csDetalle.setString(4, t.getVia_administracion());
                    csDetalle.setInt(5, idRecetaGenerada);
                    csDetalle.execute();
                }
                exito = true;
            }
            
        } catch (Exception e) {
            System.out.println("Error al generar receta: " + e);
            e.printStackTrace();
        } 
        return exito;
    }

    public List<Receta> listarRecetasPorDoctor(int id_doc) {
        List<Receta> lista = new ArrayList<>();
        String sql = "SELECT R.Folio_receta, R.Fecha_redaccion, R.Diagnostico, R.Folio_cita, " +
                     "U.Primer_nombre, U.Apellido_paterno " +
                     "FROM Receta R " +
                     "INNER JOIN Cita C ON R.Folio_cita = C.Folio_cita " +
                     "INNER JOIN Paciente P ON C.id_pac = P.id_pac " +
                     "INNER JOIN Usuario U ON P.id_usu = U.id_usu " +
                     "WHERE C.id_doc = " + id_doc + " ORDER BY R.Folio_receta DESC";
        try {
            con = cn.establecerConexion();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Receta r = new Receta();
                r.setFolio_receta(rs.getInt("Folio_receta"));
                r.setFecha_redaccion(rs.getString("Fecha_redaccion"));
                r.setDiagnostico(rs.getString("Diagnostico"));
                r.setFolio_cita(rs.getInt("Folio_cita"));
                r.setNombrePaciente(rs.getString("Primer_nombre") + " " + rs.getString("Apellido_paterno"));
                lista.add(r);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    public List<Tratamiento> listarTratamientosPorReceta(int folio_receta) {
        List<Tratamiento> lista = new ArrayList<>();
        String sql = "SELECT * FROM Tratamiento WHERE Folio_receta = " + folio_receta;
        try {
            con = cn.establecerConexion();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Tratamiento t = new Tratamiento();
                t.setMedicamento(rs.getString("Medicamento"));
                t.setFrecuencia(rs.getString("Frecuencia"));
                t.setIndicacion(rs.getString("Indicacion"));
                t.setVia_administracion(rs.getString("Via_administracion"));
                lista.add(t);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }
}