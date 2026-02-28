#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int * SubSumM(int n, int *arr);
void mostrarConjunto(int n, int *arr);
int *construirArr(int n);
void imprimirArr(int n, int *arr);

int main(){
    int n = 6;
    int *prueba = construirArr(n);

    printf("Arreglo original: \n");
    imprimirArr(n, prueba);

    printf("\n\nSolucion optima:\n");
    mostrarConjunto(n, SubSumM(n, prueba));

    printf("\n\nConjunto de elementos restantes:\n");
    mostrarConjunto(n, prueba);
    return 0;
}

int * SubSumM(int n, int *arr){
    int sumrest=0, sumcand=0, ncand=0, k=0, *cand;
    
    
    cand = malloc(n*sizeof(int));//Arreglo que guarda los numeros seleccionados en la misma posicion que en el arreglo original
    for(int i=0; i<n; i++) cand[i]=0;

    do{
        for(int i=1; i<n; i++) if(arr[k] < arr[i]) k = i;//Se localiza el indice del numero mas grande

        cand[k] = arr[k];//Se guarda el numero seleccionado en su misma posicion
        sumcand += cand[k];//El numero seleccionado se suma con los demas
        arr[k] = 0;//Donde estaba el numero seleccionado se hace cero para que no se vuelva a considerar ni influya en la suma del resto
        ncand++;//Se aumenta el contador de numeros seleccionados
        k = 0;//Se reinicia el indice del numero mas grande
        
        sumrest = 0;
        for(int i=0; i<n; i++) sumrest += arr[i];//Se suman los demas numeros del arreglo
    } while(sumcand <= sumrest);

    return cand;
}

void mostrarConjunto(int n, int *arr){
    int sum=0, nele=0;

    printf("{");
    for(int i=0; i<n; i++){
        if(arr[i] != 0){
            printf(" %d ", arr[i]);
            sum += arr[i];
            nele++;
        }
    }
    printf("}");
    printf("\nTotal de %d elementos.\nSuma: %d.", nele, sum);
}

int *construirArr(int n){
    int * arr = malloc(n*sizeof(int));
    srand(time(0));
    for(long i=0; i<n; i++) arr[i] = rand() % (20 + 1);

    return arr;
}

void imprimirArr(int n, int *arr){
    for(int i=0; i<n; i++) printf(" [%d] ", arr[i]);
}


//suma = 9
//{1, 2, 0, 0, 2}
//{0, 0, 4, 5, 0}