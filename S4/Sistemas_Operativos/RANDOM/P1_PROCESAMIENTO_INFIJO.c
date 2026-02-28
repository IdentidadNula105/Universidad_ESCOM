#include <stdio.h>
#include <stdlib.h>
#include <math.h>


//NOTA: debido a una confusion, este programa no se uso para la practica1, sin embargo, lo dejo aqui porque
//es mas claro que lo programado en el DS de Algoritmos y estructuras (S2), asi que xd.
//PILA
struct nodoL{
    void* dato;//Almacena cualquier valor, resguardando la direccion del valor
    int type;//digito -> 0, char -> 1, NodoArbol ->2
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

NodoL* crearNodoL(NodoL* cab, void* dato, int type){
    NodoL* np;
    np=(NodoL*)malloc(sizeof(NodoL));
    np->dato=dato;
    np->type=type;
    np->sig=cab;
    return np;

}

void crearPila(NodoL** stack){
    *stack=NULL;
}

int IsEmpty(NodoL* stack){
    return !stack;
}
NodoL* push(NodoL** stack, void* dato, int type){
    *stack=crearNodoL(*stack, dato, type);
    return *stack;
}

void* top(NodoL* stack){
    return stack->dato;
}

NodoL* pop(NodoL** stack){
    return removeN(stack);
}

//Arbol
struct nodoArbol{
    void* dato;
    int type;
    struct nodoArbol* izq;
    struct nodoArbol* der;
};typedef struct nodoArbol NodoArb;

NodoArb* crearNodoArb(NodoArb* izq, NodoArb* der, void* dato, int type){
    NodoArb* newn;
    newn=(NodoArb*)malloc(sizeof(NodoArb));
    newn->izq=izq;
    newn->der=der;
    newn->dato=dato;
    newn->type=type;
    return newn; 
}

//Inorden
void imprimeArb(NodoArb* r){
    if(!r) return;
    imprimeArb(r->izq);
    imprimeArb(r->der);
    if(r->type==0) printf("{%d}", *((int*)r->dato));
    else printf("{%c}", *((char*)r->dato));
}

//Programa
NodoL* VaciarPila(NodoL* pila1, NodoL* pila2);

int CompOperador(char op1, char op2);

int castListEnlNum(NodoL* list);

void PushNumber(char *expari, NodoL** pila, int* ini);

NodoL* EmpAritmOp(char* expari, int* ini);

NodoArb* CostruirArbol(NodoL** pila);

double EvAritOp(NodoArb* arbol);

void ImprimirPila(NodoL* pila);

int main(){
    char *expArit = malloc(300*sizeof(char));
    NodoL* p1, *p2, *pila;
    NodoArb* arb;
    int i = 0;
    crearPila(&p1);
    crearPila(&p2);
    
    
    char a = '1';
    char b = '2';
    char c = '3';
    int d = 4;
    int e = 5;
    int f = 6;

    scanf("%s", expArit);
    pila = EmpAritmOp(expArit, &i);
    ImprimirPila(pila);
    printf("\n");
    arb = CostruirArbol(&pila);
    imprimeArb(arb);
    printf("\n");
    printf("Resultado: %.2f", EvAritOp(arb));
    //if(CompOperador('-', '+')) printf("SII");
/*
    p1 = push(&p1, (void*)&a, 1);
    p1 = push(&p1, (void*)&b, 1);
    p1 = push(&p1, (void*)&c, 1);

    p2 = push(&p2, (void*)&d, 0);
    p2 = push(&p2, (void*)&e, 0);
    p2 = push(&p2, (void*)&f, 0);*/

    //printf("CAST: %d", castListEnlNum(p1));

    //p1 = VaciarPila(p1, p2);

    //ImprimirPila(p1);

    //for(NodoL* p = p1; p; p = p->sig) printf("(%c)", *(char*)p->dato);

    //printf("COMPARACION: %d", CompOperador('+', '*'));

    return 0;
}

NodoL* VaciarPila(NodoL* pila1, NodoL* pila2){
    if(!pila1) return pila2;
    else if(!pila2) return pila1;
    NodoL* p=pila1;
    for(; p->sig; p=p->sig);
    p->sig=pila2;
    return pila1;
}
//Si op1>op2 -> 1, si no -> 0
int CompOperador(char op1, char op2){
    int valop1=0, valop2=0;
    if(op1 =='^') valop1 = 2;
    else if(op1 =='*' || op1 =='/') valop1 = 1;

    if(op2 =='^') valop2 = 2;
    else if(op2 =='*' || op2 =='/') valop2 = 1;

    if(valop1>=valop2) return 1;
    else return 0;
}

int castListEnlNum(NodoL* list){
    int num=0;
    NodoL* p = list;
    for(int i = 0; p; p = p->sig, i++) num = num + ((*(char*)p->dato) - '0')*pow(10, i);
    return num;
}

void PushNumber(char *expari, NodoL** pila, int* ini){
    NodoL *pnum;
    crearPila(&pnum);
    int* num = malloc(sizeof(int));
    
    while(expari[*ini] >=48 && expari[*ini] <= 57){
        pnum = push(&pnum, (void*)(expari+*ini), 1);//Como liberar su memoria????
        (*ini)++;
    }
    *num = castListEnlNum(pnum);
    *pila = push(pila, (void*)num, 0);
    (*ini)--;
}

NodoL* EmpAritmOp(char* expari, int* ini){
    NodoL *pila;//Pila general
    char* Uop = NULL, *tempop = NULL;//Uop->operador en espera de uno de jerarquia inferior, temop->operador a la espera de ser metido a la pila, miesntras que su segundo operando esta siendo introducido en la misma
    crearPila(&pila);

    while(expari[*ini] != ')' && expari[*ini] != '\0'){//
        if(expari[*ini] >= 48 && expari[*ini] <= 57){//Si es numero
            PushNumber(expari, &pila, ini);//Se mete en la pila
        } else if(expari[*ini] == '+' || expari[*ini] == '-' || expari[*ini] == '/' || expari[*ini] == '*' || expari[*ini] == '^'){//Si es operador
            if(!Uop) Uop = (char*)(expari + *ini);//Se mete a Uop si es que no hay ninguno todavia
            else {
                if(CompOperador(*Uop, expari[*ini])){//Si el operador actual es de menor jerarquia que el de Uop, el Uop es remplazado y metido a la pila
                    pila = push(&pila, (void*)Uop, 1);
                    Uop = (expari + *ini);
                } else {//Si es al reves, se mete el segundo operando del operador actual a la pila y despues se empila el operador actual
                    tempop = (expari + *ini);
                    (*ini)++;
                    PushNumber(expari, &pila, ini);
                    pila = push(&pila, (void*)tempop, 1);
                }
            }
        } else if(expari[*ini] == '('){//Si hay un parentisis de priorizacion dentro de la expresion, se mete a la pila su operacion aritmetica
            (*ini)++;
            NodoL* p2 = EmpAritmOp(expari, ini);
            pila = VaciarPila(p2, pila);
        } else {//Si es una expresion con fallos, llega aqui
            printf("ALGO SALIO MAL!!!!!");
        }
        (*ini)++;//Para avanzar en la cadena
    }
    if(Uop) pila = push(&pila, (void*)Uop, 1);//Caso especial donde una operacion aritmetica esta dentro de parentesis de forma consecutiva->((((((...))))))
    return pila;
}

NodoArb* CostruirArbol(NodoL** pila){
    NodoL* pilaAux, *pilaArb;
    NodoL* p1, *p2;
    crearPila(&pilaAux);
    crearPila(&pilaArb);

    while(!IsEmpty(*pila)){
        p1 = pop(pila);
        pilaAux = push(&pilaAux, p1->dato, p1->type);
    }
    while(!IsEmpty(pilaAux)){
        p2 = pop(&pilaAux);
        if(p2->type==0) pilaArb = push(&pilaArb, crearNodoArb(NULL, NULL, p2->dato, p2->type), 2);
        else{
            NodoArb* der = (NodoArb*)(pop(&pilaArb)->dato);
            NodoArb* izq = (NodoArb*)(pop(&pilaArb)->dato);
            pilaArb = push(&pilaArb, crearNodoArb(izq, der, p2->dato, p2->type), 2);
        }
    }
    return (NodoArb*)pop(&pilaArb)->dato;
}

double EvAritOp(NodoArb* arbol){
    if(arbol->type==1){
        if((*(char*)arbol->dato)=='+') return EvAritOp(arbol->izq) + EvAritOp(arbol->der);
        else if((*(char*)arbol->dato)=='-') return EvAritOp(arbol->izq) - EvAritOp(arbol->der);
        else if((*(char*)arbol->dato)=='*') return EvAritOp(arbol->izq) * EvAritOp(arbol->der);
        else if((*(char*)arbol->dato)=='/') return EvAritOp(arbol->izq) / EvAritOp(arbol->der);
        else if((*(char*)arbol->dato)=='^') return pow(EvAritOp(arbol->izq),EvAritOp(arbol->der));
        else return 0;
    } else return *((int*)arbol->dato);
}

void ImprimirPila(NodoL* pila){
    if(!pila) printf("PILA VACIA");
    NodoL* paux;
    for(paux = pila; paux; paux = paux->sig){
        if(!paux->type) printf("[%d], ", *(int*)paux->dato);
        else printf("(%c), ", *(char*)paux->dato);
    }
}