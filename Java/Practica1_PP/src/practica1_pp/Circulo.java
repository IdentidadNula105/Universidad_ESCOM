/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package practica1_pp;

/**
 *
 * @author diaza
 */
public class Circulo {
    double radio;
    
    Circulo(double r){
        radio = r;
    }
    
    double AreaCir(){
        return radio* radio * 3.1416;
    }
}
