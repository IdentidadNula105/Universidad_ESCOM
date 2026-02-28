/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

import java.sql.Date;
import java.sql.Time;

/**
 *
 * @author diaza
 */
public class Usuario {
    private String email;
    private String password;
    private int tipousu;
    private int idusu;
    private int id_pac;
    private int id_doc;
    private int id_esp;
    private String nombre1;
    private String nombre2;
    private String appat;
    private String apmat;
    private String curp;
    private String etcString;
    private int estadocivil;
    private Date fechanaci;
    private String telef;
    private int sexo;
    private Time hora_salida;
    private Time hora_entrada;
    private String dia;
    private String alergias;
    private double peso;
    private double estatura;
    private String tipo_sangre;

    public Usuario(){
    }
    
    public Usuario(String email, String password, int tipousu, int idusu) {
        this.email = email;
        this.password = password;
        this.tipousu = tipousu;
        this.idusu = idusu;
    } 

    public Usuario(String email, String password, int tipousu, String nombre1, String nombre2, String appat, String apmat, String curp, int estadocivil, Date fechanaci, String telef, int sexo) {
        this.email = email;
        this.password = password;
        this.tipousu = tipousu;
        this.nombre1 = nombre1;
        this.nombre2 = nombre2;
        this.appat = appat;
        this.apmat = apmat;
        this.curp = curp;
        this.estadocivil = estadocivil;
        this.fechanaci = fechanaci;
        this.telef = telef;
        this.sexo = sexo;
    }

    public String getEtcString() {
        return etcString;
    }

    public void setEtcString(String etcString) {
        this.etcString = etcString;
    }

    public String getNombre1() {
        return nombre1;
    }

    public void setNombre1(String nombre1) {
        this.nombre1 = nombre1;
    }

    public String getNombre2() {
        return nombre2;
    }

    public void setNombre2(String nombre2) {
        this.nombre2 = nombre2;
    }

    public String getAppat() {
        return appat;
    }

    public void setAppat(String appat) {
        this.appat = appat;
    }

    public String getApmat() {
        return apmat;
    }

    public void setApmat(String apmat) {
        this.apmat = apmat;
    }

    public String getCurp() {
        return curp;
    }

    public void setCurp(String curp) {
        this.curp = curp;
    }

    public int getEstadocivil() {
        return estadocivil;
    }

    public void setEstadocivil(int estadocivil) {
        this.estadocivil = estadocivil;
    }

    public Date getFechanaci() {
        return fechanaci;
    }

    public void setFechanaciDate(Date fechanaci) {
        this.fechanaci = fechanaci;
    }

    public String getTelef() {
        return telef;
    }

    public void setTelef(String telef) {
        this.telef = telef;
    }

    public int getSexo() {
        return sexo;
    }

    public void setSexo(int sexo) {
        this.sexo = sexo;
    }
    
    
    
    public int getId_esp() {
        return id_esp;
    }

    public Time getHora_salida() {
        return hora_salida;
    }

    public void setHora_salida(Time hora_salida) {
        this.hora_salida = hora_salida;
    }

    public Time getHora_entrada() {
        return hora_entrada;
    }

    public void setHora_entrada(Time hora_entrada) {
        this.hora_entrada = hora_entrada;
    }

    public String getDia() {
        return dia;
    }

    public void setDia(String dia) {
        this.dia = dia;
    }
    
    public void setId_esp(int id_esp) {
        this.id_esp = id_esp;
    }

    public int getIdusu() {
        return idusu;
    }

    public void setIdusu(int idusu) {
        this.idusu = idusu;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public int getTipousu() {
        return tipousu;
    }

    public void setTipousu(int tipousu) {
        this.tipousu = tipousu;
    }

    public int getId_doc() {
        return id_doc;
    }

    public void setId_doc(int id_doc) {
        this.id_doc = id_doc;
    }

    public int getId_pac() {
        return id_pac;
    }

    public void setId_pac(int id_pac) {
        this.id_pac = id_pac;
    }

    public String getAlergias() { return alergias; }
    public void setAlergias(String alergias) { this.alergias = alergias; }

    public double getPeso() { return peso; }
    public void setPeso(double peso) { this.peso = peso; }

    public double getEstatura() { return estatura; }
    public void setEstatura(double estatura) { this.estatura = estatura; }
    public String getTipo_sangre() { return tipo_sangre; }
    public void setTipo_sangre(String tipo_sangre) { this.tipo_sangre = tipo_sangre; }
}


