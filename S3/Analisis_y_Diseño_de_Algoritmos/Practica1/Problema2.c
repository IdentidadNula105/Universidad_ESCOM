#include <stdio.h>
#include <stdlib.h>

char *Tipo_serie(int *numeros);

int main(){
    int numeros[3];

    //Recibimos la secuencia
    scanf("%d %d %d", &numeros[0], &numeros[1], &numeros[2]);
    
    //Salida
    printf("%s ", Tipo_serie(numeros));
    printf("%d", numeros[2]);
    return 0;
}

char *Tipo_serie(int *numeros){
    if((numeros[1]-numeros[0]) == (numeros[2]-numeros[1])){//Si la diferencia entre ele1-ele2 y ele2-ele3 es igual, es por que es AP
        numeros[2] += numeros[1] - numeros[0];//Se obtiene el coeficiente de la serie y se le suma al ultimo elemento
        return "AP";
    } else {//Si no, es porque es geometrica
        numeros[2] *= numeros[1]/numeros[0];//Se obtiene el factor y se le multiplica con el ultimo elemento
        return "GP";
    }
}