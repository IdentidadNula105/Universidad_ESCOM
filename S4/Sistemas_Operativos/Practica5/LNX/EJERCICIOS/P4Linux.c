#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

/*
 * Función que construye una rama específica del árbol.
 * profActual: Nivel vertical actual en el que se encuentra el proceso.
 * profTotal: Número total de nodos verticales que tiene esta rama antes de abrirse.
 * numHojas: Cantidad de procesos hijos finales que creará el último nodo vertical.
 */
void extender_rama(int idRama, int profActual, int profTotal, int numHojas) {
    printf("Rama %d (Nivel %d) | Mi PID: %d | PID de mi padre: %d\n", 
           idRama, profActual, getpid(), getppid());

    if (profActual < profTotal) {
        pid_t pid = fork();
        if (pid < 0) {
            perror("Error al crear proceso vertical");
            exit(1);
        } else if (pid == 0) {
            extender_rama(idRama, profActual + 1, profTotal, numHojas);
            exit(0);
        } else {
            printf("Rama %d (Nivel %d, PID %d) | Creé un hijo vertical con PID: %d\n", 
                   idRama, profActual, getpid(), pid);
            wait(NULL);
        }
    } else {
        pid_t pids_hojas[10];
        int i;
        
        for (i = 0; i < numHojas; i++) {
            pids_hojas[i] = fork();
            if (pids_hojas[i] < 0) {
                perror("Error al crear hoja");
                exit(1);
            } else if (pids_hojas[i] == 0) {
                printf("Rama %d (Hoja %d)  | Mi PID: %d | PID de mi padre: %d\n", 
                       idRama, i + 1, getpid(), getppid());
                exit(0);
            }
        }
        printf("Rama %d (Nivel %d, PID %d) | Creé %d hijos (hojas) con PIDs: ", 
               idRama, profActual, getpid(), numHojas);
        for (i = 0; i < numHojas; i++) printf("%d ", pids_hojas[i]);
        printf("\n");
        for (i = 0; i < numHojas; i++) wait(NULL);
    }
}

int main(void) {
    printf("=== Proceso Raíz Main() | Mi PID: %d ===\n\n", getpid());
    
    // Configuración del árbol del pizarrón para las 5 ramas
    int profundidades[5] = {5, 4, 1, 4, 5};
    int hojas[5]         = {4, 3, 5, 3, 4};
    pid_t pids_ramas[5];
    int i;
    
    for (i = 0; i < 5; i++) {
        pids_ramas[i] = fork();
        if (pids_ramas[i] < 0) {
            perror("Error al crear inicio de rama");
            exit(1);
        } else if (pids_ramas[i] == 0) {
            extender_rama(i + 1, 1, profundidades[i], hojas[i]);
            exit(0);
        }
    }

    printf("Proceso Raíz Main() (PID %d) | Creé 5 procesos rama con PIDs: ", getpid());
    for (i = 0; i < 5; i++) printf("%d ", pids_ramas[i]);
    printf("\n\n");
    for (i = 0; i < 5; i++) wait(NULL);
    printf("\n=== Árbol de procesos completado con éxito ===\n");
    return 0;
}