#include <stdio.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>
#include <stdlib.h>
#include <time.h>

// Matrices globales
int A[10][10], B[10][10];

void imprimir_matriz(int M[10][10]) {
    int i, j;

    for(i = 0; i < 10; i++) {
        for(j = 0; j < 10; j++)
            printf("%6d ", M[i][j]);

        printf("\n");
    }
}

void llenar_matrices() {
    srand(time(NULL));
    int i, j;

    for(i = 0; i < 10; i++)
        for(j = 0; j < 10; j++) {
            A[i][j] = rand() % 10 + 1;
            B[i][j] = rand() % 10 + 1;
        }

    printf("\nMATRIZ A ORIGINAL\n");
    imprimir_matriz(A);

    printf("\nMATRIZ B ORIGINAL\n");
    imprimir_matriz(B);
}

// Guarda una matriz en archivo para que los hijos puedan leerla
void guardar_matriz_archivo(char* nombre, int M[10][10]) {
    FILE* f = fopen(nombre, "w");
    int i, j;

    for(i = 0; i < 10; i++) {
        for(j = 0; j < 10; j++)
            fprintf(f, "%d ", M[i][j]);

        fprintf(f, "\n");
    }

    fclose(f);
}

int main() {

    llenar_matrices();

    // Guardar A y B en archivos para que cada proceso hijo las lea
    guardar_matriz_archivo("matriz_A.txt", A);
    guardar_matriz_archivo("matriz_B.txt", B);

    pid_t pid1, pid2, pid3, pid4, pid5, pid6;

    struct timespec inicio_total, fin_total;
    double tiempo_total;
    char** args;

    clock_gettime(CLOCK_MONOTONIC, &inicio_total);

    // --- Proceso 1: Suma ---
    pid1 = fork();
    if(pid1 < 0) {
        fprintf(stderr, "Fork Fallido");
        exit(-1);
    } else if(pid1 == 0) {
        args = malloc(2 * sizeof(char*));
        args[0] = "./op_suma";
        args[1] = NULL;
        execv("./op_suma", args);
    } else {
        /*
        TCpid = wait(&status);
        fin_op = clock();
        tiempo_suma = (double)(fin_op - inicio_op) / CLOCKS_PER_SEC;
        printf("\nEl proceso hijo con pid = %d terminó con estado = %d \n", TCpid, status);
        printf("Tiempo SUMA: %.6f s\n", tiempo_suma);
        */
        
    }

    // --- Proceso 2: Resta ---
    pid2 = fork();
    if(pid2 < 0) {
        fprintf(stderr, "Fork Fallido");
        exit(-1);
    } else if(pid2 == 0) {
        args = malloc(2 * sizeof(char*));
        args[0] = "./op_resta";
        args[1] = NULL;
        execv("./op_resta", args);
    } else {
        /*
        TCpid = wait(&status);
        fin_op = clock();
        tiempo_resta = (double)(fin_op - inicio_op) / CLOCKS_PER_SEC;
        printf("\nEl proceso hijo con pid = %d terminó con estado = %d \n", TCpid, status);
        printf("Tiempo RESTA: %.6f s\n", tiempo_resta);
        */
    }

    // --- Proceso 3: Multiplicacion ---
    pid3 = fork();
    if(pid3 < 0) {
        fprintf(stderr, "Fork Fallido");
        exit(-1);
    } else if(pid3 == 0) {
        args = malloc(2 * sizeof(char*));
        args[0] = "./op_multiplicacion";
        args[1] = NULL;
        execv("./op_multiplicacion", args);
    } else {
        /*
        TCpid = wait(&status);
        fin_op = clock();
        tiempo_mult = (double)(fin_op - inicio_op) / CLOCKS_PER_SEC;
        printf("\nEl proceso hijo con pid = %d terminó con estado = %d \n", TCpid, status);
        printf("Tiempo MULTIPLICACION: %.6f s\n", tiempo_mult);
        */
        
    }

    // --- Proceso 4: Transpuesta ---
    pid4 = fork();
    if(pid4 < 0) {
        fprintf(stderr, "Fork Fallido");
        exit(-1);
    } else if(pid4 == 0) {
        args = malloc(2 * sizeof(char*));
        args[0] = "./op_transpuesta";
        args[1] = NULL;
        execv("./op_transpuesta", args);
    } else {
        /*
        TCpid = wait(&status);
        fin_op = clock();
        tiempo_trans = (double)(fin_op - inicio_op) / CLOCKS_PER_SEC;
        printf("\nEl proceso hijo con pid = %d terminó con estado = %d \n", TCpid, status);
        printf("Tiempo TRANSPUESTA: %.6f s\n", tiempo_trans);
        */
    }

    // --- Proceso 5: Inversa ---
    pid5 = fork();
    if(pid5 < 0) {
        fprintf(stderr, "Fork Fallido");
        exit(-1);
    } else if(pid5 == 0) {
        args = malloc(2 * sizeof(char*));
        args[0] = "./op_inversa";
        args[1] = NULL;
        execv("./op_inversa", args);
    } else {
        /*
        TCpid = wait(&status);
        fin_op = clock();
        tiempo_inv = (double)(fin_op - inicio_op) / CLOCKS_PER_SEC;
        printf("\nEl proceso hijo con pid = %d terminó con estado = %d \n", TCpid, status);
        printf("Tiempo INVERSA: %.6f s\n", tiempo_inv);
        */
    }

    
    waitpid(pid1, NULL, 0);
    waitpid(pid2, NULL, 0);
    waitpid(pid3, NULL, 0);
    waitpid(pid4, NULL, 0);
    waitpid(pid5, NULL, 0);
    
    // --- Proceso 6: Mostrar ---
    pid6 = fork();
    if(pid6 < 0) {
        fprintf(stderr, "Fork Fallido");
        exit(-1);
    } else if(pid6 == 0) {
        args = malloc(2 * sizeof(char*));
        args[0] = "./op_mostrar";
        args[1] = NULL;
        execv("./op_mostrar", args);
    } else {
        /*
        TCpid = wait(&status);
        fin_op = clock();
        tiempo_mostrar = (double)(fin_op - inicio_op) / CLOCKS_PER_SEC;
        printf("\nEl proceso hijo con pid = %d terminó con estado = %d \n", TCpid, status);
        printf("Tiempo MOSTRAR: %.6f s\n", tiempo_mostrar);
        */
    }
    waitpid(pid6, NULL, 0);
    
    clock_gettime(CLOCK_MONOTONIC, &fin_total);

    tiempo_total = (fin_total.tv_sec - inicio_total.tv_sec) + (fin_total.tv_nsec - inicio_total.tv_nsec) / 1E9;
    
    printf("TIEMPO TOTAL   : %.10f s\n", tiempo_total);
    printf("\n");

    return 0;
}
