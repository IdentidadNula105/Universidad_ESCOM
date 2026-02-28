#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define MAX 100000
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
char *CodificadorHoff(char *cad, int n, nArb **ArbCod);
char *DecodificadorHoff(char *cad, int n, nArb* ArbCod);

//Funciones para imprimir la mayoria de las estructuras definidas aqui
void imprimirListaIndx(LisIndx *lista, int tipo);//El tipo indica si se imprime una lista de enteros(1) o de nodos de arbol (0),
void imprimirArbol(nArb *raiz, int nivel);

void mostrarTablaCodigos(nArb *ArbCod);
void mostrarCodigosRec(nArb *nodo, char *codigo, int profundidad);
int calcularCostoTotal(nArb *ArbCod, int profundidad);
void mostrarTablaFrequencias(LisIndx *tabfreq);
void limpiarBuffer();

// Funciones para guardar y cargar desde archivo
void guardarCodigosEnArchivo(nArb *ArbCod, char *textoOriginal, char *textoCodificado);
void guardarCodigosRecursivo(nArb *nodo, char *codigo, int profundidad, FILE *archivo);
char* decodificarDesdeArchivo(char *codigoBinario);

int main(){
    char *cadena = malloc(MAX*sizeof(char));
    char *codificado;
    nArb *ArbolHuffman = NULL;
    LisIndx *TablaFrecuencias = NULL;
    int opcion;
    
    do {
        printf("1. Codificar una cadena\n");
        printf("2. Decodificar una cadena\n");
        printf("0. Salir\n");
        printf("Seleccione una opcion: ");
        scanf("%d", &opcion);
        limpiarBuffer(); // Limpiar buffer
        
        switch(opcion) {
            case 1:
                // CODIFICAR
                printf("\nIngrese el texto a codificar (max %d caracteres): ", MAX);
                //fgets(cadena, sizeof(cadena), stdin);
                scanf("%s", cadena);

                // Eliminar salto de línea
                int len = strlen(cadena);
                if(cadena[len-1] == '\n') {
                    cadena[len-1] = '\0';
                    len--;
                }
                
                printf("\n- Texto original: \"%s\"\n", cadena);
                printf("- Longitud: %d caracteres\n", len);
                
                // Crear tabla de frecuencias
                TablaFrecuencias = crearTabFreq(cadena, len);
                
                // Ordenar y crear árbol
                Quicksort(0, TablaFrecuencias->n-1, TablaFrecuencias, 0);
                
                // Crear árbol de Huffman (algoritmo voraz)
                ArbolHuffman = crearArbHoff(TablaFrecuencias);
                
                // Codificar
                codificado = CodificadorHoff(cadena, len, &ArbolHuffman);
                
                // Mostrar códigos de Huffman
                printf("\nCODIGOS DE HUFFMAN:\n");
                printf("-----------------------------------------------\n");
                mostrarTablaCodigos(ArbolHuffman);
                
                // Calcular y mostrar costo total
                int costoTotal = calcularCostoTotal(ArbolHuffman, 0);
                printf("\nCOSTO TOTAL DEL ARBOL: %d bits\n", costoTotal);
                
                // Mostrar cadena codificada
                printf("\nCadena codificada:\n%s\n", codificado);
                printf("\nBits codificados (Huffman): %ld bits\n", strlen(codificado));
                
                // Guardar en archivo
                guardarCodigosEnArchivo(ArbolHuffman, cadena, codificado);
                printf("> Codigos guardados en 'huffman_data.txt'\n\n");
                
                break;
            case 2:
                // DECODIFICAR
                printf("\nIngrese el codigo binario a decodificar: ");
                //fgets(cadena, sizeof(cadena), stdin);
                scanf("%s", cadena);

                len = strlen(cadena);
                if(cadena[len-1] == '\n') {
                    cadena[len-1] = '\0';
                    len--;
                }
                
                printf("\n- Codigo binario: %s\n", cadena);
                printf("- Longitud: %d bits\n", len);
                
                char *textoDecodificado = decodificarDesdeArchivo(cadena);
                
                if(textoDecodificado) {
                    printf("\nTexto decodificado: \"%s\"\n", textoDecodificado);
                    free(textoDecodificado);
                } else {
                    printf("\nError: No se pudo decodificar. Verifique que:\n");
                    printf("  1. El codigo sea valido\n");
                    printf("  2. Exista el archivo 'huffman_data.txt'\n");
                    printf("  3. Haya codificado previamente una cadena\n");
                }
                break;
                
            case 0:
                printf("\nHasta luego!\n");
                break;
                
            default:
                printf("\nOpcion invalida. Intente de nuevo.\n");
                break;
        }
        //limpiarBuffer();
    } while(opcion != 0);
    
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
        return NULL;
    } 
    lista->n--;
    return popNodo(&(lista->lista));
}

void *EleListaIndx(LisIndx *lista, int i){
    if(lista->n == 0 || !(lista->n>i && i>=0)){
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

char *CodificadorHoff(char *cad, int n, nArb **ArbCod){
    LisIndx *codigoHoff = NULL;
    
    for(int i=0; i<n; i++) 
        codigoHoff = concatenarListaIndx(codigoHoff, buscarCodLet(*ArbCod, cad[i]));

    return toStringListaIndxInt(codigoHoff);
}

// Decodificador de Huffman
char *DecodificadorHoff(char *cad, int n, nArb* ArbCod){
    if(!ArbCod) {
        printf("Error: Arbol de Huffman vacio.\n");
        return NULL;
    }
    
    char *resultado = malloc((n + 1) * sizeof(char));
    int pos = 0;
    nArb *nodoActual = ArbCod;
    
    for(int i = 0; i < n; i++){
        if(cad[i] == '0'){
            nodoActual = nodoActual->izq;
        } else if(cad[i] == '1'){
            nodoActual = nodoActual->der;
        } else {
            printf("Error: Codigo invalido. Solo se permiten 0 y 1.\n");
            free(resultado);
            return NULL;
        }
        
        if(!nodoActual){
            printf("Error: Codigo invalido (ruta sin destino).\n");
            free(resultado);
            return NULL;
        }
        
        // Si llegamos a una hoja, guardamos el carácter
        if(nodoActual->let != -1){
            resultado[pos++] = nodoActual->let;
            nodoActual = ArbCod; // Volver a la raíz
        }
    }
    
    resultado[pos] = '\0';
    return resultado;
}

// Calcular costo total del árbol
int calcularCostoTotal(nArb *ArbCod, int profundidad){
    if(!ArbCod) return 0;
    
    // Si es una hoja, el costo es frecuencia * profundidad
    if(ArbCod->let != -1){
        return ArbCod->dato * profundidad;
    }
    
    // Si no es hoja, sumar costos de subárboles
    return calcularCostoTotal(ArbCod->izq, profundidad + 1) + 
           calcularCostoTotal(ArbCod->der, profundidad + 1);
}

// Guardar códigos en archivo
void guardarCodigosEnArchivo(nArb *ArbCod, char *textoOriginal, char *textoCodificado) {
    FILE *archivo = fopen("huffman_data.txt", "w");
    if(!archivo) {
        printf("Error al crear el archivo.\n");
        return;
    }
    
    fprintf(archivo, "TEXTO_ORIGINAL:%s\n", textoOriginal);
    fprintf(archivo, "CODIGO_BINARIO:%s\n", textoCodificado);
    fprintf(archivo, "TABLA_CODIGOS:\n");
    
    char codigo[100];
    guardarCodigosRecursivo(ArbCod, codigo, 0, archivo);
    
    fclose(archivo);
}

void guardarCodigosRecursivo(nArb *nodo, char *codigo, int profundidad, FILE *archivo) {
    if(!nodo) return;
    
    if(nodo->let != -1) {
        codigo[profundidad] = '\0';
        char caracter = nodo->let;
        
        // Guardar: CARACTER|FRECUENCIA|CODIGO
        if(caracter == ' ') {
            fprintf(archivo, "[ESPACIO]|%d|%s\n", nodo->dato, codigo);
        } else if(caracter == '\n') {
            fprintf(archivo, "[ENTER]|%d|%s\n", nodo->dato, codigo);
        } else if(caracter == '\t') {
            fprintf(archivo, "[TAB]|%d|%s\n", nodo->dato, codigo);
        } else {
            fprintf(archivo, "%c|%d|%s\n", caracter, nodo->dato, codigo);
        }
        return;
    }
    
    codigo[profundidad] = '0';
    guardarCodigosRecursivo(nodo->izq, codigo, profundidad + 1, archivo);
    
    codigo[profundidad] = '1';
    guardarCodigosRecursivo(nodo->der, codigo, profundidad + 1, archivo);
}

// Decodificar desde archivo
char* decodificarDesdeArchivo(char *codigoBinario) {
    FILE *archivo = fopen("huffman_data.txt", "r");
    if(!archivo) {
        return NULL;
    }
    
    char linea[1000];
    char caracter[50];
    int frecuencia;
    char codigo[100];
    char *resultado = malloc(1000 * sizeof(char));
    int posResultado = 0;
    
    // Saltar las primeras dos líneas (texto original y código binario)
    fgets(linea, sizeof(linea), archivo);
    fgets(linea, sizeof(linea), archivo);
    fgets(linea, sizeof(linea), archivo); // TABLA_CODIGOS:
    
    int lenCodigo = strlen(codigoBinario);
    int i = 0;
    
    while(i < lenCodigo) {
        // Buscar el código más largo que coincida
        int encontrado = 0;
        
        for(int len = 1; len <= lenCodigo - i && len < 100; len++) {
            char codigoTemp[100];
            strncpy(codigoTemp, codigoBinario + i, len);
            codigoTemp[len] = '\0';
            
            // Volver al inicio de la tabla de códigos
            fseek(archivo, 0, SEEK_SET);
            fgets(linea, sizeof(linea), archivo);
            fgets(linea, sizeof(linea), archivo);
            fgets(linea, sizeof(linea), archivo);
            
            // Buscar en el archivo
            while(fgets(linea, sizeof(linea), archivo)) {
                sscanf(linea, "%[^|]|%d|%s", caracter, &frecuencia, codigo);
                
                if(strcmp(codigo, codigoTemp) == 0) {
                    // Encontrado!
                    if(strcmp(caracter, "[ESPACIO]") == 0) {
                        resultado[posResultado++] = ' ';
                    } else if(strcmp(caracter, "[ENTER]") == 0) {
                        resultado[posResultado++] = '\n';
                    } else if(strcmp(caracter, "[TAB]") == 0) {
                        resultado[posResultado++] = '\t';
                    } else {
                        resultado[posResultado++] = caracter[0];
                    }
                    i += len;
                    encontrado = 1;
                    break;
                }
            }
            
            if(encontrado) break;
        }
        
        if(!encontrado) {
            fclose(archivo);
            free(resultado);
            return NULL;
        }
    }
    
    resultado[posResultado] = '\0';
    fclose(archivo);
    return resultado;
}

// Mostrar tabla de frecuencias
void mostrarTablaFrequencias(LisIndx *tabfreq){
    printf("\n");
    
    for(Nodo *p = tabfreq->lista; p; p = p->sig){
        nArb *nodo = (nArb*)p->dato;
        char c = nodo->let;
        
        printf("Caracter: ");
        if(c == ' ') {
            printf("[espacio]");
        } else if(c == '\n') {
            printf("[enter]");
        } else if(c == '\t') {
            printf("[tab]");
        } else {
            printf("%c", c);
        }
        printf("\nFrecuencia: %d\n\n", nodo->dato);
    }
}

// Mostrar tabla de códigos en consola
void mostrarTablaCodigos(nArb *ArbCod){
    char codigo[100];
    mostrarCodigosRec(ArbCod, codigo, 0);
}

void mostrarCodigosRec(nArb *nodo, char *codigo, int profundidad){
    if(!nodo) return;
    
    if(nodo->let != -1){
        codigo[profundidad] = '\0';
        char caracter = nodo->let;
        
        printf("Caracter: ");
        if(caracter == ' ') {
            printf("[espacio]");
        } else if(caracter == '\n') {
            printf("[enter]");
        } else if(caracter == '\t') {
            printf("[tab]");
        } else {
            printf("%c", caracter);
        }
        printf("\nFrecuencia: %d", nodo->dato);
        printf("\nCodigo: %s", codigo);
        printf("\nBits: %d\n\n", profundidad);
        return;
    }
    
    codigo[profundidad] = '0';
    mostrarCodigosRec(nodo->izq, codigo, profundidad + 1);
    
    codigo[profundidad] = '1';
    mostrarCodigosRec(nodo->der, codigo, profundidad + 1);
}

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

    imprimirArbol(raiz->der, nivel + 1);

    for (int i = 0; i < nivel; i++)
        printf("    ");

    if (raiz->let == -1)
        printf("[%d]\n", raiz->dato);
    else
        printf("'%c' (%d)\n", raiz->let, raiz->dato);

    imprimirArbol(raiz->izq, nivel + 1);
}

void limpiarBuffer() {
    char c;
    do {
        c = getchar();
    } while (c != '\n');
}