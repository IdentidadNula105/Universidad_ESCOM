
package Modelo;

public class Consultorio {
    int id_cons;
    int no_piso;
    int no_consultorio;
    int no_edificio;
    boolean disponibilidad;

    public Consultorio() { }

    public int getId_cons() { return id_cons; }
    public void setId_cons(int id_cons) { this.id_cons = id_cons; }

    public int getNo_piso() { return no_piso; }
    public void setNo_piso(int no_piso) { this.no_piso = no_piso; }

    public int getNo_consultorio() { return no_consultorio; }
    public void setNo_consultorio(int no_consultorio) { this.no_consultorio = no_consultorio; }

    public int getNo_edificio() { return no_edificio; }
    public void setNo_edificio(int no_edificio) { this.no_edificio = no_edificio; }
    
    public boolean isDisponibilidad() { return disponibilidad; }
    public void setDisponibilidad(boolean disponibilidad) { this.disponibilidad = disponibilidad; }
}
