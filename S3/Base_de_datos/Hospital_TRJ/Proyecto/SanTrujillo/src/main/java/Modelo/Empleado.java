/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

import java.sql.Date;

/**
 *
 * @author diaza
 */
public class Empleado extends Usuario{
    private int idemp;
    private int idpue;
    private int idtpcont;
    private int edad;
    private int turno;
    private double salario;
    private String puesto;
    private Date Fechcont;
    private String rfc;
    private String nss;
    private String turnoString;
    private String tpcont;
    private String listdia[];
    private String listhorini[];
    private String listhorfin[];
    
    public Empleado() {
    }

    public Empleado(int idpue, int idtpcont, int turno, Date Fechcont, String rfc, String nss, String[] listdia) {
        this.idpue = idpue;
        this.idtpcont = idtpcont;
        this.turno = turno;
        this.Fechcont = Fechcont;
        this.rfc = rfc;
        this.nss = nss;
        this.listdia = listdia;
    }
    
    public Empleado(int idemp, int edad, int turno, double salario, String puesto, Date Fechcont, String email, String password, int tipousu, int idusu) {
        super(email, password, tipousu, idusu);
        this.idemp = idemp;
        this.edad = edad;
        this.turno = turno;
        this.salario = salario;
        this.puesto = puesto;
        this.Fechcont = Fechcont;
    }

    public int getIdemp() {
        return idemp;
    }

    public void setIdemp(int idemp) {
        this.idemp = idemp;
    }

    public int getIdpue() {
        return idpue;
    }

    public void setIdpue(int idpue) {
        this.idpue = idpue;
    }

    public int getIdtpcont() {
        return idtpcont;
    }

    public void setIdtpcont(int idtpcont) {
        this.idtpcont = idtpcont;
    }
    
    
    
    public int getEdad() {
        return edad;
    }

    public void setEdad(int edad) {
        this.edad = edad;
    }

    public String getRfc() {
        return rfc;
    }

    public void setRfc(String rfc) {
        this.rfc = rfc;
    }

    public String getNss() {
        return nss;
    }

    public void setNss(String nss) {
        this.nss = nss;
    }

    public String getTurnoString() {
        return turnoString;
    }

    public void setTurnoString(String turnoString) {
        this.turnoString = turnoString;
    }

    public String getTpcont() {
        return tpcont;
    }

    public void setTpcont(String tpcont) {
        this.tpcont = tpcont;
    }
    
    

    public int getTurno() {
        return turno;
    }

    public void setTurno(int turno) {
        this.turno = turno;
    }

    public double getSalario() {
        return salario;
    }

    public void setSalario(double salario) {
        this.salario = salario;
    }

    public String getPuesto() {
        return puesto;
    }

    public void setPuesto(String puesto) {
        this.puesto = puesto;
    }

    public Date getFechcont() {
        return Fechcont;
    }

    public void setFechcont(Date Fechcont) {
        this.Fechcont = Fechcont;
    }

    public String[] getListdia() {
        return listdia;
    }

    public void setListdia(String[] listdia) {
        this.listdia = listdia;
    }

    public String[] getListhorini() {
        return listhorini;
    }

    public void setListhorini(String[] listhorini) {
        this.listhorini = listhorini;
    }

    public String[] getListhorfin() {
        return listhorfin;
    }

    public void setListhorfin(String[] listhorfin) {
        this.listhorfin = listhorfin;
    }
    
    
}
