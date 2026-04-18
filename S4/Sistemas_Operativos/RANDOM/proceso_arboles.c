#include <stdio.h>
#include <stdlib.h>
# include <unistd.h>
#include <sys/wait.h>
//15/03/2026
//Arbol de procesos (la foto esta en el telefono)
//Si te preguntas por que un hijo tiene el valor del i de su padre, recuerda que al crear un proceso con fork, este copia al proceso padre, en el instante que fue invocado, es decir, lo que estaba haciendo su padre, el lo continua.

void Ej1();
void Ej2();
void Ej3();

int main(){
    Ej2();
}
void Ej1(){
    int idp, idp2, idp3;
    for(int i=0; i<3; i++){
        idp = fork();
        if(idp){
            printf("Nodo %d.0, Soy: %d, Padre: %d\n", i, getpid(),getppid());
            wait(0);
            exit(0);
        } else if(i==2){
            printf("Nodo %d.0, Soy: %d, Padre: %d\n", i+1, getpid(),getppid());
            for(int j=0; j<3; j++){
                idp2 = fork();
                if(!idp2){
                    idp3 = fork();
                    if(!idp3){
                        printf("Nodo %d.%d.1, Soy: %d, Padre: %d\n", i+1, j+1, getpid(),getppid());
                        exit(0);
                    } else {
                        printf("Nodo %d.%d, Soy: %d, Padre: %d\n", i+1, j+1, getpid(),getppid());
                        exit(0);
                    }
                }
            }
            wait(0);
            exit(0);
        } else {
            //los hijos deben de continuar el ciclo
        }
    }
}

void Ej2(){
    int idp1, idp2, idp3;
    printf("Nodo 0, Soy: %d, Padre: %d\n", getpid(),getppid());
    for(int i=0; i<4; i++){
        idp1 = fork();
        if(!idp1){
            switch(i){
            case 0:
                
                for(int j=0; j<3; j++){
                    idp2 = fork();
                    if(!idp2){
                        printf("Nodo 0.%d.%d, Soy: %d, Padre: %d\n", i+1, j+1, getpid(),getppid());
                        exit(0);
                    }
                }printf("Nodo 0.%d, Soy: %d, Padre: %d\n", i+1,getpid(),getppid());
                wait(0);
                exit(0);
            break;
            case 1:
                for(int j=0; j<3; j++){
                    idp2 = fork();
                    if(idp2){
                        printf("Nodo 0.%dx%d, Soy: %d, Padre: %d\n", i+1, j+1, getpid(),getppid());
                        wait(0);
                        exit(0);
                    } else if(i==2){
                        printf("Nodo 0.%d.%d, Soy: %d, Padre: %d\n", i+1, j+1, getpid(),getppid());
                        for(int k=0; k<2; k++){
                            idp3 = fork();
                            if(!idp3){
                                printf("Nodo 0.%dx%d.%d, Soy: %d, Padre: %d\n", i+1, j+1, k+1, getpid(),getppid());
                                exit(0);
                            }
                        }
                        wait(0);
                        exit(0);
                    }
                }printf("Nodo 0.%d, Soy: %d, Padre: %d\n", i+1,getpid(),getppid());
                wait(0);
                exit(0);
            break;
            case 2:
            break;
            case 3:
            break;
        }
        
        }
    }
    wait(0);
    exit(0);
}

void Ej3();

//Con if
/*
if(!idp){
        int idp2 = fork();
        if(!idp2){
            printf("Soy el nodo 3\n");
            exit(0);
        } else {
            wait(0);
            printf("Soy el nodo 2\n");
            exit(0);
        }
    } else {
        wait(0);
        printf("Soy el nodo 1\n");
        exit(0);
    }
*/

//Hijos con un mismo padre
//Al hijo no se le permite continuar con el for, obligandolo a terminarse cuando se anuncia
/*
int idp, idp2;
    idp = fork();
    if(!idp){
        for(int i=0; i<5; i++){
            idp2 = fork();
            if(!idp2){
                printf("Nodo 2.%d, Soy: %d, Padre: %d\n", i+1, getpid(),getppid());
                exit(0);
            }
        }
        wait(0);
        printf("Nodo 2.0, Soy: %d, Padre: %d\n", getpid(),getppid());
        exit(0);
    } else {
        wait(0);
        printf("Nodo 1.0, Soy: %d, Padre: %d\n", getpid(),getppid());
        exit(0);
    }
*/
//LA MAMA DE LA MAMA DE LA MAMA... (Hijos que tienen hijos)
//En este caso, al hijo se le permite continuar con el for lo que provoca que pueda crear un proceso y luego esperar a que su hijo acabe, asi de forma consecutiva
/*
int idp, idp2;
    idp = fork();
    if(!idp){
        for(int i=0; i<4; i++){
            idp2 = fork();
            if(idp2){
                wait(0);
                printf("Nodo %d, Soy: %d, Padre: %d\n", i+2, getpid(),getppid());
                exit(0);
            }
        }
    } else {
        wait(0);
        printf("Nodo 1, Soy: %d, Padre: %d\n", getpid(),getppid());
        exit(0);
    }
*/