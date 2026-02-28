/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.pruebaconexionsql;
import java.sql.Connection;
import java.sql.DriverManager;

/**
 *
 * @author diaza
 */
public class Conexion {
    Connection conectar = null;
    
    String usuario = "SQLTRUJILLO";
    String password = "trjpag3";
    String bd = "HospitalTrujillo";
    String ip = "localhost";
    String puerto = "1433";
    
    public Connection establecerConexion(){
        try{
            String cadena = "jdbc:sqlserver://"+ip+":"+puerto+";databaseName="+bd+";encrypt=true;trustServerCertificate=true;";
            conectar = DriverManager.getConnection(cadena, usuario, password);
            System.out.println("CONEXION ESTABLECIDA");
        }catch(Exception e){
            System.out.println("ERROR AL CONECTAR A LA BD. E: "+e.toString());
        }
        return conectar;
    }
}
