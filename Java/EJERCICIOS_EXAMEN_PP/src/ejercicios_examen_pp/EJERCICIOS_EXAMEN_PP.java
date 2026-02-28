/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Main.java to edit this template
 */
package ejercicios_examen_pp;

/**
 *
 * @author diaza
 */
public class EJERCICIOS_EXAMEN_PP {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Perro p = new Perro();
        Gato g = new Gato();
        
        hablar(p);
    }
   
    public static <I> void  hablar(I mam){
        ((Mamifero)mam).hacerRuido();
    }
    
}
