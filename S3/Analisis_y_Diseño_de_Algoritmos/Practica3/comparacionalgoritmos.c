#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int *llenadoarreglo (int tamano);
void imprimirarreglo(int *arreglo, int tamano);
void burbuja( int *arreglo, int tamano);
void seleccion(int *arreglo, int tamano);
void insercion(int *arreglo, int tamano);
void mezcla(int  *arreglo, int tamano);
int *copyArray(int *array, int indstart, int indend);

int main(){
    int x, op;
    printf("Ingrese el digito de la opcion con la que desee ordenar las cantidades: \n1. Burbuja \n2. Seleccion \n3. Insercion \n4. Mezcla\n");
    scanf("%d", &op);

    printf("\nIngrese la cantidad de numeros que desea ordenar: \n");
    scanf("%d", &x);

    clock_t inicio, fin;
    double tiempo_total;

    int * arreglo= llenadoarreglo(x);
    
    if (x<50) imprimirarreglo(arreglo, x); 
    

    switch(op){
        case 1:
            inicio = clock();
            burbuja(arreglo, x);
            fin = clock();
            tiempo_total = (double)(fin - inicio) / CLOCKS_PER_SEC;
            printf("\nTiempo (Burbuja): %.10f s\n", tiempo_total);
            break;

        case 2:
            inicio = clock();
            seleccion(arreglo, x);
            fin = clock();
            tiempo_total = (double)(fin - inicio) / CLOCKS_PER_SEC;
            printf("\nTiempo (Seleccion): %.10f s\n", tiempo_total);
            break;

        case 3:
            inicio = clock();
            insercion(arreglo, x);
            fin = clock();
            tiempo_total = (double)(fin - inicio) / CLOCKS_PER_SEC;
            printf("\nTiempo (Insercion): %.10f s\n", tiempo_total);
            break;

        case 4:
            inicio = clock();
            mezcla(arreglo, x);
            fin = clock();
            tiempo_total = (double)(fin - inicio) / CLOCKS_PER_SEC;
            printf("\nTiempo (Mezcla): %.10f s\n", tiempo_total);
            break;
    }

    if (x < 50) {
        printf("\n\nArreglo ordenado:\n");
        imprimirarreglo(arreglo, x);
    }

    return 0;
    free(arreglo);
}

int * llenadoarreglo(int tamano){
    srand(time(0));
    int *arreglo = (int *)malloc(tamano * sizeof(int));

    for(int i=0; i<tamano; i++){
        arreglo[i] = rand() % (2000000 - (-2000000) + 1) - 2000000; 
    }
    return arreglo;
}

void burbuja(int * arreglo, int tamano){
    int aux;
    int ordenado =0;
    int pasadas = 1;

    while (pasadas<tamano && ordenado ==0){
        ordenado = 1;
        for( int i=0; i<tamano-pasadas; i++){
            if (arreglo[i]>arreglo[i+1]){
                aux = arreglo[i];
                arreglo[i] = arreglo[i+1];
                arreglo[i+1] = aux;
                ordenado = 0;
            }
        }
        pasadas++;
    }
}

void seleccion (int *arreglo, int tamano){
    int aux, k;
    for (int i=0; i<tamano-1; i++){
        aux = arreglo[i];
        k = i;
        for(int j=i+1; j<tamano; j++){
            if(arreglo[j] < aux){
                aux = arreglo[j];
                k=j;
            }
        }
        arreglo[k]=arreglo[i];
        arreglo[i]= aux;

    }
}

void insercion( int*arreglo, int tamano){
    int key, i;
    for(int j=1; j<tamano; j++){
        key=arreglo[j];
        i= j-1;
        while(i>=0 && arreglo[i]>key){
            arreglo[i+1] = arreglo[i];
            i=i-1;
        }
        arreglo[i+1]= key;
    }
}

void mezcla(int *arreglo, int tamano){
    if(tamano<2) return;
    int nright, nleft, *aryleft, *aryright;
    
    nleft=tamano/2;
    nright=tamano - nleft;
    
    aryleft = copyArray(arreglo, 0, nleft - 1);
    aryright = copyArray(arreglo, nleft, tamano - 1);
    
    mezcla(aryleft, nleft);
    mezcla(aryright, nright);
    
    for(int i=0, j=0, k=0; i<tamano; i++){
        if(j<nleft && (k >= nright || aryleft[j] < aryright[k])){
            arreglo[i] = aryleft[j];
            j++;
        } else {
            arreglo[i] = aryright[k];
            k++;
        }
    }
    free(aryleft);
    free(aryright);
}

int *copyArray(int *arreglo, int indstart, int indend){
    if((indend - indstart) < 0) return NULL;
    int *arynew, narynew;
    if((indend - indstart) == 0)
    narynew= 1;
    else 
    narynew=indend - indstart + 1;

    arynew = (int*)malloc((narynew)*sizeof(int));
    for(int i=0; i<narynew; i++) arynew[i] = arreglo[indstart + i];
    return arynew;
}

void imprimirarreglo(int * arreglo, int tamano){
    for(int j=0; j<tamano; j++){
        printf("%d ", arreglo[j]);
    }
}




