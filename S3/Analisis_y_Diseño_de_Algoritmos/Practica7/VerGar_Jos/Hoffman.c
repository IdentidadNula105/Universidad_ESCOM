#include <stdio.h>
#include <stdlib.h>

struct nodoArbol{
    int dato;//peso
    char let;//contendra -1 si el nodo solo guarda peso, si no, guarda el caracter
    struct nodoArbol *izq;
    struct nodoArbol *der;
}; typedef struct nodoArbol nArb;
nArb* crearNodoArb(nArb* izq, nArb* der, int dato, char let);

struct nodo{
    void *dato;
    struct nodo *sig;
};typedef struct nodo Nodo;
Nodo *insertarNodo(void *dato, Nodo *lis);
void *popNodo(Nodo **lis);

struct ListaIndexada{
    Nodo *lista;
    int n;
}; typedef struct ListaIndexada LisIndx;
LisIndx *crearListaIndx();
void agregarEleListaIndx(LisIndx *lista, void *ele);//Agrega un elemento al principio de la lista
void *popEleListaIndx(LisIndx *lista);//Elimina el primer elemento de la lista y lo devuelve
void *EleListaIndx(LisIndx *lista, int i);//Regresa el i-esimo elemento de la lista
void agregarOrdEleListaIndx(LisIndx *lista, nArb *ele);//Agrega un elemento de acuerdo a su valor(solo para listas de arboles ordenadas)
char *toStringListaIndxInt(LisIndx *lista);//Convierte una lista en una cadena (solo para lista de enteros)
LisIndx *concatenarListaIndx(LisIndx *lista1, LisIndx *lista2);//Concatena lista 1 y lista 2 en una nueva lista

void Quicksort(int p, int r, LisIndx *arr, int type);//QuickSort adaptado para listas de arboles
int partition(int p, int r, LisIndx *arr, int type);
void exchange(int i, int j, LisIndx *arr);

LisIndx *crearTabFreq(char *cad, int n);//Crea una lista de arboles, donde cada nodo contiene el caracter (let) y su frecuencia (dato)
nArb *crearArbHoff(LisIndx *tf);//Crea el arbol de Hoffman, usando la misma lista de la tabla de frecuencia para construirlo (la tabla de frecuencia es modificada, por lo que no se puede recuperar despues de llamar a la funcion)
LisIndx *buscarCodLet(nArb *ArbCod, char let);//Devuelve una lista con los digitos del codigo del caracter, si no lo encuentra, devuelve NULL.
char *CodificadorHoff(char *cad, int n);//La funcion principal, mas detalles dentro de la misma
char *DecodificadorHoff(char *cad, int n, nArb* ArbCod);

//Funciones para imprimir la mayoria de las estructuras definidas aqui
void imprimirListaIndx(LisIndx *lista, int tipo);//El tipo indica si se imprime una lista de enteros(1) o de nodos de arbol (0), 
void imprimirArbol(nArb *raiz, int nivel);//ChatGpt jeje
void imprimirListaN(Nodo *lista);//No se uso, pero la dejo por si la nececitas

int main(){
    char cadena[300];
    int n;
    //scanf("%d", n);
    //getchar();
    fgets(cadena, sizeof(cadena), stdin);
    //CORRIGE ESTA BASURA
    //aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbbbbbbbbbbccccccccccccddddddddddddddddeeeeeeeeefffff
    printf( "%s",CodificadorHoff(cadena, 106));
    return 0;
}

//Arbol Binario
nArb* crearNodoArb(nArb* izq, nArb* der, int dato, char let){
    nArb* newn = malloc(sizeof(nArb));
    newn->izq=izq;
    newn->der=der;
    newn->dato=dato;
    newn->let=let;
    return newn; 
}

//Lista enlazada
Nodo *insertarNodo(void *dato, Nodo *lis){
    Nodo *nvo=(Nodo*)malloc(sizeof(Nodo));
    nvo->dato=dato;
    nvo->sig=lis;
    return nvo;
}

void *popNodo(Nodo **lis){
    if(!(*lis)) return NULL;
    Nodo *tem = *lis;
    nArb *dato = tem->dato;
    *lis = tem->sig;
    free(tem);
    return dato;
}

//Lista Indexada
LisIndx *crearListaIndx(){
    LisIndx *nlis = malloc(sizeof(LisIndx));
    nlis->lista = NULL;
    nlis->n = 0;
    return nlis;
}

void agregarEleListaIndx(LisIndx *lista, void *ele){
    lista->lista = insertarNodo(ele, lista->lista);
    lista->n++;
}

void *popEleListaIndx(LisIndx *lista){
    if(lista->n == 0){
        printf("Lista vacia.");
        return NULL;
    } 
    lista->n--;
    return popNodo(&(lista->lista));
}

void *EleListaIndx(LisIndx *lista, int i){
    if(lista->n == 0 || !(lista->n>i && i>=0)){
        printf("Lista vacia.");
        return NULL;
    } 
    Nodo *p;
    int ind;
    for(p=lista->lista, ind = i; ind>0; ind--)p = p->sig;
    return p->dato;
}

void agregarOrdEleListaIndx(LisIndx *lista, nArb *ele){
    if(lista->n == 0){
        agregarEleListaIndx(lista, ele);
        return;
    }
    Nodo *p, *temp;
    Nodo *n = insertarNodo(ele, NULL);
    
    if(((nArb*)lista->lista->dato)->dato > ele->dato){
        temp = lista->lista;
        lista->lista = n;
        n->sig = temp;
    } else {
        for(p = lista->lista; p->sig && ((nArb*)p->sig->dato)->dato < ele->dato; p = p->sig);
        temp = p->sig;
        p->sig = n;
        n->sig = temp;
    }
    lista->n++;
}

char *toStringListaIndxInt(LisIndx *lista){
    int tamlistx = lista->n;
    char *listcad = malloc((tamlistx+1)*sizeof(char));
    for(int i=0; i<tamlistx; i++) listcad[i] = *(int*)EleListaIndx(lista, i) + '0';
    listcad[tamlistx] = '\0';
    return listcad;
}

LisIndx *concatenarListaIndx(LisIndx *lista1, LisIndx *lista2){
    if(!lista1 && !lista2){
        printf("Listas vacias.");
        return NULL;
    } else if(!lista1){
        return lista2;
    } else if(!lista2){
        return lista1;
    }
    Nodo *p;
    LisIndx *nlistx = crearListaIndx();
    nlistx->lista = lista1->lista;
    for(p = nlistx->lista; p->sig; p = p->sig);
    p->sig = lista2->lista;
    nlistx->n = lista1->n+lista2->n;
    free(lista1);
    free(lista2);
    return nlistx;
}

//QuickSort
void Quicksort(int p, int r, LisIndx *arr, int type){
    if(p<r){
        int piv;
        piv=partition(p, r, arr, type);
        Quicksort(p,piv-1, arr, type);
        Quicksort(piv+1,r, arr, type);
    }
}

int partition(int p, int r, LisIndx *arr, int type){
    int i=p-1, j=p, k;
    
    if(type == 0){
        k = rand() % (r - (p) + 1) + p;        
        exchange(k, r, arr);
    } else if(type == 1){
        //realmente no se hace nada, pero se coloca el caso por CUALQUIER COSA
    }

    while(j<r){
        if(((nArb*)EleListaIndx(arr, j))->dato < ((nArb*)EleListaIndx(arr, r))->dato){
            i++;
            exchange(i, j, arr);
        }
        j++;
    }
    i++;
    exchange(i, r, arr);
    return i;
}

void exchange(int i, int j, LisIndx *arr){
    int temP;
    char temC;

    temP = ((nArb*)EleListaIndx(arr, i))->dato;
    temC = ((nArb*)EleListaIndx(arr, i))->let;

    ((nArb*)EleListaIndx(arr, i))->dato = ((nArb*)EleListaIndx(arr, j))->dato;
    ((nArb*)EleListaIndx(arr, i))->let = ((nArb*)EleListaIndx(arr, j))->let;

    ((nArb*)EleListaIndx(arr, j))->dato = temP;
    ((nArb*)EleListaIndx(arr, j))->let = temC;
}

//Del programa
LisIndx *crearTabFreq(char *cad, int n){
    int cent, j;
    LisIndx *tabfreq = crearListaIndx();
    agregarEleListaIndx(tabfreq, (void*)crearNodoArb(NULL, NULL, 1, cad[0]));
    for(int i=1; i<n; i++){
        for(j=0, cent=1; j<tabfreq->n && cent; j++){
            if(((nArb*)EleListaIndx(tabfreq, j))->let == cad[i]){
                ((nArb*)EleListaIndx(tabfreq, j))->dato++;
                cent = 0;
            }
        }
        if(cent) agregarEleListaIndx(tabfreq, (void*)crearNodoArb(NULL, NULL, 1, cad[i]));
    }
    return tabfreq;
}

nArb *crearArbHoff(LisIndx *tf){
    nArb *izq, *der;
    while(tf->n >1){
        izq = (nArb*)popEleListaIndx(tf);
        der = (nArb*)popEleListaIndx(tf);
        agregarOrdEleListaIndx(tf, crearNodoArb(izq, der, izq->dato + der->dato, -1));
    }
    return popEleListaIndx(tf);
}

LisIndx *buscarCodLet(nArb *ArbCod, char let){
    int *digcod;
    LisIndx *codR;
    if(!ArbCod){
        printf("El arbol esta vacio.");
        codR = NULL;
    } else {
        if(ArbCod->let == -1){
            LisIndx *codizq, *codder;
            int *digcod = malloc(sizeof(int));
            codizq = buscarCodLet(ArbCod->izq, let);
            codder = buscarCodLet(ArbCod->der, let);
            if(codizq && !codder){
                *digcod = 0;
                agregarEleListaIndx(codizq, (void*)digcod);
                codR = codizq;
            } else if(!codizq && codder){
                *digcod = 1;
                agregarEleListaIndx(codder, (void*)digcod);
                codR = codder;
            } else {
                codR = NULL;
            }
        } else {
            if(ArbCod->let != let) codR = NULL;
                else codR = crearListaIndx();
            //Por asi decirlo, este es el caso base, regresa NULL si esa hoja no es la correcta
            //Si no, regresa una listaindx vacia, la cual se ira llenando en llamadas recursivas superiores
        }
    }
    return codR;
}

char *CodificadorHoff(char *cad, int n){
    LisIndx *TabFreq, *codigoHoff = NULL;
    nArb *ArbHoff;

    TabFreq = crearTabFreq(cad, n);//Se crea la tabla de frecuencia
    Quicksort(0, TabFreq->n-1, TabFreq, 0);//Se ordena la tabla de frecuencia de menor a mayor frecuencia
    ArbHoff = crearArbHoff(TabFreq);//Apartir de la TabFreq ordenada, se construye el arbol (usando el mismo espacio de la tabla)
    //imprimirArbol(ArbHoff, 0);
    for(int i=0; i<n; i++) codigoHoff = concatenarListaIndx(codigoHoff, buscarCodLet(ArbHoff, cad[i]));//Se busca el codigo de cada caracter de la cadena y lo va concatenando consigo mismo hasta llegar al final de la cadena

    return toStringListaIndxInt(codigoHoff);//Se convierte a cadena la lista
    //Nota: para ahorrar codigo, decidi usar la misma estructura de lista indexada para guardar dos tipos de datos, nodos de arbol y entero, asi que mucho cuidado con que funciones tratan con arboles y cuales con enteros 
}

char *DecodificadorHoff(char *cad, int n, nArb* ArbCod);

//Funciones para imprimir
void imprimirListaIndx(LisIndx *lista, int tipo){
    if(!lista->lista){
        printf("Lista vacia.");
        return;
    }
    if(tipo == 0)
    for(Nodo *p = lista->lista; p; p = p->sig) printf("{%c: %d}-", ((nArb*)p->dato)->let, ((nArb*)p->dato)->dato);
    else if(tipo == 1)
    for(Nodo *p = lista->lista; p; p = p->sig) printf("{%d}-", *((int*)p->dato));
}

void imprimirArbol(nArb *raiz, int nivel){
    if (raiz == NULL)
        return;

    // Primero imprime la rama derecha
    imprimirArbol(raiz->der, nivel + 1);

    // Imprime sangría según el nivel
    for (int i = 0; i < nivel; i++)
        printf("    ");

    // Imprime nodo: peso y letra si existe
    if (raiz->let == -1)
        printf("%d\n", raiz->dato);
    else
        printf("(%c: %d)\n", raiz->let, raiz->dato);

    // Luego imprime la rama izquierda
    imprimirArbol(raiz->izq, nivel + 1);
}

void imprimirListaN(Nodo *lista){
    if(!lista){
        printf("Lista vacia.");
        return;
    }
    for(Nodo *p = lista; *((int*)p->dato) !=2; p = p->sig) printf("(%d)-", *((int*)p->dato));
}


