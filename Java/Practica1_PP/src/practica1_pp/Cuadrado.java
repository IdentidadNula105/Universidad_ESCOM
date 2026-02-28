/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package practica1_pp;

/**
 *
 * @author diaza
 */
public class Cuadrado {
    double altura;
    double base;
    
    Cuadrado(double b, double a){
        altura = a;
        base = b;
    }
    
    double AreaC(){
        return altura*base;
    }
}
