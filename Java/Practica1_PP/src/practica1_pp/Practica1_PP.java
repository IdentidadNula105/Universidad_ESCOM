package practica1_pp;

public class Practica1_PP {
    public static void main(String[] args) {
        Triangulo A = new Triangulo(3.0, 5.0);
        Cuadrado B = new Cuadrado(12.1, 4.7);
        Circulo C = new Circulo(5.9);
        
        double aT = A.AreaT();
        double aCu = B.AreaC();
        double aCi = C.AreaCir();
        
        System.out.println("El area del triangulo es  "+ aT);
        System.out.println("El area del cuadrado es "+ aCu);
        System.out.println("El area del circulo es "+ aCi);
        
    }
    
    int Fact(int n){
        if(n == 0) return 1;
        return n*Fact(n-1);
    }
    
    void CambiarArreglo(int a[], int n){
        a[n-1]=2;
    }
}
