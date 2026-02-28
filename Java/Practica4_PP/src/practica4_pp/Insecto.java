/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package practica4_pp;

/**
 *
 * @author diaza
 */
public class Insecto extends Animal{
    boolean vuelo;

    public Insecto(boolean vuelo, String especie, String nombre, float peso, int no_jaula) {
        super(especie, nombre, peso, no_jaula);
        this.vuelo = vuelo;
    }    
    
    public String queAnimalEres(){
        String volar = (vuelo)?"\nVuelo":"\nNo vuelo";
        String mensaje = "\nSoy un "+this.especie
                + "\nMi nombre es "+this.nombre
                + "\nPeso "+this.peso+" kg"
                + "\nMi numero de jaula es "+this.no_jaula
                + volar;
        return mensaje;
    }
}
