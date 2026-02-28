/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author diaza
 */
public class CuentaDeCheques extends Cuenta{
    private double montoSobregiro;
    
    public CuentaDeCheques(double saldoIni, double sobregiro){
        super(saldoIni);
        this.montoSobregiro = sobregiro;
    }
    
    public CuentaDeCheques(double saldoIni){
        super(saldoIni);
        this.montoSobregiro = 0;
    }
    
    @Override
    public void retirar(double monto){
        if(monto > (super.saldo+this.montoSobregiro)){
            System.out.println("SALDO INSUFICIENTE");
            return;
        }
        
        if(monto > super.saldo){
           super.saldo = super.saldo + this.montoSobregiro - monto;
           this.montoSobregiro = 0;
        } else {
            super.saldo = super.saldo - monto;
        }   
    }
}
