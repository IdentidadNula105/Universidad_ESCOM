/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package practica3_pp;

/**
 *
 * @author diaza
 */
public class Equipo {
    private Base base;
    private Ala alaizq;
    private Ala alader;
    private Poste poste;
    private Suplente suplente;
    private String nom_equip;
    private int partidos_ganados;

    public Equipo(Base base, Ala alaizq, Ala alader, Poste poste, Suplente suplente, String nom_equip, int partidos_ganados) {
        this.base = base;
        this.alaizq = alaizq;
        this.alader = alader;
        this.poste = poste;
        this.suplente = suplente;
        this.nom_equip = nom_equip;
        this.partidos_ganados = partidos_ganados;
    }

   public void MostrarInformacionEquipo(){
       System.out.println("Equipo "+this.nom_equip);
       System.out.println("Partidas ganadas: "+this.partidos_ganados);
       System.out.println("\n");
       System.out.println("Base");
       this.base.MostrarInfoJug();
       System.out.println("\n");
       System.out.println("Ala izquierda");
       this.alaizq.MostrarInfoJug();
       System.out.println("\n");
       System.out.println("Ala derecha");
       this.alader.MostrarInfoJug();
       System.out.println("\n");
       System.out.println("Poste");
       this.poste.MostrarInfoJug();
       System.out.println("\n");
       System.out.println("Suplente actual");
       this.suplente.MostrarInfoJug();
   }
    
    
}
