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

void escribir_dos_matrices_archivo(char* nombre, int M1[10][10], int M2[10][10]) {
    FILE* f = fopen(nombre, "w");
    int i, j;

    fprintf(f, "Transpuesta de A:\n");

    for(i = 0; i < 10; i++) {
        for(j = 0; j < 10; j++)
            fprintf(f, "%6d ", M1[i][j]);

        fprintf(f, "\n");
    }

    fprintf(f, "Transpuesta de B:\n");

    for(i = 0; i < 10; i++) {
        for(j = 0; j < 10; j++)
            fprintf(f, "%6d ", M2[i][j]);

        fprintf(f, "\n");
    }

    fclose(f);
}

int main() {
    int TA[10][10], TB[10][10];
    int i, j;

    leer_matriz_archivo("matriz_A.txt", A);
    leer_matriz_archivo("matriz_B.txt", B);

    for(i = 0; i < 10; i++)
        for(j = 0; j < 10; j++) {
            TA[i][j] = A[j][i];
            TB[i][j] = B[j][i];
        }

    escribir_dos_matrices_archivo("resultado_transpuesta.txt", TA, TB);

    printf("\n Proceso TRANSPUESTA (pid = %d) terminado.", getpid());

    return 0;
}
