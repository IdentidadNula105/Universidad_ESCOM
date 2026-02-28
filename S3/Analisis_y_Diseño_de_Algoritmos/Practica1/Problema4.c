#include <stdio.h>
#include <stdlib.h>

int Digitos_Sin_Repetir(int inicio, int final);

int main(){
    int inicio=0, final=0;

    //Recibimos la secuencia
    scanf("%d %d", &inicio, &final);
    
    //Salida
    printf("%d", Digitos_Sin_Repetir(inicio, final));
    return 0;
}

int Digitos_Sin_Repetir(int inicio, int final){
    int cont=0, tam=0, aux=0;
    int digitos[5000];

    for(int i=inicio; i <= final; i++){//Recorre todos los elementos del intervalo [inicio, final]
        aux=i;//se copia el elemento actual para obtener sus digitos
        tam=0;
        while(aux){//se guardan los digitos del numero actual en digitos[]
            digitos[tam] = aux%10;//se obtiene el digito mas a la derecha
            aux/=10;//se elimina el digito guardado
            tam++;
        }
        //aux toma el 0 como valor, lo que permite usarlo como bandera

        for(int j=0; j<tam && aux != 1; j++) for(int k=j+1; k<tam && aux != 1; k++) if(digitos[j] == digitos[k]) aux = 1;//el primer for recorre cada digito, el segundo compara todos los digitos que le siguen al digito actual

        if(!aux) cont++;//Si aux es 1, es porque hubo dos digitos iguales
    }

    return cont;

}

