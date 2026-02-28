package Modelo;

import java.util.ArrayList;
import java.util.List;

public class Receta {
    private int folio_receta;
    private String fecha_redaccion;
    private String diagnostico;
    private int folio_cita;
    private String nombrePaciente;
    
    private List<Tratamiento> listaTratamientos;

    public Receta() {
        this.listaTratamientos = new ArrayList<>();
    }

    public void agregarTratamiento(Tratamiento t){
        this.listaTratamientos.add(t);
    }

    public int getFolio_receta() { return folio_receta; }
    public void setFolio_receta(int folio_receta) { this.folio_receta = folio_receta; }
    public String getFecha_redaccion() { return fecha_redaccion; }
    public void setFecha_redaccion(String fecha_redaccion) { this.fecha_redaccion = fecha_redaccion; }
    public String getDiagnostico() { return diagnostico; }
    public void setDiagnostico(String diagnostico) { this.diagnostico = diagnostico; }
    public int getFolio_cita() { return folio_cita; }
    public void setFolio_cita(int folio_cita) { this.folio_cita = folio_cita; }
    public List<Tratamiento> getListaTratamientos() { return listaTratamientos; }
    public void setListaTratamientos(List<Tratamiento> listaTratamientos) { this.listaTratamientos = listaTratamientos; }
    public String getNombrePaciente() { return nombrePaciente;}
    public void setNombrePaciente(String nombrePaciente) { this.nombrePaciente = nombrePaciente; }
}