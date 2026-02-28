#include <stdio.h>
#include <stdlib.h>
#include <math.h>
//Algoritmo empleado: Alforitmo de Dijkstra de dos pilas (Two-Stack Algorithm)
//PILA
struct nodoL{
    double* dato;//Almacena cualquier valor, resguardando la direccion del valor
    struct nodoL * sig;
};typedef struct nodoL NodoL;

NodoL* removeN(NodoL**cab){
    NodoL* p;
    if(!*cab)return NULL;
    p=*cab;
    *cab=p->sig;
    p->sig=NULL;
    return p;
}

NodoL* crearNodoL(NodoL* cab, void* dato){
    NodoL* np;
    np=(NodoL*)malloc(sizeof(NodoL));
    np->dato=dato;
    np->sig=cab;
    return np;
}

void crearPila(NodoL** stack){
    *stack=NULL;
}

NodoL* push(NodoL** stack, void* dato){
    *stack=crearNodoL(*stack, dato);
    return *stack;
}

void* pop(NodoL** stack){
    return removeN(stack)->dato;
}

double* ReconocerNumero(char *ExpAri, int *i);

double EvaluarExpArit(char *ExpAri);

int main(){
    int i=0;
    char* ExpArit = malloc(100*sizeof(char));
    printf("Escriba su operacion aritmetica (MAX 100): \n");
    scanf("%s", ExpArit);
    printf("%.2f", EvaluarExpArit(ExpArit));
    return 0;
}

double* ReconocerNumero(char *ExpAri, int *i){
    int indice = *i, j;
    double* r = malloc(sizeof(double));
    *r = 0.0;

    while(ExpAri[indice] >=48 && ExpAri[indice] <= 57) indice++;
    indice--;
    for(j=0; indice>=*i; indice--, j++) *r = *r + (ExpAri[indice] - '0')*pow(10, j);
    *i = *i + j - 1;
    return r;
}

double EvaluarExpArit(char *ExpAri){
    NodoL* pilaOpn, *pilaOpd;
    int i=0;
    crearPila(&pilaOpd);
    crearPila(&pilaOpn);
    while(ExpAri[i]!='\0'){
        if(ExpAri[i] == '+' || ExpAri[i] == '-' || ExpAri[i] == '/' || ExpAri[i] == '*' || ExpAri[i] == '^')
            pilaOpd = push(&pilaOpd, ExpAri + i);
        else if(ExpAri[i] == ')'){
            double* n2 = (double*)pop(&pilaOpn);
            double* n1 = (double*)pop(&pilaOpn);
            char* op = (char*)pop(&pilaOpd);

            double* nr = malloc(sizeof(double));

            if(*op=='+') *nr = *n1 + *n2;
            else if(*op=='-') *nr = *n1 - *n2;
            else if(*op=='*') *nr = *n1 * *n2;
            else if(*op=='/') *nr = *n1 / *n2;
            else if(*op=='^') *nr = pow(*n1, *n2);
            
            pilaOpn = push(&pilaOpn, (void*)nr);
            free(n1);
            free(n2);
        } else if(ExpAri[i] == '(' || ExpAri[i] == ' '){
        } else {
            pilaOpn = push(&pilaOpn, ReconocerNumero(ExpAri, &i));
        }
        i++;
    }
    return *((double*)pop(&pilaOpn));
}