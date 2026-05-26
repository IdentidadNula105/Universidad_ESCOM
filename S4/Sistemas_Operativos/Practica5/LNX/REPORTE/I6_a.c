#include <stdio.h>
#include <unistd.h>
#include <stdlib.h>
#include <sys/types.h>

int main(){
    pid_t pid;
    char *argv[3];
    argv[0]="I6_b";
    argv[1]="Desde el Hijo";
    argv[2]=NULL;
    if((pid=fork())==0){
    printf("Soy el hijo ejecutando: %s\n", argv[0]);
    execv(argv[0],argv);

    printf("Hola, soy el hijo de nuevo.");
    
    } else {
    wait(0);
    printf("Soy el Padre\n");
    exit(0);
    }
}