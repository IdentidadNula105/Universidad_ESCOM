#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <pthread.h>

int A[10][10], B[10][10];

void imprimir_matriz(int M[10][10]) {
    int i, j;
    for(i = 0; i < 10; i++) {

        for(j = 0; j < 10; j++) {
            printf("%6d ", M[i][j]);
        }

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

// Hilo 1: Suma
void* hilo_suma(void* arg) {
    int R[10][10];
    int i, j;

    for(i = 0; i < 10; i++)
        for(j = 0; j < 10; j++)
            R[i][j] = A[i][j] + B[i][j];

    escribir_matriz_archivo("resultado_suma.txt", R);

    printf("\nHilo SUMA ( %lu ) terminado.", pthread_self());

    return NULL;
}

// Hilo 2: Resta
void* hilo_resta(void* arg) {
    int R[10][10];
    int i, j;

    for(i = 0; i < 10; i++)
        for(j = 0; j < 10; j++)
            R[i][j] = A[i][j] - B[i][j];

    escribir_matriz_archivo("resultado_resta.txt", R);

    printf("\nHilo RESTA ( %lu ) terminado.", pthread_self());
    return NULL;
}

// Hilo 3: Multiplicacion
void* hilo_multiplicacion(void* arg) {
    int R[10][10];
    int i, j, k;

    for(i = 0; i < 10; i++)
        for(j = 0; j < 10; j++) {
            R[i][j] = 0;

            for(k = 0; k < 10; k++)
                R[i][j] += A[i][k] * B[k][j];
        }

    escribir_matriz_archivo("resultado_multiplicacion.txt", R);

    printf("\nHilo MULTIPLICACION ( %lu ) terminado.", pthread_self());

    return NULL;
}

// Hilo 4: Transpuesta
void* hilo_transpuesta(void* arg) {
    int TA[10][10], TB[10][10];
    int i, j;

    for(i = 0; i < 10; i++)
        for(j = 0; j < 10; j++) {
            TA[i][j] = A[j][i];
            TB[i][j] = B[j][i];
        }

    escribir_dos_matrices_archivo("resultado_transpuesta.txt", TA, TB);

    printf("\nHilo TRANSPUESTA ( %lu ) terminado.", pthread_self());
    
    return NULL;
}

// Hilo 5: Inversa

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

void* hilo_inversa(void* arg) {

    double dA[10][10], dB[10][10];
    int i, j;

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

    printf("\nHilo INVERSA ( %lu ) terminado.", pthread_self());
    return NULL;
}

// Hilo 6: Mostrar
void* hilo_mostrar(void* arg) {
    char* archivos[5];

    archivos[0] = "resultado_suma.txt";
    archivos[1] = "resultado_resta.txt";
    archivos[2] = "resultado_multiplicacion.txt";
    archivos[3] = "resultado_transpuesta.txt";
    archivos[4] = "resultado_inversa.txt";

    char* titulos[5];

    titulos[0] = "SUMA DE MATRICES";
    titulos[1] = "RESTA DE MATRICES";
    titulos[2] = "MULTIPLICACION DE MATRICES";
    titulos[3] = "TRANSPUESTAS DE MATRICES";
    titulos[4] = "INVERSAS DE MATRICES";

    int k;

    for(k = 0; k < 5; k++) {

        printf("\n\n%s\n", titulos[k]);

        FILE* f = fopen(archivos[k], "r");

        if(f == NULL) {

            printf(" [Error: no se pudo abrir %s]\n", archivos[k]);

        } else {

            char linea[256];

            while(fgets(linea, 256, f) != NULL)
                printf("%s", linea);

            fclose(f);
        }
    }

    printf("\n\nHilo MOSTRAR ( %lu ) terminado.\n", pthread_self());
    return NULL;
}

int main(void){
    pthread_t id_hilo[6];
    struct timespec inicio_total, fin_total;
    double tiempo_total;
    
    llenar_matrices();

    clock_gettime(CLOCK_MONOTONIC, &inicio_total);

    pthread_create(&id_hilo[0],NULL,(void*)hilo_suma,NULL);
    pthread_create(&id_hilo[1],NULL,(void*)hilo_resta,NULL);
    pthread_create(&id_hilo[2],NULL,(void*)hilo_multiplicacion,NULL);
    pthread_create(&id_hilo[3],NULL,(void*)hilo_transpuesta,NULL);
    pthread_create(&id_hilo[4],NULL,(void*)hilo_inversa,NULL);
    
    for(int i=0; i<5; i++) pthread_join(id_hilo[i],NULL);

    pthread_create(&id_hilo[5],NULL,(void*)hilo_mostrar,NULL);

    pthread_join(id_hilo[5],NULL);
    
    clock_gettime(CLOCK_MONOTONIC, &fin_total);

    tiempo_total = (fin_total.tv_sec - inicio_total.tv_sec) + (fin_total.tv_nsec - inicio_total.tv_nsec) / 1E9;
    
    printf("TIEMPO TOTAL   : %.10f s\n", tiempo_total);

    printf("\n");

    return 0;
}