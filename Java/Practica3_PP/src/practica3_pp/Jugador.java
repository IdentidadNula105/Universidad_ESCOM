/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package practica3_pp;

/**
 *
 * @author diaza
 */
public class Jugador {
    protected String Nombre;
    protected int No_jugador;
    protected double Altura;
    protected double Peso;
    protected int pase;
    protected int asistencia;
    protected int anotacion;
    protected int estado;
    
    protected Jugador(String nom, int nojug, double alt, double pes){
        this.Nombre = nom;
        this.No_jugador = nojug;
        this.Altura = alt;
        this.Peso = pes;
        this.anotacion = 0;
        this.asistencia = 0;
        this.estado = 1;
    }
    
    protected String mostrarNombre(){
        return this.Nombre;
    }
    
    protected int mostrarNoJug(){
        return this.No_jugador;
    }
    
    protected double mostrarAltura(){
        return this.Altura;
    }
    
    protected double mostrarPeso(){
        return this.Peso;
    }
    
    protected double mostrarAsistencia(){
        return this.asistencia;
    }
    
    protected double mostrarPase(){
        return this.pase;
    }
    
    protected double mostrarAnotacion(){
        return this.anotacion;
    }
    
    protected void Asistencia(){
        this.asistencia++;
    }
    
    protected void Anotar(){
        this.anotacion++;
    }
    
    protected void Asistencia(int n){
        this.asistencia += n;
    }
    
    protected void Anotar(int n){
        this.anotacion+= n;
    }
    
    protected int Estado(){
        return this.estado;
    }
    
    protected void CambiarEstado(){
        if(this.estado == 1)
            this.estado = 0;
        else 
            this.estado = 1;
    }
    
    protected void MostrarInfoJug(){
        System.out.println("Nombre: "+this.Nombre);
        System.out.println("Numero de jugador: "+this.No_jugador);
        System.out.println("Altura: "+this.Altura);
        System.out.println("Peso: "+this.Peso);
        System.out.println("Numero de anotaciones: "+this.anotacion);
        System.out.println("Numero de pases: "+this.pase);
        System.out.println("Numero de asistencias: "+this.asistencia);
        String estado = (this.estado == 1)?"Jugando":"En banca";
        System.out.println("Estado: "+estado);
    }
    
    protected void PasarBalon(Jugador jug){
        this.pase++;
        System.out.println(this.Nombre+" se la pasa a "+jug.Nombre);
    }
}
