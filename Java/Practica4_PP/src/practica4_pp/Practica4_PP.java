/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Main.java to edit this template
 */
package practica4_pp;

/**
 *
 * @author diaza
 */
public class Practica4_PP {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Animal perro = new Mamifero("Canino", "Pedro", 10.8f, 5);
        Animal tucan = new Ave("Rojo", "Tucan", "Rogelio", 1.3f, 6);
        Animal araña = new Insecto(true, "Araña", "Trivial", 0.03f, 3);
        
        System.out.println(perro.queAnimalEres());
        System.out.println(tucan.queAnimalEres());
        System.out.println(araña.queAnimalEres());
    }
    
}
