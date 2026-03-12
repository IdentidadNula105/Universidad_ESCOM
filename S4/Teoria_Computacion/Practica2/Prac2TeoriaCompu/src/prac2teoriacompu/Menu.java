/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package prac2teoriacompu;

import java.util.Scanner;

/**
 *
 * @author ozopo
 */
public class Menu {
    
    private int l;
    
    public void mostrar(){
        System.out.println("\n1. Union");
        System.out.println("2. Concatenacion");
        System.out.println("3. Potencia");
        System.out.println("4. Cerradura positiva");
        System.out.println("5. Cerradura de Kleene");
        System.out.println("6. Reflexion");
        System.out.println("0. Salir\n");
        System.out.print("Seleccione una opcion: ");
    }
    
    public int leerSeleccionLenguaje(int n){
        Scanner leer = new Scanner(System.in);
        
        do {
            System.out.print("Seleccione el " + ( n == 0 ? "" : ((n == 1) ? "primer " : "segundo ")) + "lenguaje ( 1 | 2 | 3 ): ");
            l = leer.nextInt();
            if (l < 1 || l > 3) {
                System.out.println("Opcion invalida, solo se puede elegir 1, 2 o 3\n");
            }
        } while (l < 1 || l > 3);
        
        return l;
    }
    
    public int leerPotencia(){
        Scanner leer = new Scanner(System.in);
        int potencia;
        
        do {
            System.out.print("Ingrese la potencia (de -5 a 8): ");
            potencia = leer.nextInt();
            if (potencia < -5 || potencia > 8) {
                System.out.println("Potencia invalida\n");
            }
        } while (potencia < -5 || potencia > 8);
        
        return potencia;
    }
    
    public int leerPotenciaCerrPos(){
        Scanner leer = new Scanner(System.in);
        int potencia = 0;
        do{
            System.out.println("Ingrese la potencia máxima de su cerradura positiva: ");
            potencia = leer.nextInt();
            if(potencia<0) System.out.println("Potencia inválida<\n");
        }while(potencia<0);
        
        return potencia;
    }
}
