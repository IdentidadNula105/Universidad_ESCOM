#include <windows.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

// Matrices estáticas globales que usará el Padre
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
    for(i = 0; i < 10; i++) {
        for(j = 0; j < 10; j++) {
            A[i][j] = rand() % 10 + 1;
            B[i][j] = rand() % 10 + 1;
        }
    }
    printf("\nMATRIZ A ORIGINAL\n");
    imprimir_matriz(A);
    printf("\nMATRIZ B ORIGINAL\n");
    imprimir_matriz(B);
}

// Funciones para el cálculo de la inversa (usan double)
double determinante(double M[10][10], int n) {
    if(n == 1) return M[0][0];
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


int main(int argc, char* argv[]) {
    if (argc > 1) {
        int tipo_proceso = atoi(argv[1]);
        HANDLE hLectura = (HANDLE)strtoull(argv[2], NULL, 16);
        HANDLE hEscritura = (HANDLE)strtoull(argv[3], NULL, 16);
        
        int mA[10][10], mB[10][10];
        DWORD leidos, escritos;
        
        ReadFile(hLectura, mA, 100 * sizeof(int), &leidos, NULL);
        ReadFile(hLectura, mB, 100 * sizeof(int), &leidos, NULL);

        if (tipo_proceso == 1) { // 1. Suma
            int R[10][10];
            for(int i=0; i<10; i++)
                for(int j=0; j<10; j++) R[i][j] = mA[i][j] + mB[i][j];
            WriteFile(hEscritura, R, 100 * sizeof(int), &escritos, NULL);
        } 
        else if (tipo_proceso == 2) { // 2. Resta
            int R[10][10];
            for(int i=0; i<10; i++)
                for(int j=0; j<10; j++) R[i][j] = mA[i][j] - mB[i][j];
            WriteFile(hEscritura, R, 100 * sizeof(int), &escritos, NULL);
        } 
        else if (tipo_proceso == 3) { // 3. Multiplicación
            int R[10][10];
            for(int i=0; i<10; i++) {
                for(int j=0; j<10; j++) {
                    R[i][j] = 0;
                    for(int k=0; k<10; k++) R[i][j] += mA[i][k] * mB[k][j];
                }
            }
            WriteFile(hEscritura, R, 100 * sizeof(int), &escritos, NULL);
        } 
        else if (tipo_proceso == 4) { // 4. Transpuestas
            int TA[10][10], TB[10][10];
            for(int i=0; i<10; i++) {
                for(int j=0; j<10; j++) {
                    TA[i][j] = mA[j][i];
                    TB[i][j] = mB[j][i];
                }
            }
            WriteFile(hEscritura, TA, 100 * sizeof(int), &escritos, NULL);
            WriteFile(hEscritura, TB, 100 * sizeof(int), &escritos, NULL);
        } 
        else if (tipo_proceso == 5) { // 5. Inversas 
            double dA[10][10], dB[10][10], invA[10][10] = {0}, invB[10][10] = {0};
            for(int i=0; i<10; i++) {
                for(int j=0; j<10; j++) {
                    dA[i][j] = (double)mA[i][j];
                    dB[i][j] = (double)mB[i][j];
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
            }
            if(dB_det != 0) {
                double CB[10][10], adjB[10][10];
                cofactores(dB, CB, 10);
                transponer_d(CB, adjB, 10);
                for(int i=0; i<10; i++)
                    for(int j=0; j<10; j++) invB[i][j] = adjB[i][j] / dB_det;
            }
            WriteFile(hEscritura, invA, 100 * sizeof(double), &escritos, NULL);
            WriteFile(hEscritura, invB, 100 * sizeof(double), &escritos, NULL);
        }
        
        CloseHandle(hLectura);
        CloseHandle(hEscritura);
        return 0;
    }

    LARGE_INTEGER frecuencia, inicio_total, fin_total;
    double tiempo_total;
    QueryPerformanceFrequency(&frecuencia);
    
    llenar_matrices();
    QueryPerformanceCounter(&inicio_total);

    HANDLE hHijoL[5], hHijoE[5];     
    HANDLE hResultL[5], hResultE[5]; 
    
    SECURITY_ATTRIBUTES sa = { sizeof(SECURITY_ATTRIBUTES), NULL, TRUE }; 

    PROCESS_INFORMATION pi[5];
    STARTUPINFO si[5];

    for (int i = 0; i < 5; i++) {
        CreatePipe(&hHijoL[i], &hHijoE[i], &sa, 0);
        CreatePipe(&hResultL[i], &hResultE[i], &sa, 0);

        ZeroMemory(&si[i], sizeof(STARTUPINFO));
        si[i].cb = sizeof(STARTUPINFO);

        char cmd[512];
        sprintf(cmd, "P5MTWSW.exe %d %p %p", i + 1, hHijoL[i], hResultE[i]);
        
        if (!CreateProcess(NULL, cmd, NULL, NULL, TRUE, 0, NULL, NULL, &si[i], &pi[i])) {
            printf("Error al crear el proceso %d\n", i + 1);
            return 1;
        }

        DWORD escritos;
        WriteFile(hHijoE[i], A, 100 * sizeof(int), &escritos, NULL);
        WriteFile(hHijoE[i], B, 100 * sizeof(int), &escritos, NULL);
        
        CloseHandle(hHijoE[i]);
        CloseHandle(hResultE[i]);
    }

    for(int i = 0; i < 5; i++) {
        WaitForSingleObject(pi[i].hProcess, INFINITE);
        CloseHandle(pi[i].hProcess);
        CloseHandle(pi[i].hThread);
    }


    DWORD leidos;
    int MatrizI1[10][10], MatrizI2[10][10];
    double MatrizD1[10][10], MatrizD2[10][10];

    // Suma
    ReadFile(hResultL[0], MatrizI1, 100 * sizeof(int), &leidos, NULL);
    printf("\nSUMA DE MATRICES:\n");
    imprimir_matriz(MatrizI1);

    // Resta
    ReadFile(hResultL[1], MatrizI1, 100 * sizeof(int), &leidos, NULL);
    printf("\nRESTA DE MATRICES:\n");
    imprimir_matriz(MatrizI1);

    // Multiplicación
    ReadFile(hResultL[2], MatrizI1, 100 * sizeof(int), &leidos, NULL);
    printf("\nMULTIPLICACION DE MATRICES:\n");
    imprimir_matriz(MatrizI1);

    // 4. Mostrar Transpuestas
    ReadFile(hResultL[3], MatrizI1, 100 * sizeof(int), &leidos, NULL);
    ReadFile(hResultL[3], MatrizI2, 100 * sizeof(int), &leidos, NULL);
    printf("\nTRANSPUESTA DE A:\n");
    imprimir_matriz(MatrizI1);
    printf("\nTRANSPUESTA DE B:\n");
    imprimir_matriz(MatrizI2);

    // Inversas
    ReadFile(hResultL[4], MatrizD1, 100 * sizeof(double), &leidos, NULL);
    ReadFile(hResultL[4], MatrizD2, 100 * sizeof(double), &leidos, NULL);
    
    printf("\nINVERSA DE A:\n");
    for(int i=0; i<10; i++) {
        for(int j=0; j<10; j++) printf("%10.4f ", MatrizD1[i][j]);
        printf("\n");
    }
    printf("\nINVERSA DE B:\n");
    for(int i=0; i<10; i++) {
        for(int j=0; j<10; j++) printf("%10.4f ", MatrizD2[i][j]);
        printf("\n");
    }

    for(int i = 0; i < 5; i++) {
        CloseHandle(hHijoL[i]);
        CloseHandle(hResultL[i]);
    }

    QueryPerformanceCounter(&fin_total);
    tiempo_total = (double)(fin_total.QuadPart - inicio_total.QuadPart) / frecuencia.QuadPart;
    printf("\nTIEMPO TOTAL   : %.10f s\n", tiempo_total);

    return 0;
}