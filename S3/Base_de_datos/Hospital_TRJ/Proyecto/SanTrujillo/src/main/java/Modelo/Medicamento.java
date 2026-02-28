/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

import java.sql.Date;

public class Medicamento {
    
    int id_med;
    int lote;
    String nombre_comercial;
    String presentacion;
    String laboratorio;
    Date fecha_caducidad;
    double costo_med;
    int no_existencia;
    int total_contenido;
    int id_tpm;

    public Medicamento() {
    }

    public Medicamento(int lote, String nombre_comercial, String presentacion, String laboratorio, Date fecha_caducidad, double costo_med, int no_existencia, int total_contenido, int id_tpm) {
        this.lote = lote;
        this.nombre_comercial = nombre_comercial;
        this.presentacion = presentacion;
        this.laboratorio = laboratorio;
        this.fecha_caducidad = fecha_caducidad;
        this.costo_med = costo_med;
        this.no_existencia = no_existencia;
        this.total_contenido = total_contenido;
        this.id_tpm = id_tpm;
    }

    // Getters y Setters
    public int getId_med() { return id_med; }
    public void setId_med(int id_med) { this.id_med = id_med; }

    public int getLote() { return lote; }
    public void setLote(int lote) { this.lote = lote; }

    public String getNombre_comercial() { return nombre_comercial; }
    public void setNombre_comercial(String nombre_comercial) { this.nombre_comercial = nombre_comercial; }

    public String getPresentacion() { return presentacion; }
    public void setPresentacion(String presentacion) { this.presentacion = presentacion; }

    public String getLaboratorio() { return laboratorio; }
    public void setLaboratorio(String laboratorio) { this.laboratorio = laboratorio; }

    public Date getFecha_caducidad() { return fecha_caducidad; }
    public void setFecha_caducidad(Date fecha_caducidad) { this.fecha_caducidad = fecha_caducidad; }

    public double getCosto_med() { return costo_med; }
    public void setCosto_med(double costo_med) { this.costo_med = costo_med; }

    public int getNo_existencia() { return no_existencia; }
    public void setNo_existencia(int no_existencia) { this.no_existencia = no_existencia; }

    public int getTotal_contenido() { return total_contenido; }
    public void setTotal_contenido(int total_contenido) { this.total_contenido = total_contenido; }

    public int getId_tpm() { return id_tpm; }
    public void setId_tpm(int id_tpm) { this.id_tpm = id_tpm; }
    
}
