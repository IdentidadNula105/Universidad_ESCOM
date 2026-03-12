#include <unistd.h>
#include <dirent.h>
#include <sys/stat.h>

#include <stdio.h>
#include <stdlib.h>

//DAJR 28/02/2026
//Porgrama que por medio de llamdas al sistema, cambia los permisos de un archivo seleccionado por el usuario dentro del directorio
//NOTA: no funciona con subdirectorios, tendria que implementarse de forma recursiva (es decir, cambiar los archivos de un directorio y si hay otro, cambiar los archivos de ese ...)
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

int cambiarPermiso(int idarch, int per, Nodo* lst);//de forma octal por supuesto

int main(int argc, char* argv[]){
    int opcion, nsubDir, i, permiso;
    DIR* dir;
    struct dirent *entry;
    Nodo* lst = NULL;
    
    if(argc > 2){
        printf("Demasiados argumentos.\n");
        return 0;
    }

    if(argc==2){
        if(chdir(argv[1])==-1){
            printf("El directorio no existe o no se encuentra.\n");
            return 0;
        }
    }

    dir = opendir(".");
    if(!dir){
        printf("Error al abrir el directorio.\n");
        return 0;
    }
    
    for(nsubDir=0; entry = readdir(dir); nsubDir++) 
    if(nsubDir>1) lst = crearNodo((void*)entry->d_name, lst);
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
    
    if(permiso==1)
        permiso = 0444;
    else if(permiso==2)
        permiso = 0666;
    else if(permiso==3)
        permiso = 0555;
    else if(permiso==4)
        permiso = 0777;
    
    cambiarPermiso(opcion, permiso, lst);
    
    closedir(dir);
    return 0;
}

int cambiarPermiso(int idarch, int per,  Nodo* lst){
    int tamdir = 1;
    Nodo* p = lst;
    while(tamdir != idarch){
        p = p->sig;
        tamdir++;
    }
    chmod((char*)p->dato, per);
    return 1;
}