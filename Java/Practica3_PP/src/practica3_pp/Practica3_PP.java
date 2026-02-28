/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Main.java to edit this template
 */
package practica3_pp;

/**
 *
 * @author diaza
 */
public class Practica3_PP {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Base bas = new Base("Perez San Carlos", 14, 1.78, 98.9, "Formacion estándar 3-2");
        Ala alizq = new Ala("Diego Reyes Salazar", 8, 1.99, 105.3, 0, 9);
        Ala alder = new Ala("Alicia Dominguez Escobedo", 10, 1.70, 80.1, 1, 12);
        Poste pos = new Poste("Chavez Ramirez de la Paz", 5, 2.01, 100, 2, 4);
        Suplente sup = new Suplente("Miriam a la Torre Gonzales", 7, 1.85, 80.0);
        
        bas.Anotar(5);
        bas.Asistencia(8);
        
        alizq.Anotar(12);
        alizq.Asistencia(2);
        
        alder.Anotar(4);
        alder.Asistencia(5);
        
        pos.Anotar(10);
        pos.Asistencia(15);
        
        sup.Anotar(1);
        sup.Asistencia(2);
        
        Equipo equip1 = new Equipo(bas, alizq, alder, pos, sup, "RedWolf67", 10);
        
        equip1.MostrarInformacionEquipo();
    }
    
}
