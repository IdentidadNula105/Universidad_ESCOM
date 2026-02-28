#include <stdio.h>
#include <stdlib.h>
#include <time.h>

void Quicksort(long p, long r, long *arr, int type);
long partition(long p, long r, long *arr, int type);
void exchange(long i, long j, long *arr);
void printarr(long n, long * arr);
long *Full_Arreglo(long n, int type);
void menu();

int main(){
    menu();
    return 0;
}

void Quicksort(long p, long r, long *arr, int type){
    if(p<r){
        long piv;
        piv=partition(p, r, arr, type);
        Quicksort(p,piv-1, arr, type);
        Quicksort(piv+1,r, arr, type);
    }
}

long partition(long p, long r, long *arr, int type){
    long i=p-1, j=p, k;
    
    if(type == 0){
        k = rand() % (r - (p) + 1) + p;        
        exchange(k, r, arr);
    } else if(type == 1){
        //realmente no se hace nada, pero se coloca el caso por CUALQUIER COSA
    }

    while(j<r){
        if(arr[j]<arr[r]){
            i++;
            exchange(i, j, arr);
        }
        j++;
    }
    i++;
    exchange(i, r, arr);
    return i;
}

void exchange(long i, long j, long *arr){
    long aux = arr[i];
    arr[i] = arr[j];
    arr[j] = aux;
}

void printarr(long n, long * arr){
    for(long i=0; i<n; i++) printf("%ld ", arr[i]);
}

long * Full_Arreglo(long n, int type){
    long *arreglo;

    arreglo = (long *)malloc(n * sizeof(long));

    if(type == 0)
        for(long i=0; i<n; i++) arreglo[i] = (rand() % (100000 + 1))*(rand()%2?-1:1); 
    else if(type == 1)
        for(long i=0; i<n; i++) arreglo[i] = i+1;
    
    return arreglo;
}

void menu(){
    srand(time(0));
    clock_t inicio, fin;
    double tiempo_total;
    
    int op_ord=0, op_menu=0, op_qks=0;
    long n=0, *Array;
    
    printf("Ingrese la cantidad de datos a ordenar: \n");
    scanf("%ld", &n);
    printf("Los datos estan ordenados? (0/No ; 1/Si):\n");
    scanf("%d", &op_ord);

    do{  
        printf("\nEscoja la version de QuickSort a ejecutar: \n1. QuickSort con pivote aleatorio\n2. QuickSort con pivote al ultimo\n");
        scanf("%d", &op_menu);

        switch(op_menu){
            case 1:
                op_qks=0;
                op_menu=-1;
                break;
            case 2:
                op_qks=1;
                op_menu=-1;
                break;
            default:
                printf("ERROR");
                op_menu=0;
                break;
        }
    }while(op_menu!=-1);

    Array = Full_Arreglo(n, op_ord);
    
    printf("\nArreglo original:\n");
    if(n<50) printarr(n, Array);
    else printf("DEMASIADO GRANDE\n");

    inicio = clock();
    Quicksort(0, n-1, Array, op_qks);
    fin = clock();

    printf("\nArreglo ordenado:\n");
    if(n<50) printarr(n, Array);
    else printf("DEMASIADO GRANDE\n");

    tiempo_total = (double)(fin - inicio) / CLOCKS_PER_SEC;
    printf("\nTiempo de ejecucion: %.20f s\n", tiempo_total);
}