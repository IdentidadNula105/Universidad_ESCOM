/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package practica3_pp;

/**
 *
 * @author diaza
 */
public class Base extends Jugador{
    private String estrategia;
    
    public Base(String nom, int noj, double alt, double pes, String est){
        super(nom, noj, alt, pes);
        this.estrategia = est;
    }
    
    public void CrearEstrategia(String estr){
        this.estrategia = estr;
    }
    
    public String consultarEstrategia(){
        return this.estrategia;
    }
    
    @Override
    protected void MostrarInfoJug(){
        System.out.println("Nombre: "+super.Nombre);
        System.out.println("Numero de jugador: "+super.No_jugador);
        System.out.println("Altura: "+super.Altura);
        System.out.println("Peso: "+super.Peso);
        System.out.println("Numero de anotaciones: "+super.anotacion);
        System.out.println("Numero de pases: "+super.pase);
        System.out.println("Numero de asistencias: "+super.asistencia);
        System.out.println("Estrategia de equipo: "+this.estrategia);
        String estado = (this.estado == 1)?"Jugando":"En banca";
        System.out.println("Estado: "+estado);
    }
}
