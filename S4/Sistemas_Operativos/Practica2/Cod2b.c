#include <windows.h>
#include <tchar.h>
#pragma comment(lib, "User32.lib")

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
//DAJR 28/02/2026
//Porgrama que por medio de llamdas al sistema, cambia los permisos de un archivo seleccionado por el usuario dentro del directorio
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

int cambiarPermiso(int idarch, int per, Nodo* lst);

int main(int argc, TCHAR* argv[]){
    int opcion, nsubDir=0,i, permiso;
    char* com ="\\*", *nombrerut, *buffer;
    Nodo* lst = NULL;
    WIN32_FIND_DATA findFileData;
    HANDLE hFind;
    
    if(argc > 2){
        printf("Demasiados argumentos.\n");
        return 0;
    }else if(argc==2){
        if(!SetCurrentDirectory(argv[1])){
            printf("El directorio no existe o no se encuentra.\n");
            return 0;
        } else {
            //Para que funcione, tenemos que enviar una ruta que termine con \*
            hFind = FindFirstFile(strcat(argv[1], com), &findFileData);
        }
    } else {
        hFind = FindFirstFile(".\\*", &findFileData);
    }
    do {
        if(nsubDir>1){
            nombrerut = malloc(PATH_MAX);
            nombrerut = strcpy(nombrerut, findFileData.cFileName);
            lst = crearNodo(nombrerut, lst);
        } 
        nsubDir++;
    } while (FindNextFile(hFind, &findFileData)); 
    nsubDir-=2;//hay dos directorios como '.' y '..', esos los omitimos

    if(!nsubDir){
        printf("No hay archivos en el directorio.\n");
        return 0;
    }

    do{
        i=1;
        printf("\nSelecione el archivo que desee modificar su acceso:\n");
        for(Nodo* p=lst; p; p=p->sig, i++) printf("%d. %s\n", i, (char*)p->dato);
        scanf("%d", &opcion);
    }while(opcion<0 || opcion>nsubDir);
    
    do{
        printf("\nSeleccione el nuevo permiso:\n1. Lectura\n2. Lectura y Escritura\n3. Lectura y Ejecucion\n4. Todos\n");
        scanf("%d", &permiso);
    }while(permiso<1 || permiso>4);
    
    cambiarPermiso(opcion, permiso, lst);

    FindClose(hFind);
    return 0;
}

int cambiarPermiso(int idarch, int per,  Nodo* lst){
    int tamdir = 1;
    char comando[1024],*nombreUsu;
    Nodo* p = lst;
    while(tamdir != idarch){
        p = p->sig;
        tamdir++;
    }
    
    snprintf(comando,sizeof(comando), "icacls \"%s\" /t /inheritance:d /remove \"%%username%%\"", p->dato);
    system(comando);

    if(per==1){
        snprintf(comando,sizeof(comando), "icacls \"%s\" /t /Grant:r  \"%%username%%\":R", p->dato);
    } else if(per==2){
        snprintf(comando,sizeof(comando), "icacls \"%s\" /t /Grant:r \"%%username%%\":(R,W)", p->dato);
    } else if(per==3){
        snprintf(comando,sizeof(comando), "icacls \"%s\" /t /Grant:r \"%%username%%\":RX", p->dato);
    }else if(per==4){
        snprintf(comando,sizeof(comando), "icacls \"%s\" /t /Grant:r \"%%username%%\":F", p->dato);
    } else {

    }

    system(comando);
    return 1;
}