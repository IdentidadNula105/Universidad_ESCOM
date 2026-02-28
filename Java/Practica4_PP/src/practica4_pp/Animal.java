/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package practica4_pp;

/**
 *
 * @author diaza
 */
public abstract class Animal{
    protected String especie;
    protected String nombre;
    protected float peso;
    protected int no_jaula;

    public Animal(String especie, String nombre, float peso, int no_jaula) {
        this.especie = especie;
        this.nombre = nombre;
        this.peso = peso;
        this.no_jaula = no_jaula;
    }
    
    
    
    abstract String queAnimalEres();
}
