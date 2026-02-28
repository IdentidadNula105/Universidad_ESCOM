#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int SubSumM(int n, int *arr);

void Quicksort(int p, int r, int *arr, int type);
int partition(int p, int r, int *arr, int type);
void exchange(int i, int j, int *arr);

void mostrarConjunto(int ini, int fin, int *arr);
int *construirArr(int n);
void imprimirArr(int n, int *arr);

int main(){
    int n, top;
    printf("Ingrese el tamano del arreglo: ");
    scanf("%d", &n);
    int *prueba = construirArr(n);

    printf("Arreglo original: \n");
    imprimirArr(n, prueba);

    printf("\n\nSolucion optima:\n");
    top = SubSumM(n, prueba);
    mostrarConjunto(0, top, prueba);

    printf("\n\nConjunto de elementos restantes:\n");
    mostrarConjunto(top, n, prueba);

    return 0;
}

int SubSumM(int n, int *arr){
    int sumrest=0, sumcand=0, k=-1;//Desde un principio el primero del arreglo ordenado es seleccionado
    
    Quicksort(0, n-1, arr, 0);//Se ordena el arreglo de forma decreciente para ir seleccionando primero los mas grandess

    for(int i=0; i<n; i++) sumrest += arr[i];//Se calcula la suma del resto

    do{
        k++;//Se agrega otro numero mas grande
        sumcand += arr[k];//Se suma con la suma del conjunto solucion
        sumrest -= arr[k];
    } while(sumcand <= sumrest);//Se verifica que la suma de los candidatos sea menor, si no, se regresa el numero de candidatos seleccionados del arreglo ordenado

    return k+1;//Como el arreglo se ordena, solo basta con saber cuantos fueron seleccionados del mismo para tener el conjunto solucion
}

void Quicksort(int p, int r, int *arr, int type){
    if(p<r){
        int piv;
        piv=partition(p, r, arr, type);
        Quicksort(p,piv-1, arr, type);
        Quicksort(piv+1,r, arr, type);
    }
}

int partition(int p, int r, int *arr, int type){
    int i=p-1, j=p, k;
    
    if(type == 0){
        k = rand() % (r - (p) + 1) + p;        
        exchange(k, r, arr);
    } else if(type == 1){
        //realmente no se hace nada, pero se coloca el caso por CUALQUIER COSA
    }

    while(j<r){
        if(arr[j]>arr[r]){
            i++;
            exchange(i, j, arr);
        }
        j++;
    }
    i++;
    exchange(i, r, arr);
    return i;
}

void exchange(int i, int j, int *arr){
    int aux = arr[i];
    arr[i] = arr[j];
    arr[j] = aux;
}

void mostrarConjunto(int ini, int fin, int *arr){
    int sum=0;

    printf("{");
    for(int i=ini; i<fin; i++){
        if(arr[i] != 0){
            printf(" %d ", arr[i]);
            sum += arr[i];
        }
    }
    printf("}");
    printf("\nTotal de %d elementos.\nSuma: %d.", fin - ini, sum);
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