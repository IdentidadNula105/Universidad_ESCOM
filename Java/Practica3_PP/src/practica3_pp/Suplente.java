/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package practica3_pp;

/**
 *
 * @author diaza
 */
public class Suplente extends Jugador{
    Jugador jugsup;

    public Suplente(String nom, int nojug, double alt, double pes) {
        super(nom, nojug, alt, pes);
        this.jugsup = null;
        super.estado = 0;
    }
    
    public void AsignarSuplente(Jugador Jugsuplantado){
        this.jugsup = Jugsuplantado;
        jugsup.Estado();
        this.Estado();
    }
    
    public Jugador MostrarSuplente(){
        return this.jugsup;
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
        if(this.jugsup != null)
            System.out.println("Jugador suplantando: "+this.jugsup.Nombre);
        String estado = (this.estado == 1)?"Jugando":"En banca";
        System.out.println("Estado: "+estado);
    }
}
