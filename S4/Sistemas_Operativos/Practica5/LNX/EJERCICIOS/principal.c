#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>
#include <sys/types.h>

int main() {
    pid_t hijo_principal;

    // Se crea el primer proceso hijo a partir del padre 
    hijo_principal = fork();

    if (hijo_principal < 0) {
        perror("Error al crear el proceso hijo");
        exit(1);
    } else if (hijo_principal == 0) {
        // --- CÓDIGO DEL PRIMER HIJO ---
        // Este proceso es el encargado de crear a los otros tres 
        printf("Soy el hijo intermedio (PID: %d). Creando 3 procesos sub-hijos...\n", getpid());

        pid_t sub_hijo1, sub_hijo2, sub_hijo3;

        // Sub-hijo 1: Ejecuta el evaluador de expresiones (Dijkstra) 
        sub_hijo1 = fork();
        if (sub_hijo1 == 0) {
            printf("Sub-hijo 1 (PID: %d): Iniciando Evaluador de Expresiones...\n", getpid());
            execl("./practica1", "practica1", NULL);
            perror("Error al ejecutar practica1");
            exit(1);
        }

        // Sub-hijo 2: Ejecuta el administrador de permisos (chmod) 
        sub_hijo2 = fork();
        if (sub_hijo2 == 0) {
            printf("Sub-hijo 2 (PID: %d): Iniciando Cambio de Permisos...\n", getpid());
            execl("./practica2", "practica2", NULL);
            perror("Error al ejecutar practica2");
            exit(1);
        }

        // Sub-hijo 3: Ejecuta el cálculo de matrices inversas
        sub_hijo3 = fork();
        if (sub_hijo3 == 0) {
            printf("Sub-hijo 3 (PID: %d): Iniciando Calculo de Matrices...\n", getpid());
            execl("./matrices", "matrices", NULL);
            perror("Error al ejecutar matrices");
            exit(1);
        }

        // El hijo intermedio espera a que sus 3 procesos terminen
        for(int i = 0; i < 3; i++) wait(NULL);
        
        printf("\n[Hijo Intermedio]: Mis 3 sub-procesos han finalizado.\n");
        exit(0);

    } else {
        // --- CÓDIGO DEL PADRE ---
        printf("Soy el padre original (PID: %d). Esperando la finalizacion de la rama...\n", getpid());
        wait(NULL); 
        printf("La jerarquia de procesos ha terminado con exito.\n");
        exit(0);
    }

    return 0;
}