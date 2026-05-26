package practica5;

import java.io.FileWriter;
import java.io.PrintWriter;
import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;

public class Automata {
    ArrayList<String> estados;
    int e_inicial;
    ArrayList<Integer> estados_finales;
    ArrayList<Character> simbolos;
    ArrayList<Integer>[][] transiciones;

    void cargar(String ruta) {
        estados = new ArrayList<>();
        estados_finales = new ArrayList<>();
        simbolos = new ArrayList<>();

        try (BufferedReader br = new BufferedReader(new FileReader(ruta))) {

            String linea;

            // Leer estados
            if ((linea = br.readLine()) != null) {
                estados.addAll(Arrays.asList(linea.trim().split("\\s+")));
            }

            // Leer estado inicial
            if ((linea = br.readLine()) != null) {
                String nombreInicial = linea.trim();
                e_inicial = estados.indexOf(nombreInicial);

                if (e_inicial == -1) {
                    System.err.println("El estado inicial '" + nombreInicial + "' no existe en la lista de estados.");
                }
            }

            // Leer estados finales
            if ((linea = br.readLine()) != null) {
                String[] nombresFinales = linea.trim().split("\\s+");
                
                for (String nombreFin : nombresFinales) {
                    int indexFinal = estados.indexOf(nombreFin);

                    if (indexFinal != -1) {
                        estados_finales.add(indexFinal);
                    }
                }
            }

            // Leer simbolos
            if ((linea = br.readLine()) != null) {
                String[] partesSimbolos = linea.trim().split("\\s+");
                
                for (String s : partesSimbolos) {
                    if (!s.isEmpty()) {
                        simbolos.add(s.charAt(0));
                    }
                }
            }

            int filas = estados.size();
            int columnas = simbolos.size() + 1;

            transiciones = new ArrayList[filas][columnas];

            for (int i = 0; i < filas; i++) {
                for (int j = 0; j < columnas; j++) {

                    transiciones[i][j] = new ArrayList<>();
                }
            }

            // Leer transiciones
            int filaActual = 0;

            while ((linea = br.readLine()) != null && filaActual < filas) {
                linea = linea.trim();

                if (linea.isEmpty())
                    continue;

                String[] columnasLinea = linea.split("\\s+");

                for (int colActual = 0; colActual < columnasLinea.length && colActual < columnas; colActual++) {
                    String celda = columnasLinea[colActual];

                    if (celda.equals("-") || celda.isEmpty()) {
                        continue;
                    }

                    String[] estadosDestino = celda.split(",");

                    for (String estDest : estadosDestino) {
                        int indexDestino = estados.indexOf(estDest.trim());

                        if (indexDestino != -1) {
                            transiciones[filaActual][colActual].add(indexDestino);
                        }
                    }
                }
                filaActual++;
            }

            System.out.println("Automata cargado");

        } catch (IOException e) {
            System.err.println("Error al leer el archivo: " + e.getMessage());
        }
    }
     
    
    // C_e
    private ArrayList<Integer> clausuraEpsilon(ArrayList<Integer> conjEstados) {
        ArrayList<Integer> clausura = new ArrayList<>(conjEstados);
        int colEpsilon = simbolos.size();

        for (int i = 0; i < clausura.size(); i++) {
            int estado = clausura.get(i);
            for (int t : transiciones[estado][colEpsilon]) {
                if (!clausura.contains(t)) {
                    clausura.add(t);
                }
            }
        }
        return clausura;
    }
    
    
    private ArrayList<Integer> mover(ArrayList<Integer> conjEstados, int colSimbolo) {
        ArrayList<Integer> resultado = new ArrayList<>();
        for (int estado : conjEstados) {
            for (int t : transiciones[estado][colSimbolo]) {
                if (!resultado.contains(t)) {
                    resultado.add(t);
                }
            }
        }
        return resultado;
    }

    
    Automata convertir() {

        ArrayList<ArrayList<Integer>> conjuntosAFD = new ArrayList<>();
        ArrayList<String> nombresAFD = new ArrayList<>();
        ArrayList<String[]> transicionesAFD = new ArrayList<>();

        int numSimbolos = simbolos.size();
        char nombreLetra = 'A';

        ArrayList<Integer> estadoInicial = new ArrayList<>();
        estadoInicial.add(e_inicial);
        
        conjuntosAFD.add(clausuraEpsilon(estadoInicial));
        nombresAFD.add(String.valueOf(nombreLetra));
        nombreLetra++;

        for (int i = 0; i < conjuntosAFD.size(); i++) {
            ArrayList<Integer> actual = conjuntosAFD.get(i);
            
            // aux
            String[] filaTrans = new String[numSimbolos];

            for (int simbolo = 0; simbolo < numSimbolos; simbolo++) {
                // Ir_A
                ArrayList<Integer> nuevoCjto = clausuraEpsilon(mover(actual, simbolo));

                if (nuevoCjto.isEmpty()) {
                    filaTrans[simbolo] = "λ";
                    
                } else{
                    if (!conjuntosAFD.contains(nuevoCjto)) {
                        conjuntosAFD.add(nuevoCjto);
                        nombresAFD.add(String.valueOf(nombreLetra));
                        nombreLetra++;
                    }
                    filaTrans[simbolo] = nombresAFD.get(conjuntosAFD.indexOf(nuevoCjto));
                }
            }
            transicionesAFD.add(filaTrans);
        }


        Automata afd = new Automata();

        afd.estados = new ArrayList<>(nombresAFD);
        afd.simbolos = new ArrayList<>(simbolos);
        afd.e_inicial = 0;
        afd.estados_finales = new ArrayList<>();
        for (int i = 0; i < conjuntosAFD.size(); i++) {
            for (int ef : estados_finales) {
                if (conjuntosAFD.get(i).contains(ef)) {
                    afd.estados_finales.add(i);
                    break;
                }
            }
        }
        afd.transiciones = new ArrayList[afd.estados.size()][numSimbolos];
        for (int i = 0; i < afd.estados.size(); i++) {
            for (int col = 0; col < numSimbolos; col++) {
                afd.transiciones[i][col] = new ArrayList<>();
                String dest = transicionesAFD.get(i)[col];
                
                if (!dest.equals("λ")) {
                    afd.transiciones[i][col].add(afd.estados.indexOf(dest));
                }
            }
        }

        return afd;
    }

    
    public void mostrar() {
        System.out.println("\n----------------------");
        System.out.println("Estados: " + estados);
        System.out.println("Estado inicial: " + estados.get(e_inicial));

        ArrayList<String> finalesNombres = new ArrayList<>();
        for (int idx : estados_finales) {
            finalesNombres.add(estados.get(idx));
        }
        System.out.println("Estados finales: " + finalesNombres);
        System.out.println("Alfabeto: " + simbolos);

        System.out.println("\nTRANSICIONES:");
        System.out.print("\t\t");
        for (char s : simbolos) {
            System.out.print(s + "\t\t");
        }
            
        boolean tieneEpsilon = (transiciones[0].length > simbolos.size());
            
        if (tieneEpsilon)
            System.out.print("epsilon");
            
        System.out.println();

        for (int i = 0; i < estados.size(); i++) {

            System.out.print(estados.get(i) + "\t\t");

            for (int j = 0; j < transiciones[i].length; j++) {
                ArrayList<Integer> destinos = transiciones[i][j];
                if (destinos.isEmpty()) {
                    System.out.print("λ\t\t");
                } else {
                    ArrayList<String> destNombres = new ArrayList<>();
                    for (int d : destinos) {
                        destNombres.add(estados.get(d));
                    }
                    System.out.print(destNombres + "\t\t");
                }
            }
            System.out.println();
        }
        System.out.println("----------------------\n");
    }
    

    public void guardarJFF(String rutaDestino) {
        try (PrintWriter pw = new PrintWriter(new FileWriter(rutaDestino))) {
            pw.println("<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\"?>");
            pw.println("<structure>");
            pw.println("\t<type>fa</type>");
            pw.println("\t<automaton>");

            int numEstadosReales = estados.size();
            boolean esAFD = (transiciones[0].length == simbolos.size()); 
            int idEstadoLambda = numEstadosReales; 

            for (int i = 0; i < numEstadosReales; i++) {
                pw.println("\t\t<state id=\"" + i + "\" name=\"" + estados.get(i) + "\">");

                double x = 100 + (i * 120) % 500;
                double y = 150 + (i / 4) * 120;
                pw.println("\t\t\t<x>" + x + "</x>");
                pw.println("\t\t\t<y>" + y + "</y>");

                if (i == e_inicial) {
                    pw.println("\t\t\t<initial/>");
                }
                if (estados_finales.contains(i)) {
                    pw.println("\t\t\t<final/>");
                }
                pw.println("\t\t</state>");
            }

            if (esAFD) {
                pw.println("\t\t<state id=\"" + idEstadoLambda + "\" name=\"λ\">");
                pw.println("\t\t\t<x>350</x>"); 
                pw.println("\t\t\t<y>450</y>");
                pw.println("\t\t</state>");
            }

            for (int i = 0; i < numEstadosReales; i++) {
                for (int j = 0; j < transiciones[i].length; j++) {
                    ArrayList<Integer> destinos = transiciones[i][j];

                    String simboloTrans;
                    if (j < simbolos.size()) {
                        simboloTrans = String.valueOf(simbolos.get(j));
                    } else {
                        simboloTrans = ""; 
                    }

                    if (destinos.isEmpty() && esAFD) {
                        pw.println("\t\t<transition>");
                        pw.println("\t\t\t<from>" + i + "</from>");
                        pw.println("\t\t\t<to>" + idEstadoLambda + "</to>");
                        pw.println("\t\t\t<read>" + simboloTrans + "</read>");
                        pw.println("\t\t</transition>");
                    } 
                    else {
                        for (int dest : destinos) {
                            pw.println("\t\t<transition>");
                            pw.println("\t\t\t<from>" + i + "</from>");
                            pw.println("\t\t\t<to>" + dest + "</to>");

                            if (simboloTrans.isEmpty()) {
                                pw.println("\t\t\t<read/>"); 
                            } else {
                                pw.println("\t\t\t<read>" + simboloTrans + "</read>");
                            }
                            pw.println("\t\t</transition>");
                        }
                    }
                }
            }

            if (esAFD) {
                for (char s : simbolos) {
                    pw.println("\t\t<transition>");
                    pw.println("\t\t\t<from>" + idEstadoLambda + "</from>");
                    pw.println("\t\t\t<to>" + idEstadoLambda + "</to>");
                    pw.println("\t\t\t<read>" + s + "</read>");
                    pw.println("\t\t</transition>");
                }
            }

            pw.println("\t</automaton>");
            pw.println("</structure>");

            System.out.println("Archivo JFLAP guardado: " + rutaDestino);

        } catch (IOException e) {
            System.err.println("Error al crear el archivo JFLAP: " + e.getMessage());
        }
    }
}