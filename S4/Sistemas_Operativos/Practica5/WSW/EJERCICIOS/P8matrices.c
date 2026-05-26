#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <windows.h>

// Matrices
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

// Proceso 1: Suma
void proceso_suma() {
    int R[10][10];
    int i, j;

    for(i = 0; i < 10; i++)
        for(j = 0; j < 10; j++)
            R[i][j] = A[i][j] + B[i][j];

    escribir_matriz_archivo("resultado_suma.txt", R);

    printf("\nProceso SUMA (pid = %d) terminado.", GetCurrentProcessId());
}

// Proceso 2: Resta
void proceso_resta() {
    int R[10][10];
    int i, j;

    for(i = 0; i < 10; i++)
        for(j = 0; j < 10; j++)
            R[i][j] = A[i][j] - B[i][j];

    escribir_matriz_archivo("resultado_resta.txt", R);

    printf("\nProceso RESTA (pid = %d) terminado.", GetCurrentProcessId());
}

// Proceso 3: Multiplicacion
void proceso_multiplicacion() {
    int R[10][10];
    int i, j, k;

    for(i = 0; i < 10; i++)
        for(j = 0; j < 10; j++) {
            R[i][j] = 0;

            for(k = 0; k < 10; k++)
                R[i][j] += A[i][k] * B[k][j];
        }

    escribir_matriz_archivo("resultado_multiplicacion.txt", R);

    printf("\nProceso MULTIPLICACION (pid = %d) terminado.", GetCurrentProcessId());
}

// Proceso 4: Transpuesta
void proceso_transpuesta() {
    int TA[10][10], TB[10][10];
    int i, j;

    for(i = 0; i < 10; i++)
        for(j = 0; j < 10; j++) {
            TA[i][j] = A[j][i];
            TB[i][j] = B[j][i];
        }

    escribir_dos_matrices_archivo("resultado_transpuesta.txt", TA, TB);

    printf("\nProceso TRANSPUESTA (pid = %d) terminado.", GetCurrentProcessId());
}

// Proceso 5: Inversa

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

void proceso_inversa() {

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

    printf("\nProceso INVERSA (pid = %d) terminado.", GetCurrentProcessId());
}

// Proceso 6: Mostrar
void proceso_mostrar() {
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

    printf("\n\nProceso MOSTRAR (pid = %d) terminado.\n", GetCurrentProcessId());
}

int main(int argc, char const *argv[]) {

    clock_t inicio_total, fin_total;
    double tiempo_total;
    STARTUPINFO SI[6];
    PROCESS_INFORMATION PI[6];
    
    if(argc==2){
        leer_matriz_archivo("matriz_A.txt", A);
        leer_matriz_archivo("matriz_B.txt", B);
        if(!strcmp("1", argv[1])){
            proceso_suma();
            exit(0);
        } else if(!strcmp("2", argv[1])){
            proceso_resta();
            exit(0);
        } else if(!strcmp("3", argv[1])){
            proceso_multiplicacion();
            exit(0);
        } else if(!strcmp("4", argv[1])){
            proceso_transpuesta();
            exit(0);
        } else if(!strcmp("5", argv[1])){
            proceso_inversa();
            exit(0);
        } else if(!strcmp("6", argv[1])){
            proceso_mostrar();
            exit(0);
        } else {
            printf("Argumentos incoherentes.");
            return 0;
        }

    } else if(argc==1){

    for(int i=0; i<6; i++){
        ZeroMemory(&SI[i], sizeof(SI[i]));
        SI[i].cb = sizeof(SI[i]);
        ZeroMemory(&PI[i], sizeof(PI[i]));
    }

    llenar_matrices();

    escribir_matriz_archivo("matriz_A.txt", A);
    escribir_matriz_archivo("matriz_B.txt", B);

    inicio_total = clock();
    
    //Proceso 1: Suma
    CreateProcess(NULL, "P8matrices.exe 1", NULL, NULL, FALSE, 0, NULL, NULL, &SI[0], &PI[0]);

    // Proceso 2: Resta
    CreateProcess(NULL, "P8matrices.exe 2", NULL, NULL, FALSE, 0, NULL, NULL, &SI[1], &PI[1]);

    // Proceso 3: Multiplicacion
    CreateProcess(NULL, "P8matrices.exe 3", NULL, NULL, FALSE, 0, NULL, NULL, &SI[2], &PI[2]);
    
    // Proceso 4: Transpuesta
    CreateProcess(NULL, "P8matrices.exe 4", NULL, NULL, FALSE, 0, NULL, NULL, &SI[3], &PI[3]);
    
    // Proceso 5: Inversa
    CreateProcess(NULL, "P8matrices.exe 5", NULL, NULL, FALSE, 0, NULL, NULL, &SI[4], &PI[4]);
    
    WaitForSingleObject(PI[0].hProcess, INFINITE);
    WaitForSingleObject(PI[1].hProcess, INFINITE);
    WaitForSingleObject(PI[2].hProcess, INFINITE);
    WaitForSingleObject(PI[3].hProcess, INFINITE);
    WaitForSingleObject(PI[4].hProcess, INFINITE);

    // Proceso 6: Mostrar
    CreateProcess(NULL, "P8matrices.exe 6", NULL, NULL, FALSE, 0, NULL, NULL, &SI[5], &PI[5]);
    
    WaitForSingleObject(PI[5].hProcess, INFINITE);

    fin_total = clock();

    tiempo_total = (double)(fin_total - inicio_total) / CLOCKS_PER_SEC;

    printf("TIEMPO TOTAL   : %.10f s\n", tiempo_total);
    printf("\n");

    for(int i=0; i<6; i++){
        CloseHandle(PI[i].hProcess);
        CloseHandle(PI[i].hThread);
    }
    
    } else {
        printf("Argumentos incoherentes.");
    }
    return 0;
}