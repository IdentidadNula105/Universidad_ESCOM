#include <windows.h>
#include <tchar.h>
#include <strsafe.h>

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

//DAJR 28/02/2026
//Porgrama que por medio de llamdas al sistema, genera n archivos de forma aleatoria
//con contenido definido dentro del programa, en un directorio especificado.
int main(int argc, TCHAR* argv[]){
    char* cadena[] = {"Hola, sabes donde estoy?\0", "Ostias chaval, las liado :^\0", "A tu casa gorda p##\0", "Compartan compartan\0", "Si funciona??\0", "Victor si lees esto, hola :)\0", "Hora de derivar\0", "Mosso aun no lo firma\0", "ISC >>>>> IA\0"};
    char* nombrearch[] = {"ArchivoAleatorio1.txt", "ArchivoAleatorio2.txt", "ArchivoAleatorio3.txt", "ArchivoAleatorio4.txt", "ArchivoAleatorio5.txt", "ArchivoAleatorio6.txt", "ArchivoAleatorio7.txt", "ArchivoAleatorio8.txt", "ArchivoAleatorio9.txt"};
    srand(time(0));
    int numArch = 1 + rand() % (9 - 1 + 1), fd, archAlea;
    HANDLE hfile;

    if(argc != 2){
        printf("Numero de argumentos insuficiente.\n");
        return 0;
    } else if(SetCurrentDirectory(argv[1])){
        printf("El directorio ya existe.\n");
        return 0;
    }

    CreateDirectory(argv[1], NULL);
    SetCurrentDirectory(argv[1]);
    
    for(int i=0; i<numArch; i++){
        hfile = CreateFile(nombrearch[i], GENERIC_WRITE, 0, NULL, CREATE_NEW, FILE_ATTRIBUTE_NORMAL, NULL);
        archAlea = 1 + rand() % (9 - 1 + 1);
        WriteFile(hfile, cadena[archAlea-1], (DWORD)strlen(cadena[archAlea-1]), 0, NULL);
        CloseHandle(hfile);
    }
    return 0;
}