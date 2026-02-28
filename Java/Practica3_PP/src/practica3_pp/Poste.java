/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package practica3_pp;

/**
 *
 * @author diaza
 */
public class Poste extends Jugador{
    private int no_capt_tiro;
    private int no_tirolargo;

    public Poste(String nom, int nojug, double alt, double pes, int no_capt_tiro, int no_tirolargo) {
        super(nom, nojug, alt, pes);
        this.no_capt_tiro = no_capt_tiro;
        this.no_tirolargo = no_tirolargo;
    }
    
    public int mostrarCapturaTiro(){
        return this.no_capt_tiro;
    }
    
    public int mostrarTiroLargo(){
        return this.no_tirolargo;
    }
    
    public void CapturarTiro(){
        no_capt_tiro++;
    }
    
    public void TiroLargo(){
        no_tirolargo++;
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
        System.out.println("Numero de bloqueadas: "+this.no_capt_tiro);
        System.out.println("Numero de tiros largos: "+this.no_tirolargo);
        String estado = (this.estado == 1)?"Jugando":"En banca";
        System.out.println("Estado: "+estado);
    }
}
