/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Main.java to edit this template
 */
package prac2teoriacompu;

import java.util.Scanner;


public class Main {

    public static void main(String[] args) {
        
        Scanner leer = new Scanner(System.in);
        int opcion, l1, l2, potencia;
        Menu menu = new Menu();
        Lenguaje[] lenguajes = new Lenguaje[3];
        
        for (int i = 0; i < lenguajes.length; i++) {
            lenguajes[i] = new Lenguaje();
            lenguajes[i].leerRuta();
        }
        
        do {            
            menu.mostrar();
            opcion = leer.nextInt();
            leer.nextLine();
            
            if(opcion != 0){
                System.out.print("Ingresa la ruta del .txt para guardar el resultado: ");
                Lenguaje.rutaResultado = leer.nextLine();
            }
            
            switch (opcion) {
                case 1 -> {     // Union
                    l1 = menu.leerSeleccionLenguaje(1);
                    l2 = menu.leerSeleccionLenguaje(2);

                    lenguajes[l1-1].union(lenguajes[l2-1]);
                }
                case 2 -> {     // Concatenacion
                    l1 = menu.leerSeleccionLenguaje(1);
                    l2 = menu.leerSeleccionLenguaje(2);
                    
                    lenguajes[l1-1].concatenacion(lenguajes[l2-1]);
                }
                case 3 -> {     // Potencia (-5 a 8)
                    l1 = menu.leerSeleccionLenguaje(0);
                    potencia = menu.leerPotencia();
                    
                    lenguajes[l1-1].potencia(potencia);
                }
                case 4 -> {     // Cerradura positiva (Max. 4 potencia)
                    l1 = menu.leerSeleccionLenguaje(0);
                    potencia = menu.leerPotenciaCerrPos();
                    
                    lenguajes[l1-1].cerraduraPositiva(potencia);
                }
                case 5 -> {     // Cerradura de Kleene (Max. 4 potencia)
                    l1 = menu.leerSeleccionLenguaje(0);
                    
                    lenguajes[l1-1].cerraduraKleene(4);
                }
                case 6 -> {     // Reflexion (Potencia = -1)
                    l1 = menu.leerSeleccionLenguaje(0);
                    lenguajes[l1-1].potencia(-1);
                }
                case 0 -> {
                    System.out.println("Hasta luego!");
                }
                default -> System.out.println("Opcion invalida");
            }
        } while (opcion != 0);        
    }
    
}
