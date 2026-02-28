/*
18/05/2025
En esta practica se codificara las funciones para una lista circular, la cual
basicamente es que el ultimo apunte al primero.
Las funciones son:
- Crear
- Insertar
- Eliminar
- Recorrer
- Avanzar al siguiente
Mas aparte, se tendra que implementar en un carrusel (sin interfaz, obviamente)
*/

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

typedef struct nodoL{
    void *dato;
    struct nodoL *sig;
}NodoL;

void *CrearNC(NodoL** list){
    *list=(NodoL*)NULL;
}

NodoL *InsertarNC(void* dato, NodoL* list){
    NodoL *p, *q;
    p=(NodoL*)malloc(sizeof(NodoL));
    p->dato=dato;
    if(!list){
        p->sig=p;
        return p;
    } else {
        p->sig=list->sig;
        list->sig=p;
        return list;
    }
}

void EliminarNC(NodoL *list){
    NodoL* p;
    if(!list) return;
    if(list==list->sig){
        free(list);
        return;
    }
    p=list->sig;
    list->sig=p->sig;
    free(p);
}

void RecorrerLC(NodoL* list, void(*f)(void*)){
    NodoL* p;
    p=list->sig;
    do{
        f(p->dato);
        p=p->sig;
    } while(p!=list->sig);
}

void SiguienteNC(NodoL **list){
    NodoL* p;
    p=*list;
    *list=p->sig;
}


void prtCad(void *dato){
    printf("\n-> %s", (char*)dato);
}

void clearBuffer() {
    int c;
    while ((c = getchar()) != '\n' && c != EOF) {}
}

char* spacecat(char* comando, char* dir){
    int tamcom=strlen(comando);
    int tamdir=strlen(dir);
    int tamcad= tamcom+tamdir+2;
    char* new= (char*)malloc(tamcad*sizeof(char));
    for(int i=0; i<tamcom; i++) new[i]=comando[i];
    new[tamcom]=' ';
    for(int i=tamcom+1, j=0; j<tamdir; i++, j++) new[i]=dir[j];
    new[tamcad-1]='\0';
    return new;
}

char* doblecomillacat(char* texto){
    int tamcad=strlen(texto)+3;
    char* new= (char*)malloc(tamcad*sizeof(char));
    new[0]='"';
    for(int i=1, j=0; i<tamcad-2; i++, j++) new[i]=texto[j];
    new[tamcad-2]='"';
    new[tamcad-1]='\0';
    return new;
}

void EjecutarComando(char *comando){
    if(strcmp(comando, "dir")==0){
        system(comando);
    } else if(strcmp(comando, "mkdir")==0 || 
            strcmp(comando, "rmdir")==0 || 
            strcmp(comando, "del")==0 || 
            strcmp(comando, "start")==0){
        char cadena[100];
        printf("\nIngrese el nombre del directorio/archivo: ");
        scanf("%[^\n]", &cadena);
        clearBuffer();
        system(spacecat(comando, cadena));
    } else if(strcmp(comando, "find")==0){
        char cadena1[30];
        char cadena2[30];
        printf("\nIngrese el texto a buscar: ");
        scanf("%[^\n]", &cadena1);
        clearBuffer();
        printf("\nIngrese el nombre del directorio/archivo: ");
        scanf("%[^\n]", &cadena2);
        clearBuffer();
        system(spacecat(spacecat(comando, doblecomillacat(cadena1)), cadena2));
    } else {
        printf("xd");
    }
}

void CarruselComandos(NodoL* lc){
    char go;
    printf("\nLista de comandos disponibles:");
    RecorrerLC(lc, &prtCad);
    printf("\nControles: Siguiente comando: (n) | Ejecutar comando: (e) | Salir del carrusel: (x)\n");
    
    while(1){
        printf("\nComando actual: %s\n", (char*)lc->sig->dato);
        go=getchar();
        clearBuffer();
        if(go=='n' || go=='N'){
            SiguienteNC(&lc);
        } else if(go=='e' || go=='E'){
            EjecutarComando((char*)lc->sig->dato);
        } else if(go=='x' || go=='X'){
            printf("Saliendo del carrusel ...");
            break;
        } else {
            printf("\nCOMANDO NO RECONOCIDO");
        }
    }
    
}
int main(){
    NodoL* LC;
    char* a="dir", *b="mkdir", *c="rmdir", *d="del", *e="find", *f="start";
    CrearNC(&LC);
    
    LC=InsertarNC(a, LC);
    LC=InsertarNC(b, LC);
    LC=InsertarNC(c, LC);
    LC=InsertarNC(d, LC);
    LC=InsertarNC(e, LC);
    LC=InsertarNC(f, LC);
    
    CarruselComandos(LC);
}