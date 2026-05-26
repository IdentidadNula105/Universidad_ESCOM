// D:/ESCOM/TeoriaDeCompu/Practica5/AFN01.txt

package practica5;

import java.util.Scanner;

/**
 *
 * @author ozopo
 */
public class Practica5 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        Scanner leer = new Scanner(System.in);
        
        System.out.println("Ingresa la ruta del archivo:");
        String ruta = leer.nextLine();
        
        Automata automata = new Automata();
        
        automata.cargar(ruta);
        Automata afd = automata.convertir();
        
        automata.mostrar();
        afd.mostrar();
        
        automata.guardarJFF("C:/Users/diaza/Desktop/Universidad_ESCOM/S4/Teoria_Computacion/Practica5/AFN.jff");
        afd.guardarJFF("C:/Users/diaza/Desktop/Universidad_ESCOM/S4/Teoria_Computacion/Practica5/AFD.jff");
    }
    
}