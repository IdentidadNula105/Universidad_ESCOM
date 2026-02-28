/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

import java.sql.Date;
import java.sql.Time;

/**
 *
 * @author ozopo
 */
public class Cita {
    
    private int folio_cita;
    private int id_pac;
    private int id_doc;
    private double total;
    private double costo;
    private double IVA;
    private int estatus;
    private String textoEstatus;
    private String estatusString;
    private String motivo;
    private String nombreCompletoDoctor;
    private String nombreEspecialidad;
    private int consultorio;
    private Date fecha_cita;
    private Time hora_cita;
    private Date fecha_reg;
    private Time hora_reg;
    private String nombreCompletoPaciente;
    private int horasFaltantes;

    public Cita() {
    }

    public Cita(int id_pac, int id_doc, Date fecha_cita, Time hora_cita, int estatus, Date fecha_reg) {
        this.id_pac = id_pac;
        this.id_doc = id_doc;
        this.fecha_cita = fecha_cita;
        this.hora_cita = hora_cita;
        this.fecha_reg = fecha_reg;
        this.estatus = estatus;
    }
    
    public Cita(int id_pac, int id_doc, Date fecha_cita, Time hora_cita, int estatus, String motivo) {
        this.id_pac = id_pac;
        this.id_doc = id_doc;
        this.fecha_cita = fecha_cita;
        this.hora_cita = hora_cita;
        this.estatus = estatus;
        this.motivo = motivo;
    }
    
     public Cita(int id_pac, int id_doc, Date fecha_cita, Time hora_cita, String motivo) {
        this.id_pac = id_pac;
        this.id_doc = id_doc;
        this.fecha_cita = fecha_cita;
        this.hora_cita = hora_cita;
        this.motivo = motivo;
    }

    public Cita(int folio_cita, int id_pac, int id_doc, Date fecha_cita, Time hora_cita, Date fecha_reg) {
        this.folio_cita = folio_cita;
        this.id_pac = id_pac;
        this.id_doc = id_doc;
        this.fecha_cita = fecha_cita;
        this.hora_cita = hora_cita;
        this.fecha_reg = fecha_reg;
    }
    
    public Date getFecha_reg() {
        return fecha_reg;
    }

    public void setFecha_reg(Date fecha_reg) {
        this.fecha_reg = fecha_reg;
    }

    public int getFolio_cita() {
        return folio_cita;
    }

    public void setFolio_cita(int folio_cita) {
        this.folio_cita = folio_cita;
    }

    public int getId_pac() {
        return id_pac;
    }

    public String getTextoEstatus() {
        return textoEstatus;
    }

    public void setTextoEstatus(String textoEstatus) {
        this.textoEstatus = textoEstatus;
    }

    public int getHorasFaltantes() {
        return horasFaltantes;
    }

    public void setHorasFaltantes(int horasFaltantes) {
        this.horasFaltantes = horasFaltantes;
    }
    
    
    
    public String getMotivo() {
        return motivo;
    }

    public void setMotivo(String motivo) {
        this.motivo = motivo;
    }

    public void setId_pac(int id_pac) {
        this.id_pac = id_pac;
    }    

    public int getId_doc() {
        return id_doc;
    }

    public void setId_doc(int id_doc) {
        this.id_doc = id_doc;
    }

    public Date getFecha_cita() {
        return fecha_cita;
    }

    public void setFecha_cita(Date fecha_cita) {
        this.fecha_cita = fecha_cita;
    }

    public Time getHora_cita() {
        return hora_cita;
    }

    public void setHora_cita(Time hora_cita) {
        this.hora_cita = hora_cita;
    }

    public int getEstatus() {
        return estatus;
    }

    public void setEstatus(int estatus) {
        this.estatus = estatus;
    }

    public String getNombreCompletoDoctor() {
        return nombreCompletoDoctor;
    }

    public void setNombreCompletoDoctor(String nombreCompletoDoctor) {
        this.nombreCompletoDoctor = nombreCompletoDoctor;
    }

    public String getNombreEspecialidad() {
        return nombreEspecialidad;
    }

    public void setNombreEspecialidad(String nombreEspecialidad) {
        this.nombreEspecialidad = nombreEspecialidad;
    }

    public int getConsultorio() {
        return consultorio;
    }

    public void setConsultorio(int consultorio) {
        this.consultorio = consultorio;
    }

    public Time getHora_reg() {
        return hora_reg;
    }

    public void setHora_reg(Time hora_reg) {
        this.hora_reg = hora_reg;
    }

    public double getCosto() {
        return costo;
    }

    public void setCosto(double costo) {
        this.costo = costo;
    }

    public double getIVA() {
        return IVA;
    }

    public void setIVA(double IVA) {
        this.IVA = IVA;
    }

    public double getTotal() {
        return total;
    }

    public void setTotal(double total) {
        this.total = total;
    }

    public String getEstatusString() {
        return estatusString;
    }

    public void setEstatusString(String estatusString) {
        this.estatusString = estatusString;
    }

    public String getNombreCompletoPaciente() {
        return nombreCompletoPaciente;
    }

    public void setNombreCompletoPaciente(String nombreCompletoPaciente) {
        this.nombreCompletoPaciente = nombreCompletoPaciente;
    }
}
