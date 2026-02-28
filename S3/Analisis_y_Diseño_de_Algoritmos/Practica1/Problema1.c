#include <stdio.h>
#include <stdlib.h>

int n_Cambio_PA(int n, char *est);

int main(){
    int n=0;
    char est[100];

    //Recibimos a los estudiantes
    scanf("%d", &n);
    while((getchar()) !='\n');
    fgets(est, sizeof(est), stdin);
    
    //Salida
    printf("%d", n_Cambio_PA(n, est));
    return 0;
}

int n_Cambio_PA(int n, char *est){
    // i para recorrer el arreglo, temp para el conteo de minutos y j para salir del primer bucle
    int i=0, j=0, temp=0;
    
    //El ciclo se repite hasta que j sea n-1, lo que implica que recorrio el arreglo sin hacer cambios
    while(j < n-1){
        i=0;
        j=0;
        //Recorre la cadena
        while(est[i+1] != '\0'){
            //Si se encuentra la secuencia AP, se cambia la P por la A y se mueve al elemento consecuente del cambio
            if(est[i] == 'A' && est[i+1] == 'P'){
                est[i+1] = 'A';
                i+=2;
            } else {
                //Nos desplazamos al siguiente elemento
                i++;
                //Su valor aumenta con respecto a la cantidad de desplazamientos que se hace en el recorrido
                j++;
            }
        }
        temp++;
    }
    temp--; //Se disminuye uno ya que el ultimo intento rompe el ciclo FOR
    return temp;
}