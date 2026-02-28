/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

/**
 *
 * @author diaza
 */
public class Doctor {
    private int iddoc;
    private String ced;
    private String inst;
    private String esp;
    private int idesp;
    private int idcons;
    private String cons;
    
    public Doctor(){
        
    }

    public Doctor(String ced, String inst, int idesp, int idcons) {
        this.ced = ced;
        this.inst = inst;
        this.idesp = idesp;
        this.idcons = idcons;
    }

    public int getIddoc() {
        return iddoc;
    }

    public void setIddoc(int iddoc) {
        this.iddoc = iddoc;
    }
    
    public int getIdesp() {
        return idesp;
    }

    public void setIdesp(int idesp) {
        this.idesp = idesp;
    }
    
    public String getCed() {
        return ced;
    }

    public void setCed(String ced) {
        this.ced = ced;
    }

    public String getInst() {
        return inst;
    }

    public int getIdcons() {
        return idcons;
    }

    public void setIdcons(int idcons) {
        this.idcons = idcons;
    }
    
    public void setInst(String inst) {
        this.inst = inst;
    }

    public String getEsp() {
        return esp;
    }

    public void setEsp(String esp) {
        this.esp = esp;
    }

    public String getCons() {
        return cons;
    }

    public void setCons(String cons) {
        this.cons = cons;
    }
    
    
}
