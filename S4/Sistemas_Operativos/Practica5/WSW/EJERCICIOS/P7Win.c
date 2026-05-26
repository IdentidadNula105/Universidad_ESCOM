#include <windows.h>
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[]) {
    int nivel = 0;
    if (argc > 1) nivel = atoi(argv[1]);

    DWORD mi_pid = GetCurrentProcessId();

    STARTUPINFO si;
    char cmd[MAX_PATH + 50];

    if (nivel == 0) {
        printf("PADRE [Nivel 0] | Mi PID: %lu | Creando 1 hijo...\n", mi_pid);
        
        PROCESS_INFORMATION pi;
        ZeroMemory(&si, sizeof(si));
        si.cb = sizeof(si);
        ZeroMemory(&pi, sizeof(pi));
        sprintf(cmd, "\"%s\" 1", argv[0]);

        if (CreateProcess(NULL, cmd, NULL, NULL, FALSE, 0, NULL, NULL, &si, &pi)) {
            WaitForSingleObject(pi.hProcess, INFINITE);
            CloseHandle(pi.hProcess);
            CloseHandle(pi.hThread);
        } else printf("Fallo al crear hijo Nivel 1 (%d)\n", (int)GetLastError());
        printf("\nPADRE [Nivel 0] | Arbol de Windows completado.\n");
    } 
    else if (nivel == 1) {
        printf("  HIJO [Nivel 1] | Mi PID: %lu | Creando 5 hijos...\n", mi_pid);
        PROCESS_INFORMATION pi[5];
        sprintf(cmd, "\"%s\" 2", argv[0]);

        for (int i = 0; i < 5; i++) {
            ZeroMemory(&si, sizeof(si));
            si.cb = sizeof(si);
            ZeroMemory(&pi[i], sizeof(pi[i]));
            CreateProcess(NULL, cmd, NULL, NULL, FALSE, 0, NULL, NULL, &si, &pi[i]);
        }

        for (int i = 0; i < 5; i++) {
            WaitForSingleObject(pi[i].hProcess, INFINITE);
            CloseHandle(pi[i].hProcess);
            CloseHandle(pi[i].hThread);
        }
    } 
    else if (nivel == 2) {
        printf("    NIETO [Nivel 2] | Mi PID: %lu | Creando 3 hijos...\n", mi_pid);
        PROCESS_INFORMATION pi[3];
        sprintf(cmd, "\"%s\" 3", argv[0]);

        for (int i = 0; i < 3; i++) {
            ZeroMemory(&si, sizeof(si));
            si.cb = sizeof(si);
            ZeroMemory(&pi[i], sizeof(pi[i]));
            CreateProcess(NULL, cmd, NULL, NULL, FALSE, 0, NULL, NULL, &si, &pi[i]);
        }

        for (int i = 0; i < 3; i++) {
            WaitForSingleObject(pi[i].hProcess, INFINITE);
            CloseHandle(pi[i].hProcess);
            CloseHandle(pi[i].hThread);
        }
    } 
    else if (nivel == 3) printf("      BISNIETO (Hoja) [Nivel 3] | Mi PID: %lu\n", mi_pid);
    
    return 0;
}