/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author diaza
 */
public class Cuenta {
    protected double saldo;
    public Cuenta(double saldoInicial){
        this.saldo=saldoInicial;
    }
    
    public double consultar(){
        return this.saldo;
    }
    
    public void depositar(double monto){
        this.saldo += monto; 
    }
    
    public void retirar(double monto){
        if(monto > this.saldo) {
            System.out.println("SALDO INSUFICIENTE");
            return;
        }
        this.saldo -= monto;
    }
}
