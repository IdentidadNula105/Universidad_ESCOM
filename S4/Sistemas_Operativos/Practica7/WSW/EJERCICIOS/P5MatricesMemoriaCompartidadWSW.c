#include <windows.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

typedef struct {
    int A[10][10];
    int B[10][10];
    
    int suma[10][10];
    int resta[10][10];
    int mult[10][10];
    int transA[10][10];
    int transB[10][10];
    double invA[10][10];
    double invB[10][10];
    
    // Banderas de estado para el cálculo de las Inversas (si existen)
    int tieneInvA;
    int tieneInvB;
} EstructuraCompartidaWin;


void imprimir_matriz(int M[10][10]) {
    for(int i = 0; i < 10; i++) {
        for(int j = 0; j < 10; j++) printf("%6d ", M[i][j]);
        printf("\n");
    }
}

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
    for(int i = 0; i < n; i++)
        for(int j = 0; j < n; j++)
            T[i][j] = M[j][i];
}

int main(int argc, char* argv[]) {
    if (argc > 1) {
        int tipo_proceso = atoi(argv[1]);

        HANDLE hMap = OpenFileMapping(FILE_MAP_ALL_ACCESS, FALSE, "MemoriaGlobalMatrices");
        if (!hMap) {
            return 1; 
        }

        EstructuraCompartidaWin *m = (EstructuraCompartidaWin*)MapViewOfFile(hMap, FILE_MAP_ALL_ACCESS, 0, 0, sizeof(EstructuraCompartidaWin));
        if (!m) {
            CloseHandle(hMap);
            return 1;
        }

        if (tipo_proceso == 1) { // Suma
            for(int i = 0; i < 10; i++)
                for(int j = 0; j < 10; j++)
                    m->suma[i][j] = m->A[i][j] + m->B[i][j];
        } 
        else if (tipo_proceso == 2) { // Resta
            for(int i = 0; i < 10; i++)
                for(int j = 0; j < 10; j++)
                    m->resta[i][j] = m->A[i][j] - m->B[i][j];
        } 
        else if (tipo_proceso == 3) { // Multiplicación
            for(int i = 0; i < 10; i++) {
                for(int j = 0; j < 10; j++) {
                    m->mult[i][j] = 0;
                    for(int k = 0; k < 10; k++) 
                        m->mult[i][j] += m->A[i][k] * m->B[k][j];
                }
            }
        } 
        else if (tipo_proceso == 4) { //  Transpuestas
            for(int i = 0; i < 10; i++) {
                for(int j = 0; j < 10; j++) {
                    m->transA[i][j] = m->A[j][i];
                    m->transB[i][j] = m->B[j][i];
                }
            }
        } 
        else if (tipo_proceso == 5) { // Inversas
            double dA[10][10], dB[10][10];
            for(int i = 0; i < 10; i++) {
                for(int j = 0; j < 10; j++) {
                    dA[i][j] = (double)m->A[i][j];
                    dB[i][j] = (double)m->B[i][j];
                }
            }

            double dA_det = determinante(dA, 10);
            double dB_det = determinante(dB, 10);

            if (dA_det == 0) {
                m->tieneInvA = 0;
            } else {
                m->tieneInvA = 1;
                double CA[10][10], adjA[10][10];
                cofactores(dA, CA, 10);
                transponer_d(CA, adjA, 10);
                for(int i = 0; i < 10; i++)
                    for(int j = 0; j < 10; j++) 
                        m->invA[i][j] = adjA[i][j] / dA_det;
            }

            if (dB_det == 0) {
                m->tieneInvB = 0;
            } else {
                m->tieneInvB = 1;
                double CB[10][10], adjB[10][10];
                cofactores(dB, CB, 10);
                transponer_d(CB, adjB, 10);
                for(int i = 0; i < 10; i++)
                    for(int j = 0; j < 10; j++) 
                        m->invB[i][j] = adjB[i][j] / dB_det;
            }
        }

        UnmapViewOfFile(m);
        CloseHandle(hMap);
        return 0;
    }

    LARGE_INTEGER frecuencia, inicio_total, fin_total;
    double tiempo_total;
    QueryPerformanceFrequency(&frecuencia);

    HANDLE hMap = CreateFileMapping(
        INVALID_HANDLE_VALUE,        
        NULL,                        
        PAGE_READWRITE,              
        0,                           
        sizeof(EstructuraCompartidaWin), 
        "MemoriaGlobalMatrices"      
    );

    if (!hMap) {
        printf("Error al crear la memoria compartida: (%lu)\n", GetLastError());
        return 1;
    }

    EstructuraCompartidaWin *memoria = (EstructuraCompartidaWin*)MapViewOfFile(hMap, FILE_MAP_ALL_ACCESS, 0, 0, sizeof(EstructuraCompartidaWin));
    if (!memoria) {
        printf("Error al enlazar la memoria compartida: (%lu)\n", GetLastError());
        CloseHandle(hMap);
        return 1;
    }

    // Inicializar y llenar las matrices originales directamente en el segmento compartido
    srand(time(NULL));
    for(int i = 0; i < 10; i++) {
        for(int j = 0; j < 10; j++) {
            memoria->A[i][j] = rand() % 10 + 1;
            memoria->B[i][j] = rand() % 10 + 1;
        }
    }

    printf("\nMATRIZ A ORIGINAL\n");
    imprimir_matriz(memoria->A);
    printf("\nMATRIZ B ORIGINAL\n");
    imprimir_matriz(memoria->B);

    QueryPerformanceCounter(&inicio_total);

    // Estructuras de control para los 5 procesos hijos
    PROCESS_INFORMATION pi[5];
    STARTUPINFO si[5];

    for (int i = 0; i < 5; i++) {
        ZeroMemory(&si[i], sizeof(STARTUPINFO));
        si[i].cb = sizeof(STARTUPINFO);

        char cmd[128];
        sprintf(cmd, "P5MMCWSW %d", i + 1);

        if (!CreateProcess(NULL, cmd, NULL, NULL, FALSE, 0, NULL, NULL, &si[i], &pi[i])) {
            printf("Error al crear el proceso hijo %d: (%lu)\n", i + 1, GetLastError());
            UnmapViewOfFile(memoria);
            CloseHandle(hMap);
            return 1;
        }
    }

    for (int i = 0; i < 5; i++) {
        WaitForSingleObject(pi[i].hProcess, INFINITE);
        CloseHandle(pi[i].hProcess);
        CloseHandle(pi[i].hThread);
    }

    printf("\nSUMA DE MATRICES:\n");
    imprimir_matriz(memoria->suma);

    printf("\nRESTA DE MATRICES:\n");
    imprimir_matriz(memoria->resta);

    printf("\nMULTIPLICACION DE MATRICES:\n");
    imprimir_matriz(memoria->mult);

    printf("\nTRANSPUESTA DE A:\n");
    imprimir_matriz(memoria->transA);

    printf("\nTRANSPUESTA DE B:\n");
    imprimir_matriz(memoria->transB);

    printf("\nINVERSA DE A:\n");
    if (memoria->tieneInvA == 0) {
        printf("Matriz A es singular, no tiene inversa.\n");
    } else {
        for(int i = 0; i < 10; i++) {
            for(int j = 0; j < 10; j++) printf("%10.4f ", memoria->invA[i][j]);
            printf("\n");
        }
    }

    printf("\nINVERSA DE B:\n");
    if (memoria->tieneInvB == 0) {
        printf("Matriz B es singular, no tiene inversa.\n");
    } else {
        for(int i = 0; i < 10; i++) {
            for(int j = 0; j < 10; j++) printf("%10.4f ", memoria->invB[i][j]);
            printf("\n");
        }
    }

    UnmapViewOfFile(memoria);
    CloseHandle(hMap);

    QueryPerformanceCounter(&fin_total);
    tiempo_total = (double)(fin_total.QuadPart - inicio_total.QuadPart) / frecuencia.QuadPart;
    printf("\nTIEMPO TOTAL   : %.10f s\n", tiempo_total);

    return 0;
}