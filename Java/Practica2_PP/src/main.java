/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Main.java to edit this template
 */

/**
 *
 * @author diaza
 */
public class main {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        
        CuentaDeAhorros CAH = new CuentaDeAhorros(1000, 0.3);
        CuentaDeCheques CCH = new CuentaDeCheques(1000, 200);
        
        System.out.println("Saldo inicial de la cuenta de ahorros: " + CAH.consultar());
        
        System.out.println("Saldo incial de la cuenta de cheques: " + CCH.consultar());
        
        System.out.println("Saldo de la cuenta de ahorros: " + CAH.consultar());
        
        CCH.retirar(1100);
        System.out.println("Saldo incial de la cuenta de cheques: " + CCH.consultar());
        
        CCH.retirar(150);
        System.out.println("Saldo incial de la cuenta de cheques: " + CCH.consultar());
    }
    
}
