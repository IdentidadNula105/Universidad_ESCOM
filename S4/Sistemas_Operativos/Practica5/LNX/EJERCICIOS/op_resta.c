#include <stdio.h>
#include <stdlib.h>

int A[10][10], B[10][10];

void leer_matriz_archivo(char* nombre, int M[10][10]) {
    FILE* f = fopen(nombre, "r");
    int i, j;

    for(i = 0; i < 10; i++)
        for(j = 0; j < 10; j++)
            fscanf(f, "%d", &M[i][j]);

    fclose(f);
}

void escribir_matriz_archivo(char* nombre, int M[10][10]) {
    FILE* f = fopen(nombre, "w");
    int i, j;

    for(i = 0; i < 10; i++) {
        for(j = 0; j < 10; j++)
            fprintf(f, "%6d ", M[i][j]);

        fprintf(f, "\n");
    }

    fclose(f);
}

int main() {
    int R[10][10];
    int i, j;

    leer_matriz_archivo("matriz_A.txt", A);
    leer_matriz_archivo("matriz_B.txt", B);

    for(i = 0; i < 10; i++)
        for(j = 0; j < 10; j++)
            R[i][j] = A[i][j] - B[i][j];

    escribir_matriz_archivo("resultado_resta.txt", R);

    printf("\n Proceso RESTA (pid = %d) terminado.", getpid());

    return 0;
}
