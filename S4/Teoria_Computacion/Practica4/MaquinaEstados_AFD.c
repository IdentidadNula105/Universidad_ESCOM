//DAJR Y MPN 22/04/2026
//Programa que dado cualquier Automata representado como una quintupla en un archivo, valida si una cadena pertenece a el.

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_LINE 2000
#define MAX_CAD 100

struct nodo{
    void* dato;
    struct nodo *sig;
};
typedef struct nodo Nodo;

Nodo *crearNodo(void* dato, Nodo *sig){
    Nodo *nvo=(Nodo*)malloc(sizeof(Nodo));
    nvo->dato=dato;
    nvo->sig=sig;
    return nvo;
}

struct Auto{
    char** Alf, **Est, **EstIni, **EstFin;
    int** FunTrans;
    int nAlf, nEst, nEstIni, nEstFin;
};
typedef struct Auto Automata;

Automata* crearAutomata(char** Alf, char** Est, char** EstIni, char** EstFin, int** FunTrans, int nAlf, int nEst, int nEstIni, int nEstFin){
    Automata* Auto = malloc(sizeof(Automata));
    if(!Auto) return (Automata*)NULL;

    Auto->Alf = Alf;
    Auto->Est = Est;
    Auto->EstIni = EstIni;
    Auto->EstFin = EstFin;
    Auto->FunTrans = FunTrans;
    
    Auto->nAlf = nAlf;
    Auto->nEst = nEst;
    Auto->nEstIni = nEstIni;
    Auto->nEstFin = nEstFin;

    return Auto;
}

void printAuto(Automata* Auto){
    if(!Auto) printf("\nNo existe.");
    printf("Alfabeto: ");
    for(int i=0; i< Auto->nAlf; i++) printf(" %s", Auto->Alf[i]);

    printf("\nEstados: ");
    for(int i=0; i< Auto->nEst; i++) printf(" %s", Auto->Est[i]);

    printf("\nEstado inicial: ");
    for(int i=0; i< Auto->nEstIni; i++) printf(" %s", Auto->EstIni[i]);

    printf("\nEstados finales: ");
    for(int i=0; i< Auto->nEstFin; i++) printf(" %s", Auto->EstFin[i]);
    
    printf("\nFuncion de transicion: \n");
    printf("     ");
    for(int i=0; i<Auto->nAlf; i++) printf(" %s ", Auto->Alf[i]);
    for(int i = 0; i<Auto->nEst; i++){
        printf("\n%s | ", Auto->Est[i]);
        for(int j = 0; j<Auto->nAlf; j++){
            printf("%s ", Auto->Est[Auto->FunTrans[i][j]]);
        }
    }
    
    return;
}

//Programa
Automata* extractAutomata(char* nameFile);

int checkExpr(Automata* Auto, char* Expr);

int foundIndexEstado(Automata* Auto, char* Est);

int foundIndexAlf(Automata* Auto, char* Alf);

//Manejo de Cadenas
char** strsplit(char* cad, char* delim, int* n);

char* castCharString(char chr);

int main(){
    Automata* Auto1 = NULL;
    char* buffer = malloc(MAX_CAD);
    char* nameFile = malloc(MAX_CAD);

    
    
    while(!Auto1){
        printf("\nIngrese el nombre del archivo: ");
        fgets(nameFile, MAX_CAD, stdin);
        nameFile[strcspn(nameFile, "\n")] = '\0';
        
        Auto1 = extractAutomata(nameFile);
    }    

    printAuto(Auto1);

    while(1){
        printf("\n\nIngrese cadena:\n");
        fgets(buffer, MAX_CAD, stdin);
        buffer[strcspn(buffer, "\n")] = '\0';
        
        if(checkExpr(Auto1, buffer)) 
        printf("SI.");
        else printf("NO.");
    }
    return 0;
}

Automata* extractAutomata(char* nameFile){
    FILE* Arch = fopen(nameFile, "r");
    if(!Arch) return (Automata*)NULL;

    char* Alfabeto = malloc(MAX_LINE);
    char* Estados = malloc(MAX_LINE);
    char* EstIni = malloc(MAX_LINE);
    char* EstFin= malloc(MAX_LINE);
    char* buffer_LINE = malloc(MAX_LINE);
    char **bufer_ELEMENTOS;
    Automata* Auto = crearAutomata(NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0);

    fgets(Alfabeto, MAX_LINE, Arch);
    Alfabeto[strcspn(Alfabeto, "\n")] = '\0';
    //printf("{%s}", Alfabeto);
    Auto->Alf = strsplit(Alfabeto, " ", &(Auto->nAlf));
    
    fgets(Estados, MAX_LINE, Arch);
    Estados[strcspn(Estados, "\n")] = '\0';
    Auto->Est = strsplit(Estados, " ", &(Auto->nEst));
    //printf("{%d}", Auto->nEst);    

    fgets(EstIni, MAX_LINE, Arch);
    EstIni[strcspn(EstIni, "\n")] = '\0';
    Auto->EstIni = strsplit(EstIni, " ", &(Auto->nEstIni));
    
    fgets(EstFin, MAX_LINE, Arch);
    EstFin[strcspn(EstFin, "\n")] = '\0';
    Auto->EstFin = strsplit(EstFin, " ", &(Auto->nEstFin));
    
    Auto->FunTrans = malloc(Auto->nEst*sizeof(int*));
    for(int i = 0; i<Auto->nEst; i++)
        Auto->FunTrans[i] = malloc(Auto->nAlf*sizeof(int));

    for(int i = 0; i<Auto->nEst; i++){
        fgets(buffer_LINE, MAX_LINE, Arch);
        buffer_LINE[strcspn(buffer_LINE, "\n")] = '\0';
        bufer_ELEMENTOS = strsplit(buffer_LINE, " ", NULL);
        for(int j = 0; j<Auto->nAlf; j++){
            Auto->FunTrans[i][j] = foundIndexEstado(Auto, bufer_ELEMENTOS[j]);
        }
    }    

    fclose(Arch);
    return Auto;
}

int checkExpr(Automata* Auto, char* Expr){
    int Estado_actual = foundIndexEstado(Auto, Auto->EstIni[0]);
    int Estado_siguiente = 0;
    int band = 1, iAlf=0;
    char *cad;
    for(int i = 0; Expr[i]!='\0' && band; i++){
        cad = castCharString(Expr[i]);

        iAlf = foundIndexAlf(Auto, cad);
        if(iAlf==-1){
            return 0;
        }else{
            Estado_siguiente = Auto->FunTrans[Estado_actual][iAlf];
            Estado_actual = Estado_siguiente;
        }
    }
    band = 0;
    //printf("\n{%s}", Auto->Est[Estado_actual]);
    for(int i=0; i<Auto->nEstFin; i++){
        if(!strcmp(Auto->EstFin[i], Auto->Est[Estado_actual])) band = 1;
    }
    return band;
}

int foundIndexEstado(Automata* Auto, char* Est){
    int index = -1;
    for(int i=0; i<Auto->nEst & index==-1; i++){
        if(!strcmp(Est, Auto->Est[i]))
            index = i;
    }
    return index;
}

int foundIndexAlf(Automata* Auto, char* Alf){
    int index = -1;
    for(int i=0; i<Auto->nAlf & index==-1; i++){
        if(!strcmp(Alf, Auto->Alf[i]))
            index = i;
    }
    return index;
}

//Manejo de cadenas
char** strsplit(char* cad, char* delim, int* n){
    char* token, *buffer, **substr, *aux;
    Nodo* Li, *p = NULL;
    int i;
    //printf("{%s, %s}", cad, delim);
    token = strtok(cad, delim);

    for(i=0; token; i++){
        buffer = malloc(MAX_CAD*sizeof(char));
        Li = crearNodo((void*)strcpy(buffer, token), Li);
        //printf("{%s}", token);
        token = strtok(NULL, delim);
        //printf("{%d}", i);
    }

    substr = malloc(i*sizeof(char*));

    p = Li;
    for(int j = i-1; j>=0; j--, p = p->sig){
        substr[j] = (char*)p->dato;
        //printf("{%s}", substr[j]);
    } 

    if(n) *n = i;
    return substr;
}

char* castCharString(char chr){
    char* cad = malloc(2*sizeof(char));
    cad[0] = chr;
    cad[1] = '\0';
    return cad;
}