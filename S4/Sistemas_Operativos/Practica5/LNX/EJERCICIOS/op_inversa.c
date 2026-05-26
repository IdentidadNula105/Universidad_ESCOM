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

double determinante(double M[10][10], int n) {

    if(n == 1)
        return M[0][0];

    double det = 0;
    double sub[10][10];
    int i, j, k, l;

    for(i = 0; i < n; i++) {
        for(j = 1; j < n; j++) {

            l = 0;
            for(k = 0; k < n; k++) {
                if(k != i) {
                    sub[j - 1][l] = M[j][k];
                    l++;
                }
            }
        }

        double signo = (i % 2 == 0) ? 1 : -1;
        det += signo * M[0][i] * determinante(sub, n - 1);
    }

    return det;
}

void cofactores(double M[10][10], double C[10][10], int n) {
    int i, j, r, s, p, q;
    double sub[10][10];

    for(i = 0; i < n; i++) {
        for(j = 0; j < n; j++) {

            p = 0;
            for(r = 0; r < n; r++) {
                if(r != i) {

                    q = 0;
                    for(s = 0; s < n; s++) {
                        if(s != j) {
                            sub[p][q] = M[r][s];
                            q++;
                        }
                    }
                    p++;
                }
            }

            double signo = ((i + j) % 2 == 0) ? 1 : -1;
            C[i][j] = signo * determinante(sub, n - 1);
        }
    }
}

void transponer_d(double M[10][10], double T[10][10], int n) {
    int i, j;

    for(i = 0; i < n; i++)
        for(j = 0; j < n; j++)
            T[i][j] = M[j][i];
}

int main() {
    double dA[10][10], dB[10][10];
    int i, j;

    leer_matriz_archivo("matriz_A.txt", A);
    leer_matriz_archivo("matriz_B.txt", B);

    for(i = 0; i < 10; i++)
        for(j = 0; j < 10; j++) {
            dA[i][j] = (double)A[i][j];
            dB[i][j] = (double)B[i][j];
        }

    double dA_det = determinante(dA, 10);
    double dB_det = determinante(dB, 10);

    FILE* f = fopen("resultado_inversa.txt", "w");

    if(dA_det == 0) {
        fprintf(f, "Matriz A es singular, no tiene inversa.\n");
    } else {
        double CA[10][10], adjA[10][10], invA[10][10];

        cofactores(dA, CA, 10);
        transponer_d(CA, adjA, 10);

        for(i = 0; i < 10; i++)
            for(j = 0; j < 10; j++)
                invA[i][j] = adjA[i][j] / dA_det;

        fprintf(f, "Inversa de A:\n");

        for(i = 0; i < 10; i++) {
            for(j = 0; j < 10; j++)
                fprintf(f, "%10.4f ", invA[i][j]);

            fprintf(f, "\n");
        }
    }

    if(dB_det == 0) {
        fprintf(f, "Matriz B es singular, no tiene inversa.\n");
    } else {
        double CB[10][10], adjB[10][10], invB[10][10];

        cofactores(dB, CB, 10);
        transponer_d(CB, adjB, 10);

        for(i = 0; i < 10; i++)
            for(j = 0; j < 10; j++)
                invB[i][j] = adjB[i][j] / dB_det;

        fprintf(f, "Inversa de B:\n");

        for(i = 0; i < 10; i++) {
            for(j = 0; j < 10; j++)
                fprintf(f, "%10.4f ", invB[i][j]);

            fprintf(f, "\n");
        }
    }

    fclose(f);

    printf("\n Proceso INVERSA (pid = %d) terminado.", getpid());

    return 0;
}
