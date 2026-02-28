/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author diaza
 */
public class CuentaDeAhorros extends Cuenta{
    private double tasaDeInteres;
    private int cont;
    
    public CuentaDeAhorros(double saldoIni, double tasaInteres){
        super(saldoIni);
        this.tasaDeInteres = tasaInteres;
        this.cont = 0;
    }
    
    @Override
    public double consultar(){
        if(this.cont == 0){
            this.cont += 1;
            return super.saldo;
        } else {
            super.saldo = super.saldo + this.saldo * this.tasaDeInteres;
            return super.saldo;
        }
        
    }
}
