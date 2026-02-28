
package Modelo;

public class Tratamiento {
    private int id_tto;
    private String medicamento;
    private String frecuencia;
    private String indicacion;
    private String via_administracion;
    private int folio_receta;

    public Tratamiento() {
    }

    public Tratamiento(String medicamento, String frecuencia, String indicacion, String via_administracion) {
        this.medicamento = medicamento;
        this.frecuencia = frecuencia;
        this.indicacion = indicacion;
        this.via_administracion = via_administracion;
    }

    // Getters y Setters
    public int getId_tto() { return id_tto; }
    public void setId_tto(int id_tto) { this.id_tto = id_tto; }
    public String getMedicamento() { return medicamento; }
    public void setMedicamento(String medicamento) { this.medicamento = medicamento; }
    public String getFrecuencia() { return frecuencia; }
    public void setFrecuencia(String frecuencia) { this.frecuencia = frecuencia; }
    public String getIndicacion() { return indicacion; }
    public void setIndicacion(String indicacion) { this.indicacion = indicacion; }
    public String getVia_administracion() { return via_administracion; }
    public void setVia_administracion(String via_administracion) { this.via_administracion = via_administracion; }
    public int getFolio_receta() { return folio_receta; }
    public void setFolio_receta(int folio_receta) { this.folio_receta = folio_receta; }
}