#include <stdio.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>
#include <stdlib.h>
#include <time.h>

int A[10][10], B[10][10];

// Reutilizamos tus funciones matemáticas base
double determinante(double M[10][10], int n) {
    if(n == 1) return M[0][0];
    double det = 0, sub[10][10];
    int i, j, k, l;
    for(i = 0; i < n; i++) {
        for(j = 1; j < n; j++) {
            l = 0;
            for(k = 0; k < n; k++) {
                if(k != i) sub[j - 1][l++] = M[j][k];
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
                        if(s != j) sub[p][q++] = M[r][s];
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
    for(int i = 0; i < n; i++)
        for(int j = 0; j < n; j++) T[i][j] = M[j][i];
}

void llenar_matrices() {
    srand(time(NULL));
    for(int i = 0; i < 10; i++) {
        for(int j = 0; j < 10; j++) {
            A[i][j] = rand() % 10 + 1;
            B[i][j] = rand() % 10 + 1;
        }
    }
}

int main() {
    int desc_arch[7][2]; // 7 tuberías para las 7 matrices resultantes
    struct timespec inicio_total, fin_total;
    double tiempo_total;
    pid_t pids[5], pid6;

    llenar_matrices();

    for(int i = 0; i < 7; i++) {
        if(pipe(desc_arch[i]) != 0) {
            perror("Error al crear tubería");
            exit(1);
        }
    }

    clock_gettime(CLOCK_MONOTONIC, &inicio_total);

    // 1. Suma
    if((pids[0] = fork()) == 0) {
        int R[10][10];
        for(int i=0; i<10; i++)
            for(int j=0; j<10; j++) R[i][j] = A[i][j] + B[i][j];
        for(int i=0; i<10; i++) write(desc_arch[0][1], R[i], 10*sizeof(int));
        exit(0);
    }

    // 2. Resta
    if((pids[1] = fork()) == 0) {
        int R[10][10];
        for(int i=0; i<10; i++)
            for(int j=0; j<10; j++) R[i][j] = A[i][j] - B[i][j];
        for(int i=0; i<10; i++) write(desc_arch[1][1], R[i], 10*sizeof(int));
        exit(0);
    }

    // 3. Multiplicación
    if((pids[2] = fork()) == 0) {
        int R[10][10];
        for(int i=0; i<10; i++) {
            for(int j=0; j<10; j++) {
                R[i][j] = 0;
                for(int k=0; k<10; k++) R[i][j] += A[i][k] * B[k][j];
            }
        }
        for(int i=0; i<10; i++) write(desc_arch[2][1], R[i], 10*sizeof(int));
        exit(0);
    }

    // 4. Transpuesta (Usa dos tuberías: 3 y 4)
    if((pids[3] = fork()) == 0) {
        int TA[10][10], TB[10][10];
        for(int i=0; i<10; i++) {
            for(int j=0; j<10; j++) {
                TA[i][j] = A[j][i];
                TB[i][j] = B[j][i];
            }
        }
        for(int i=0; i<10; i++) write(desc_arch[3][1], TA[i], 10*sizeof(int));
        for(int i=0; i<10; i++) write(desc_arch[4][1], TB[i], 10*sizeof(int));
        exit(0);
    }

    // 5. Inversa (Usa dos tuberías de tipo double: 5 y 6)
    if((pids[4] = fork()) == 0) {
        double dA[10][10], dB[10][10], invA[10][10], invB[10][10];
        for(int i=0; i<10; i++) {
            for(int j=0; j<10; j++) {
                dA[i][j] = (double)A[i][j];
                dB[i][j] = (double)B[i][j];
            }
        }
        double dA_det = determinante(dA, 10);
        double dB_det = determinante(dB, 10);

        if(dA_det != 0) {
            double CA[10][10], adjA[10][10];
            cofactores(dA, CA, 10);
            transponer_d(CA, adjA, 10);
            for(int i=0; i<10; i++)
                for(int j=0; j<10; j++) invA[i][j] = adjA[i][j] / dA_det;
            for(int i=0; i<10; i++) write(desc_arch[5][1], invA[i], 10*sizeof(double));
        }
        if(dB_det != 0) {
            double CB[10][10], adjB[10][10];
            cofactores(dB, CB, 10);
            transponer_d(CB, adjB, 10);
            for(int i=0; i<10; i++)
                for(int j=0; j<10; j++) invB[i][j] = adjB[i][j] / dB_det;
            for(int i=0; i<10; i++) write(desc_arch[6][1], invB[i], 10*sizeof(double));
        }
        exit(0);
    }

    // El padre cierra los descriptores de escritura inmediatamente para evitar bloqueos
    for(int i = 0; i < 7; i++) close(desc_arch[i][1]);

    for(int i = 0; i < 5; i++) waitpid(pids[i], NULL, 0);

    // 6. Proceso Mostrar
    if((pid6 = fork()) == 0) {
        char* titulos[7] = {"SUMA", "RESTA", "MULTIPLICACION", "TRANSPUESTA A", "TRANSPUESTA B", "INVERSA A", "INVERSA B"};
        int filaI[10];
        double filaD[10];

        for(int i = 0; i < 7; i++) {
            printf("\n--- %s ---\n", titulos[i]);
            for(int j = 0; j < 10; j++) {
                if(i >= 5) { // Inversas (double)
                    read(desc_arch[i][0], filaD, 10*sizeof(double));
                    for(int k=0; k<10; k++) printf("%10.4f ", filaD[k]);
                } else { // Enteros
                    read(desc_arch[i][0], filaI, 10*sizeof(int));
                    for(int k=0; k<10; k++) printf("%6d ", filaI[k]);
                }
                printf("\n");
            }
        }
        exit(0);
    }
    
    for(int i = 0; i < 7; i++) close(desc_arch[i][0]);
    waitpid(pid6, NULL, 0);

    clock_gettime(CLOCK_MONOTONIC, &fin_total);
    tiempo_total = (fin_total.tv_sec - inicio_total.tv_sec) + (fin_total.tv_nsec - inicio_total.tv_nsec) / 1E9;
    printf("\nTIEMPO TOTAL: %.10f s\n", tiempo_total);
    return 0;
}