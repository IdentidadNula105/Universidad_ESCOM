/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package practica3_pp;

/**
 *
 * @author diaza
 */
public class Ala extends Jugador{
    private int tipoala;
    private int no_tirolibre;
    
    public Ala(String nom, int nojug, double alt, double pes, int tipoala, int tirolibre) {
        super(nom, nojug, alt, pes);
        this.no_tirolibre = tirolibre;
        if(tipoala == 0 || tipoala == 1)
            this.tipoala = tipoala;
        else 
            this.tipoala = 0;
        this.no_tirolibre = 0;
    }
    
    public String mostrarTipoAla(){
        if(this.tipoala == 0)
            return "Soy ala derecha";
        
        return "Soy ala izquiera";
    }
    
    public int mostrarTiroLibre(){
        return this.no_tirolibre;
    }
    
    public void TiroLibre(){
        this.no_tirolibre++;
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
        System.out.println("Numero de tiros libres: "+this.no_tirolibre);
        String estado = (this.estado == 1)?"Jugando":"En banca";
        System.out.println("Estado: "+estado);
    }
    
}
