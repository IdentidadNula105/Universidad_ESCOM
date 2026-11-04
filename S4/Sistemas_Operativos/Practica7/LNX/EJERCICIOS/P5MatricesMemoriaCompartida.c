#include <stdio.h>
#include <sys/types.h>
#include <sys/ipc.h>
#include <sys/shm.h>
#include <sys/wait.h>
#include <unistd.h>
#include <stdlib.h>
#include <time.h>

typedef struct {
    int suma[10][10];
    int resta[10][10];
    int mult[10][10];
    int transA[10][10];
    int transB[10][10];
    double invA[10][10];
    double invB[10][10];
} EstructuraCompartida;

int A[10][10], B[10][10];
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
    key_t clave = 9876;
    int shmid = shmget(clave, sizeof(EstructuraCompartida), IPC_CREAT | 0666);
    if(shmid < 0) { perror("shmget"); exit(1); }

    EstructuraCompartida *mem = (EstructuraCompartida*)shmat(shmid, NULL, 0);
    struct timespec inicio_total, fin_total;
    pid_t pids[5], pid6;

    llenar_matrices();
    clock_gettime(CLOCK_MONOTONIC, &inicio_total);

    if((pids[0] = fork()) == 0) {
        EstructuraCompartida *m = (EstructuraCompartida*)shmat(shmid, NULL, 0);
        for(int i=0; i<10; i++) for(int j=0; j<10; j++) m->suma[i][j] = A[i][j] + B[i][j];
        exit(0);
    }
    if((pids[1] = fork()) == 0) {
        EstructuraCompartida *m = (EstructuraCompartida*)shmat(shmid, NULL, 0);
        for(int i=0; i<10; i++) for(int j=0; j<10; j++) m->resta[i][j] = A[i][j] - B[i][j];
        exit(0);
    }
    if((pids[2] = fork()) == 0) {
        EstructuraCompartida *m = (EstructuraCompartida*)shmat(shmid, NULL, 0);
        for(int i=0; i<10; i++) {
            for(int j=0; j<10; j++) {
                m->mult[i][j] = 0;
                for(int k=0; k<10; k++) m->mult[i][j] += A[i][k] * B[k][j];
            }
        }
        exit(0);
    }
    if((pids[3] = fork()) == 0) {
        EstructuraCompartida *m = (EstructuraCompartida*)shmat(shmid, NULL, 0);
        for(int i=0; i<10; i++) for(int j=0; j<10; j++) { m->transA[i][j] = A[j][i]; m->transB[i][j] = B[j][i]; }
        exit(0);
    }
    if((pids[4] = fork()) == 0) {
        EstructuraCompartida *m = (EstructuraCompartida*)shmat(shmid, NULL, 0);
        double dA[10][10], dB[10][10];
        for(int i=0; i<10; i++) for(int j=0; j<10; j++) { dA[i][j] = A[i][j]; dB[i][j] = B[i][j]; }
        double detA = determinante(dA,10), detB = determinante(dB,10);
        if(detA != 0) { double C[10][10], adj[10][10]; cofactores(dA,C,10); transponer_d(C,adj,10); for(int i=0;i<10;i++) for(int j=0;j<10;j++) m->invA[i][j] = adj[i][j]/detA; }
        if(detB != 0) { double C[10][10], adj[10][10]; cofactores(dB,C,10); transponer_d(C,adj,10); for(int i=0;i<10;i++) for(int j=0;j<10;j++) m->invB[i][j] = adj[i][j]/detB; }
        exit(0);
    }

    for(int i = 0; i < 5; i++) waitpid(pids[i], NULL, 0);

    if((pid6 = fork()) == 0) {
        EstructuraCompartida *m = (EstructuraCompartida*)shmat(shmid, NULL, 0);
        printf("\n--- MATRIZ A ORIGINAL ---\n");
        for(int i=0;i<10;i++) { for(int j=0;j<10;j++) printf("%6d ", A[i][j]); printf("\n"); }
        printf("\n--- MATRIZ B ORIGINAL ---\n");
        for(int i=0;i<10;i++) { for(int j=0;j<10;j++) printf("%6d ", B[i][j]); printf("\n"); }
        printf("\n--- SUMA ---\n");
        for(int i=0;i<10;i++) { for(int j=0;j<10;j++) printf("%6d ", m->suma[i][j]); printf("\n"); }
        printf("\n--- RESTA ---\n");
        for(int i=0;i<10;i++) { for(int j=0;j<10;j++) printf("%6d ", m->resta[i][j]); printf("\n"); }
        printf("\n--- MULTIPLICACIÓN ---\n");
        for(int i=0;i<10;i++) { for(int j=0;j<10;j++) printf("%6d ", m->mult[i][j]); printf("\n"); }
        printf("\n--- TRANSPUESTA DE A ---\n");
        for(int i=0;i<10;i++) { for(int j=0;j<10;j++) printf("%6d ", m->transA[i][j]); printf("\n"); }
        printf("\n--- TRANSPUESTA DE B ---\n");
        for(int i=0;i<10;i++) { for(int j=0;j<10;j++) printf("%6d ", m->transB[i][j]); printf("\n"); }
        printf("\n--- INVERSA A ---\n");
        for(int i=0;i<10;i++) { for(int j=0;j<10;j++) printf("%10.4f ", m->invA[i][j]); printf("\n"); }
        printf("\n--- INVERSA B ---\n");
        for(int i=0;i<10;i++) { for(int j=0;j<10;j++) printf("%10.4f ", m->invB[i][j]); printf("\n"); }
        
        exit(0);
    }
    waitpid(pid6, NULL, 0);

    shmdt(mem);
    shmctl(shmid, IPC_RMID, NULL);
    return 0;
}