/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package practica4_pp;

/**
 *
 * @author diaza
 */
public class Ave extends Animal{
    String colorplum;

    public Ave(String colorplum, String especie, String nombre, float peso, int no_jaula) {
        super(especie, nombre, peso, no_jaula);
        this.colorplum = colorplum;
    }
    
    
    
    public String queAnimalEres(){
        String mensaje = "\nSoy un "+this.especie
                + "\nMi nombre es "+this.nombre
                + "\nPeso "+this.peso+" kg"
                + "\nMi numero de jaula es "+this.no_jaula
                + "\nMi plumaje es de color "+this.colorplum;
        return mensaje;
    }
}
