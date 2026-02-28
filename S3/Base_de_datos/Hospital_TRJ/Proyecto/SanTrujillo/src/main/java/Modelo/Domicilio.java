/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

/**
 *
 * @author diaza
 */
public class Domicilio {
    private int iddom;
    private String Pais;
    private String Estado;
    private String Municipio;
    private String Colonia;
    private String CP;
    private String Calle;
    private String Ni;
    private String Ne;

    public Domicilio() {
    }

    public Domicilio(int iddom, String Pais, String Estado, String Municipio, String Colonia, String CP, String Calle, String Ni, String Ne) {
        this.iddom = iddom;
        this.Pais = Pais;
        this.Estado = Estado;
        this.Municipio = Municipio;
        this.Colonia = Colonia;
        this.CP = CP;
        this.Calle = Calle;
        this.Ni = Ni;
        this.Ne = Ne;
    }
    
    public Domicilio(String Pais, String Estado, String Municipio, String Colonia, String CP, String Calle, String Ni, String Ne) {
        this.Pais = Pais;
        this.Estado = Estado;
        this.Municipio = Municipio;
        this.Colonia = Colonia;
        this.CP = CP;
        this.Calle = Calle;
        this.Ni = Ni;
        this.Ne = Ne;
    }

    public int getIddom() {
        return iddom;
    }

    public void setIddom(int iddom) {
        this.iddom = iddom;
    }

    public String getPais() {
        return Pais;
    }

    public void setPais(String Pais) {
        this.Pais = Pais;
    }

    public String getEstado() {
        return Estado;
    }

    public void setEstado(String Estado) {
        this.Estado = Estado;
    }

    public String getMunicipio() {
        return Municipio;
    }

    public void setMunicipio(String Municipio) {
        this.Municipio = Municipio;
    }

    public String getColonia() {
        return Colonia;
    }

    public void setColonia(String Colonia) {
        this.Colonia = Colonia;
    }

    public String getCP() {
        return CP;
    }

    public void setCP(String CP) {
        this.CP = CP;
    }

    public String getCalle() {
        return Calle;
    }

    public void setCalle(String Calle) {
        this.Calle = Calle;
    }

    public String getNi() {
        return Ni;
    }

    public void setNi(String Ni) {
        this.Ni = Ni;
    }

    public String getNe() {
        return Ne;
    }

    public void setNe(String Ne) {
        this.Ne = Ne;
    }
    
    
}
