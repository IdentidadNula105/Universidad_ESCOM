
package prac2teoriacompu;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileWriter;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.Scanner;
import java.util.Set;
import java.util.TreeSet;

/**
 *
 * @author ozopo
 */
public class Lenguaje {
    
    static int nLenguaje = 0;
    static String rutaResultado;
    private String ruta;
    private final Set<String> palabras = new LinkedHashSet<>();


    public Set<String> getPalabras() {
        return palabras;
    }  
    
    public void union(Lenguaje l2){
        Set<String> resultado = new LinkedHashSet<>();
        resultado.addAll(palabras);
        resultado.addAll(l2.getPalabras());
        
        System.out.println(resultado);
        guardar(resultado);
    }
    
    public void concatenacion(Lenguaje l2){
        Set<String> resultado = new LinkedHashSet<>();
        for(String p1: palabras) for(String p2: l2.getPalabras())
                resultado.add(p1 + p2);
        
        System.out.println(resultado);
        guardar(resultado);
    }
    
    public void potencia(int potencia){
        Set<String> resultado = new LinkedHashSet<>();
        Set<String> aux;
        
        if (potencia >= 0) {
            for (int i = 0; i < potencia; i++) {
                aux = new LinkedHashSet<>();

                for(String p : palabras){
                    if (resultado.isEmpty()) {
                        aux.add(p);
                    } else {
                        for(String r : resultado){
                            aux.add(p + r);
                        }
                    }
                }
                resultado = aux;
            }
        } else {
            Set<String> rev = new LinkedHashSet<>();
            for(String p : palabras){
                rev.add(new StringBuilder(p).reverse().toString());
            }
            for (int i = 0; i > potencia; i--) {
                aux = new LinkedHashSet<>();

                for(String v : rev){
                    if (resultado.isEmpty()) {
                        aux.add(v);
                    } else {
                        for(String r : resultado){
                            aux.add(v + r);
                        }
                    }
                }
                resultado = aux;
            }
        }

        System.out.println(resultado);
        guardar(resultado);
    }
    
    public void cerraduraPositiva(int potencia){
        if(potencia<0) return;
        Set<String> resultadof = new LinkedHashSet<>();
        Set<String>[] resultado = new LinkedHashSet[potencia];
        for(int i=0; i<potencia; i++) resultado[i] = new LinkedHashSet<>();
        
        resultado[0].addAll(palabras);
        resultadof.addAll(resultado[0]);
        
        for(int i=1; i<potencia; i++){
            for(String p1: resultado[i-1]) for(String p2: palabras)
                    resultado[i].add(p1 + p2);
            resultadof.addAll(resultado[i]);
        }
        System.out.println(resultadof);
        guardar(resultadof);
    }
    
    public void cerraduraKleene(int potencia){
        Set<String>[] resultadoPotencias = new LinkedHashSet[potencia];
        Set<String> resultado = new LinkedHashSet<>();
        for (int i = 0; i < resultadoPotencias.length; i++) {
            resultadoPotencias[i] = new LinkedHashSet<>();
        }
        
        Set<String> aux;
        
        resultadoPotencias[0].addAll(palabras);
        for (int j = 1; j < resultadoPotencias.length; j++) {
            aux = new LinkedHashSet<>();
            for(String p : palabras){
                for(String r : resultadoPotencias[j-1]){
                    aux.add(p + r);
                }
            }
            resultadoPotencias[j] = aux;
        }
        
        resultado.add(" ");
        for (int i = 0; i < resultadoPotencias.length; i++) {
            resultado.addAll(resultadoPotencias[i]);
        }
        
        System.out.println(resultado);
        guardar(resultado);
    }
    
    public void reflexion(){
        this.potencia(-1);
    }
    
    
    public void leerRuta(){
        nLenguaje++;
        
        Scanner leer = new Scanner(System.in);
        boolean encontrado = true;
        
        do {            
            try {
                System.out.print("Ingresa la ruta del archivo #" + nLenguaje + ": ");
                ruta = leer.nextLine();

                File archivo = new File(ruta);
                try (Scanner leerArchivos = new Scanner(archivo)) {
                    while (leerArchivos.hasNext()) {
                        palabras.add(leerArchivos.next());
                    }
                }
                encontrado = true;
            
            } catch (FileNotFoundException ex) {
                System.out.println("\nArchivo no encontrado\n");
                encontrado = false;
            }
        } while (!encontrado);
    }
    
    public void guardar(Set<String> resultado){
        try {
            try (PrintWriter pw = new PrintWriter(new FileWriter(rutaResultado))) {
                for (String s : resultado) {
                    pw.write(s + " ");
                }
            }
        } catch (IOException ex) {
            System.out.println("Error al guardar el archivo");
        }
    }
    
}
