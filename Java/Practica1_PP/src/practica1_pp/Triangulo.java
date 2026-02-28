package practica1_pp;

public class Triangulo {
    double base;
    double altura;
    
    Triangulo(double b, double a){
        base=b;
        altura=a;
    }
    
    double AreaT(){
        return altura*base/2;
    }
}
